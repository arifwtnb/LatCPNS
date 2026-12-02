import { state } from "../state/store.js";
import { supabase, queryData } from "./supabase.js";
import { userData, showDataError } from "./userApi.js";
import { formatDuration, formatClock } from "../utils/format.js";
import { toast } from "../utils/dom.js";
import {
  enterFullscreen,
  acquireExamLock,
  releaseExamLock,
  setExamTimerResumer
} from "../utils/examGuard.js";
import { navigate } from "../router/navigator.js";

export async function loadPackages() {
  const rows = await queryData(
    supabase.from("exam_packages")
      .select("id,slug,title,description,package_type,duration_seconds,package_categories(category_code,question_count)")
      .eq("is_published", true)
      .order("created_at", { ascending: false })
  );
  return rows.map(row => ({
    ...row,
    count: (row.package_categories || []).reduce((total, item) => total + Number(item.question_count || 0), 0),
    category: (row.package_categories || []).map(item => item.category_code).join(" • "),
    duration: formatDuration(row.duration_seconds)
  }));
}

export async function loadPackageQuestions(packageId) {
  const rows = await queryData(
    supabase.from("package_questions")
      .select("position,questions(id,category_code,prompt,question_options(id,option_label,body))")
      .eq("package_id", packageId)
      .order("position")
  );
  return rows.filter(row => row.questions).map(row => ({
    id: row.questions.id,
    category: row.questions.category_code,
    text: row.questions.prompt,
    options: row.questions.question_options.sort((a, b) => a.option_label.localeCompare(b.option_label))
  }));
}

export async function beginExam(packageId) {
  enterFullscreen();
  if (!acquireExamLock()) return;
  try {
    const selected = state.packages.find(item => item.id === packageId);
    if (!selected) throw new Error("Paket ujian tidak tersedia.");
    const loadedQuestions = await loadPackageQuestions(packageId);
    if (!loadedQuestions.length) throw new Error("Paket ini belum memiliki soal.");
    const attemptId = await userData("exam.start", { packageId });
    state.activeAttempt = {
      id: attemptId,
      package_id: packageId,
      started_at: new Date().toISOString(),
      time_limit_seconds: selected.duration_seconds
    };
    state.selectedPackageId = packageId;
    state.selectedPackage = selected;
    state.questions = loadedQuestions;
    state.answers = {};
    state.marked = new Set();
    state.current = 0;
    state.seconds = selected.duration_seconds;
    state.violationCount = 0;
    state.submitting = false;
    navigate("exam");
  } catch (error) {
    releaseExamLock();
    showDataError(error);
  }
}

export async function persistCurrentAnswer() {
  const question = state.questions[state.current];
  await userData("answers.save", {
    attemptId: state.activeAttempt.id,
    questionId: question.id,
    selectedOptionId: state.answers[state.current] || null,
    isMarked: state.marked.has(state.current)
  });
}

export async function saveAnswer(answer, onSaved) {
  if (state.examLocked) {
    toast("Ujian sedang dibekukan");
    return;
  }
  state.answers[state.current] = answer;
  state.saving = true;
  const saveStateEl = document.querySelector("#saveState");
  if (saveStateEl) saveStateEl.textContent = "Menyimpan...";
  try {
    await persistCurrentAnswer();
    state.saving = false;
    const updatedSaveEl = document.querySelector("#saveState");
    if (updatedSaveEl) updatedSaveEl.textContent = "Tersimpan";
    if (typeof onSaved === "function") onSaved();
  } catch (error) {
    state.saving = false;
    const failedSaveEl = document.querySelector("#saveState");
    if (failedSaveEl) failedSaveEl.textContent = "Gagal menyimpan";
    showDataError(error);
  }
}

export function startTimer() {
  clearInterval(window.examTimer);
  const timer = document.querySelector("#timer");
  if (timer) timer.textContent = formatClock(state.seconds);
  window.examTimer = setInterval(() => {
    state.seconds--;
    const activeTimer = document.querySelector("#timer");
    if (activeTimer) activeTimer.textContent = formatClock(state.seconds);
    if (state.seconds <= 0) submitExam();
  }, 1000);
}

setExamTimerResumer(startTimer);

export async function submitExam() {
  if (!state.activeAttempt || state.submitting) return;
  state.submitting = true;
  clearInterval(window.examTimer);
  try {
    state.attemptResult = await userData("exam.complete", {
      attemptId: state.activeAttempt.id,
      durationSeconds: state.activeAttempt.time_limit_seconds - state.seconds,
      violationCount: state.violationCount
    });
    releaseExamLock();
    navigate("result");
  } catch (error) {
    state.submitting = false;
    showDataError(error);
  }
}
