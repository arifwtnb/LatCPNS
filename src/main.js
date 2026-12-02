import { state } from "./state/store.js";
import { auth, onAuthStateChanged } from "./services/firebase.js";
import { ensureProfile, showDataError } from "./services/userApi.js";
import {
  enterFullscreen,
  preventExamExitKeys,
  releaseExamLock,
  showFullscreenLock
} from "./utils/examGuard.js";
import { protectedRoutes, render } from "./router/router.js";

window.addEventListener("hashchange", () => {
  state.route = location.hash.slice(1) || "home";
  render();
});

document.addEventListener("fullscreenchange", () => {
  if (!document.fullscreenElement && state.examStarted && state.route === "exam") {
    showFullscreenLock("ESC atau keluar fullscreen terdeteksi.");
    const root = document.documentElement;
    if (root.requestFullscreen) {
      setTimeout(() => {
        root.requestFullscreen().catch(() => {});
      }, 100);
    }
  }
});

document.addEventListener("keydown", preventExamExitKeys, true);

window.addEventListener("beforeunload", () => {
  if (state.examStarted) releaseExamLock();
});

if (state.route === "exam" && !state.examStarted) {
  enterFullscreen();
}

onAuthStateChanged(auth, async user => {
  state.user = user;
  state.profile = null;
  if (user) {
    try {
      state.profile = await ensureProfile(user);
    } catch (error) {
      showDataError(error);
    }
  } else {
    state.activeAttempt = null;
    state.attemptResult = null;
    state.attemptReview = [];
  }
  state.authLoading = false;
  if (!user && protectedRoutes.has(state.route)) {
    state.route = "login";
    location.hash = "login";
  }
  render();
});
