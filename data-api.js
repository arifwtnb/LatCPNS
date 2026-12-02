const admin = require("firebase-admin");
const { createClient } = require("@supabase/supabase-js");

const firebaseApp = admin.apps.find(app => app?.name === "latcpns-data-api") || admin.initializeApp(
  { projectId: process.env.FIREBASE_PROJECT_ID || "latcpns-3938d" },
  "latcpns-data-api"
);
const firebaseAuth = admin.auth(firebaseApp);
const supabaseUrl = process.env.SUPABASE_URL || "https://xcmvtjwbqhobfcmhlgax.supabase.co";
const supabaseAdmin = process.env.SUPABASE_SECRET_KEY
  ? createClient(supabaseUrl, process.env.SUPABASE_SECRET_KEY, {
      auth: { autoRefreshToken: false, persistSession: false }
    })
  : null;
const profileLocks = new Map();
const uuidPattern = /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

function httpError(status, message) {
  const error = new Error(message);
  error.status = status;
  return error;
}

function sendJson(res, status, value) {
  res.writeHead(status, {
    "Content-Type": "application/json; charset=utf-8",
    "Cache-Control": "no-store",
    "X-Content-Type-Options": "nosniff"
  });
  res.end(JSON.stringify(value));
}

function readJson(req) {
  if (req.body !== undefined) {
    if (typeof req.body === "string") {
      try {
        return Promise.resolve(req.body ? JSON.parse(req.body) : {});
      } catch {
        return Promise.reject(httpError(400, "Invalid JSON request body."));
      }
    }
    return Promise.resolve(req.body);
  }
  return new Promise((resolve, reject) => {
    let body = "";
    req.on("data", chunk => {
      body += chunk;
      if (body.length > 64 * 1024) {
        reject(httpError(413, "Request body is too large."));
        req.destroy();
      }
    });
    req.on("end", () => {
      try {
        resolve(body ? JSON.parse(body) : {});
      } catch {
        reject(httpError(400, "Invalid JSON request body."));
      }
    });
    req.on("error", reject);
  });
}

async function queryData(query) {
  const { data, error } = await query;
  if (error) throw httpError(500, error.message);
  return data;
}

async function queryCount(query) {
  const { count, error } = await query;
  if (error) throw httpError(500, error.message);
  return count || 0;
}

function requireString(value, label) {
  if (typeof value !== "string" || !value.trim()) {
    throw httpError(400, `${label} is required.`);
  }
  return value.trim();
}

function requireUuid(value, label) {
  const id = requireString(value, label);
  if (!uuidPattern.test(id)) throw httpError(400, `${label} is invalid.`);
  return id;
}

function emailPattern(email) {
  return email.replace(/[\\%_]/g, character => `\\${character}`);
}

async function resolveProfile(user, displayName) {
  const fallbackName = (typeof displayName === "string" ? displayName.trim() : "")
    || (typeof user.name === "string" ? user.name.trim() : "");

  const matchingProfiles = await queryData(
    supabaseAdmin.from("profiles")
      .select("user_id,email,display_name,created_at")
      .ilike("email", emailPattern(user.email))
      .order("created_at", { ascending: true })
      .limit(100)
  );
  const matchingProfile = matchingProfiles.find(
    profile => profile.email.toLowerCase() === user.email
  );
  if (matchingProfile) {
    if (!matchingProfile.display_name?.trim() && fallbackName) {
      return queryData(
        supabaseAdmin.from("profiles")
          .update({ display_name: fallbackName })
          .eq("user_id", matchingProfile.user_id)
          .select("user_id,email,display_name,created_at")
          .single()
      );
    }
    return matchingProfile;
  }

  const profileByUid = await queryData(
    supabaseAdmin.from("profiles")
      .select("user_id,email,display_name,created_at")
      .eq("user_id", user.uid)
      .maybeSingle()
  );
  if (profileByUid) {
    const profilePatch = { email: user.email };
    if (!profileByUid.display_name?.trim() && fallbackName) {
      profilePatch.display_name = fallbackName;
    }
    const updated = await queryData(
      supabaseAdmin.from("profiles")
        .update(profilePatch)
        .eq("user_id", user.uid)
        .select("user_id,email,display_name,created_at")
        .single()
    );
    const attempts = await queryData(
      supabaseAdmin.from("exam_attempts")
        .select("id")
        .eq("user_id", user.uid)
    );
    await Promise.all([
      queryData(supabaseAdmin.from("exam_attempts").update({ owner_email: user.email }).eq("user_id", user.uid)),
      queryData(supabaseAdmin.from("study_progress").update({ owner_email: user.email }).eq("user_id", user.uid))
    ]);
    const attemptIds = attempts.map(attempt => attempt.id);
    if (attemptIds.length) {
      await queryData(
        supabaseAdmin.from("exam_answers")
          .update({ owner_email: user.email })
          .in("attempt_id", attemptIds)
      );
    }
    return updated;
  }

  return queryData(
    supabaseAdmin.from("profiles")
      .upsert({
        user_id: user.uid,
        email: user.email,
        display_name: fallbackName
      }, { onConflict: "user_id" })
      .select("user_id,email,display_name,created_at")
      .single()
  );
}

async function getProfile(user, displayName) {
  const pending = profileLocks.get(user.email);
  if (pending) return pending;
  const request = resolveProfile(user, displayName);
  profileLocks.set(user.email, request);
  try {
    return await request;
  } finally {
    if (profileLocks.get(user.email) === request) profileLocks.delete(user.email);
  }
}

async function getOwnedAttempt(attemptId, email, status) {
  let query = supabaseAdmin.from("exam_attempts")
    .select("id,user_id,owner_email,package_id,status,started_at,time_limit_seconds,completed_at,duration_seconds,total_score,category_scores,violation_count,exam_packages(title)")
    .eq("id", attemptId)
    .eq("owner_email", email);
  if (status) query = query.eq("status", status);
  const attempt = await queryData(query.maybeSingle());
  if (!attempt) throw httpError(404, "Exam attempt not found.");
  return attempt;
}

async function listProfilesForEmail(email) {
  return queryData(
    supabaseAdmin.from("profiles")
      .select("user_id,email,display_name,created_at")
      .ilike("email", emailPattern(email))
      .order("created_at", { ascending: true })
      .limit(100)
  );
}

async function listAttempts(action, user, body) {
  let query = supabaseAdmin.from("exam_attempts");
  if (action === "attempts.dashboard") {
    query = query.select("id,status,total_score,started_at,completed_at");
  } else if (action === "attempts.history") {
    query = query.select("id,package_id,status,total_score,started_at,completed_at,duration_seconds,exam_packages(title,package_type)");
  } else {
    query = query.select("id,package_id,started_at,time_limit_seconds")
      .eq("status", "in_progress")
      .order("started_at", { ascending: false })
      .limit(1);
  }
  query = query.eq("owner_email", user.email);
  if (action !== "attempts.active") query = query.order("started_at", { ascending: false });
  return queryData(query);
}

async function saveAnswer(user, body) {
  const attemptId = requireUuid(body.attemptId, "attemptId");
  const questionId = requireUuid(body.questionId, "questionId");
  const attempt = await getOwnedAttempt(attemptId, user.email, "in_progress");
  const packageQuestion = await queryData(
    supabaseAdmin.from("package_questions")
      .select("question_id")
      .eq("package_id", attempt.package_id)
      .eq("question_id", questionId)
      .maybeSingle()
  );
  if (!packageQuestion) throw httpError(400, "Question is not part of this exam.");

  let selectedOptionId = null;
  if (body.selectedOptionId) {
    selectedOptionId = requireUuid(body.selectedOptionId, "selectedOptionId");
    const option = await queryData(
      supabaseAdmin.from("question_options")
        .select("id")
        .eq("id", selectedOptionId)
        .eq("question_id", questionId)
        .maybeSingle()
    );
    if (!option) throw httpError(400, "Selected option is invalid.");
  }

  return queryData(
    supabaseAdmin.from("exam_answers")
      .upsert({
        attempt_id: attemptId,
        question_id: questionId,
        selected_option_id: selectedOptionId,
        is_marked: body.isMarked === true,
        answered_at: selectedOptionId ? new Date().toISOString() : null,
        owner_email: user.email
      }, { onConflict: "attempt_id,question_id" })
      .select("attempt_id,question_id,selected_option_id,is_marked,answered_at")
      .single()
  );
}

async function completeAttempt(user, body) {
  const attemptId = requireUuid(body.attemptId, "attemptId");
  const durationSeconds = Number(body.durationSeconds);
  const violationCount = Number(body.violationCount || 0);
  if (!Number.isInteger(durationSeconds) || durationSeconds < 0 ||
      !Number.isInteger(violationCount) || violationCount < 0) {
    throw httpError(400, "Exam duration or violation count is invalid.");
  }
  await getOwnedAttempt(attemptId, user.email, "in_progress");
  return queryData(
    supabaseAdmin.rpc("complete_exam_attempt_for_email", {
      p_owner_email: user.email,
      p_attempt_id: attemptId,
      p_duration_seconds: durationSeconds,
      p_violation_count: violationCount
    })
  );
}

async function getAttemptResult(user, body) {
  const attempt = await getOwnedAttempt(
    requireUuid(body.attemptId, "attemptId"),
    user.email,
    "completed"
  );
  const [answerCount, questionCount] = await Promise.all([
    queryCount(
      supabaseAdmin.from("exam_answers")
        .select("id", { count: "exact", head: true })
        .eq("attempt_id", attempt.id)
        .eq("owner_email", user.email)
        .not("selected_option_id", "is", null)
    ),
    queryCount(
      supabaseAdmin.from("package_questions")
        .select("question_id", { count: "exact", head: true })
        .eq("package_id", attempt.package_id)
    )
  ]);
  return {
    id: attempt.id,
    status: attempt.status,
    total_score: attempt.total_score,
    category_scores: attempt.category_scores,
    duration_seconds: attempt.duration_seconds,
    violation_count: attempt.violation_count,
    answered_count: answerCount,
    question_count: questionCount,
    started_at: attempt.started_at,
    completed_at: attempt.completed_at,
    package_title: attempt.exam_packages?.title || null
  };
}

async function getAttemptReview(user, body) {
  const attempt = await getOwnedAttempt(
    requireUuid(body.attemptId, "attemptId"),
    user.email,
    "completed"
  );
  const [packageQuestions, answers] = await Promise.all([
    queryData(
      supabaseAdmin.from("package_questions")
        .select("position,questions(id,category_code,prompt,explanation,question_options(id,option_label,body))")
        .eq("package_id", attempt.package_id)
        .order("position")
    ),
    queryData(
      supabaseAdmin.from("exam_answers")
        .select("question_id,selected_option_id")
        .eq("attempt_id", attempt.id)
        .eq("owner_email", user.email)
    )
  ]);
  const questionIds = packageQuestions.map(row => row.questions?.id).filter(Boolean);
  const keys = questionIds.length
    ? await queryData(
        supabaseAdmin.from("question_answer_keys")
          .select("question_id,correct_option_id")
          .in("question_id", questionIds)
      )
    : [];
  const answerByQuestion = new Map(answers.map(answer => [answer.question_id, answer]));
  const keyByQuestion = new Map(keys.map(key => [key.question_id, key.correct_option_id]));

  return packageQuestions.filter(row => row.questions).map(row => {
    const question = row.questions;
    const answer = answerByQuestion.get(question.id);
    const correctOptionId = keyByQuestion.get(question.id);
    return {
      question_id: question.id,
      position: row.position,
      category_code: question.category_code,
      prompt: question.prompt,
      explanation: question.explanation,
      selected_option_id: answer?.selected_option_id || null,
      options: question.question_options
        .sort((left, right) => left.option_label.localeCompare(right.option_label))
        .map(option => ({
          id: option.id,
          label: option.option_label,
          body: option.body,
          is_correct: option.id === correctOptionId
        }))
    };
  });
}

async function executeAction(action, body, user) {
  if (action === "profile.get" || action === "profile.ensure") {
    return getProfile(user, typeof body.displayName === "string" ? body.displayName.trim() : "");
  }
  if (action === "profile.update") {
    const displayName = requireString(body.displayName, "displayName");
    const profile = await getProfile(user, displayName);
    const rows = await queryData(
      supabaseAdmin.from("profiles")
        .update({ display_name: displayName })
        .eq("user_id", profile.user_id)
        .select("user_id,email,display_name")
    );
    return rows[0] || null;
  }
  if (action === "progress.list") {
    return queryData(
      supabaseAdmin.from("study_progress")
        .select("material_id,last_page,completed_at")
        .eq("owner_email", user.email)
    );
  }
  if (action === "progress.complete") {
    const materialId = requireString(body.materialId, "materialId");
    const profiles = await listProfilesForEmail(user.email);
    const profile = profiles[0] || await getProfile(user, "");
    const material = await queryData(
      supabaseAdmin.from("study_materials")
        .select("id")
        .eq("id", materialId)
        .eq("is_published", true)
        .maybeSingle()
    );
    if (!material) throw httpError(404, "Published study material not found.");
    return queryData(
      supabaseAdmin.from("study_progress")
        .upsert({
          user_id: profile.user_id,
          owner_email: user.email,
          material_id: materialId,
          last_page: 0,
          completed_at: new Date().toISOString()
        }, { onConflict: "user_id,material_id" })
        .select("material_id,last_page,completed_at")
        .single()
    );
  }
  if (action === "attempts.dashboard" || action === "attempts.history" || action === "attempts.active") {
    return listAttempts(action, user, body);
  }
  if (action === "answers.list") {
    const attemptId = requireUuid(body.attemptId, "attemptId");
    await getOwnedAttempt(attemptId, user.email);
    return queryData(
      supabaseAdmin.from("exam_answers")
        .select("question_id,selected_option_id,is_marked")
        .eq("attempt_id", attemptId)
        .eq("owner_email", user.email)
    );
  }
  if (action === "exam.start") {
    const packageId = requireUuid(body.packageId, "packageId");
    const profile = await getProfile(user, "");
    const packageRow = await queryData(
      supabaseAdmin.from("exam_packages")
        .select("id,duration_seconds")
        .eq("id", packageId)
        .eq("is_published", true)
        .maybeSingle()
    );
    if (!packageRow) throw httpError(404, "Published exam package not found.");
    const questionCount = await queryCount(
      supabaseAdmin.from("package_questions")
        .select("question_id", { count: "exact", head: true })
        .eq("package_id", packageId)
    );
    if (!questionCount) throw httpError(409, "This package has no questions.");
    const attempt = await queryData(
      supabaseAdmin.from("exam_attempts")
        .insert({
          user_id: profile.user_id,
          owner_email: user.email,
          package_id: packageId,
          time_limit_seconds: packageRow.duration_seconds
        })
        .select("id")
        .single()
    );
    return attempt.id;
  }
  if (action === "answers.save") return saveAnswer(user, body);
  if (action === "exam.complete") return completeAttempt(user, body);
  if (action === "exam.result") return getAttemptResult(user, body);
  if (action === "exam.review") return getAttemptReview(user, body);
  if (action === "stats") {
    const [profiles, questionCount, packageCount, attemptCount] = await Promise.all([
      listProfilesForEmail(user.email),
      queryCount(supabaseAdmin.from("questions").select("id", { count: "exact", head: true }).eq("is_published", true)),
      queryCount(supabaseAdmin.from("exam_packages").select("id", { count: "exact", head: true }).eq("is_published", true)),
      queryCount(supabaseAdmin.from("exam_attempts").select("id", { count: "exact", head: true }).eq("owner_email", user.email))
    ]);
    return [profiles.length ? 1 : 0, questionCount, packageCount, attemptCount];
  }
  throw httpError(400, "Unknown data operation.");
}

async function handleUserData(req, res) {
  if (!supabaseAdmin) {
    sendJson(res, 503, { error: "Server data access is not configured. Set SUPABASE_SECRET_KEY in the server environment." });
    return;
  }
  const authorization = req.headers.authorization || "";
  const tokenMatch = authorization.match(/^Bearer\s+(.+)$/i);
  if (!tokenMatch) {
    sendJson(res, 401, { error: "Firebase authentication is required." });
    return;
  }

  let claims;
  try {
    claims = await firebaseAuth.verifyIdToken(tokenMatch[1]);
  } catch (error) {
    sendJson(res, 401, { error: "Firebase ID token is invalid or expired.", code: error.code || "invalid_token" });
    return;
  }
  const email = typeof claims.email === "string" ? claims.email.trim().toLowerCase() : "";
  if (!claims.uid || !email) {
    sendJson(res, 401, { error: "A verified Firebase user email is required." });
    return;
  }

  try {
    const body = await readJson(req);
    if (!body || typeof body !== "object" || Array.isArray(body)) {
      throw httpError(400, "Request body must be an object.");
    }
    const data = await executeAction(body.action, body, {
      uid: claims.uid,
      email,
      name: typeof claims.name === "string" ? claims.name : ""
    });
    sendJson(res, 200, { data });
  } catch (error) {
    const status = Number.isInteger(error.status) ? error.status : 500;
    if (status >= 500) console.error("Supabase user-data operation failed", error.message);
    sendJson(res, status, { error: error.message || "User data request failed." });
  }
}

module.exports = { handleUserData };
