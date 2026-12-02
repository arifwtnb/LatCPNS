import { state } from "../state/store.js";
import { supabase, queryData } from "./supabase.js";
import { userData } from "./userApi.js";
import { loadPackages, loadPackageQuestions } from "./examService.js";

export async function loadRouteData(route) {
  if (route === "home") {
    state.categories = await queryData(
      supabase.from("exam_categories").select("code,name,description").order("code")
    );
    state.packages = await loadPackages();
  }
  if (route === "dashboard" || route === "practice" || route === "instruction") {
    state.packages = await loadPackages();
  }
  if (route === "instruction") {
    if (!state.packages.some(item => item.id === state.selectedPackageId)) {
      state.selectedPackageId = (
        state.packages.find(item => item.package_type === "simulation") || state.packages[0]
      )?.id || null;
    }
    state.selectedPackage = state.packages.find(item => item.id === state.selectedPackageId) || null;
  }
  if (route === "library") {
    state.categories = await queryData(
      supabase.from("exam_categories").select("code,name,description").order("code")
    );
    state.studyBooks = await queryData(
      supabase.from("study_materials")
        .select("id,category_code,title,subtitle,read_time_minutes,cover_image_url,content_html")
        .eq("is_published", true)
        .order("title")
    );
    if (state.user) {
      const progress = await userData("progress.list");
      state.studyProgress = Object.fromEntries(progress.map(item => [item.material_id, item]));
    }
  }
  if (route === "dashboard" || route === "leaderboard") {
    state.leaderboard = await queryData(supabase.rpc("get_leaderboard", { p_limit: 5 }));
  }
  if (route === "dashboard") {
    state.profile = await userData("profile.get", { displayName: state.user?.displayName || "" });
    state.attempts = await userData("attempts.dashboard");
  }
  if (route === "history") {
    state.attempts = await userData("attempts.history");
  }
  if (route === "exam" && !state.activeAttempt) {
    const active = await userData("attempts.active");
    if (active.length) {
      state.activeAttempt = active[0];
      if (!state.packages.length) state.packages = await loadPackages();
      state.selectedPackage = state.packages.find(item => item.id === active[0].package_id) || {
        id: active[0].package_id,
        duration_seconds: active[0].time_limit_seconds
      };
      state.questions = await loadPackageQuestions(active[0].package_id);
      const saved = await userData("answers.list", { attemptId: active[0].id });
      state.answers = {};
      state.marked = new Set();
      state.questions.forEach((question, index) => {
        const answer = saved.find(item => item.question_id === question.id);
        if (answer?.selected_option_id) state.answers[index] = answer.selected_option_id;
        if (answer?.is_marked) state.marked.add(index);
      });
      const elapsed = Math.floor((Date.now() - new Date(active[0].started_at).getTime()) / 1000);
      state.seconds = Math.max(0, active[0].time_limit_seconds - elapsed);
    }
  }
  if (route === "leaderboard") {
    state.leaderboard = await queryData(supabase.rpc("get_leaderboard", { p_limit: 100 }));
  }
  if (route === "profile") {
    state.profile = await userData("profile.get", { displayName: state.user?.displayName || "" });
  }
  if (route === "result" && state.activeAttempt) {
    state.attemptResult = await userData("exam.result", { attemptId: state.activeAttempt.id });
  }
  if (route === "review" && state.activeAttempt) {
    state.attemptReview = await userData("exam.review", { attemptId: state.activeAttempt.id });
  }
  if (route === "admin") {
    state.dashboardStats = await userData("stats");
  }
}
