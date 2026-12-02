import { state } from "../state/store.js";
import { auth, signOut } from "../services/firebase.js";
import { supabaseErrorMessage } from "../services/supabase.js";
import { showDataError } from "../services/userApi.js";
import { loadRouteData } from "../services/routeLoader.js";
import { escapeHtml, getAppRoot } from "../utils/dom.js";
import { navigate, setRenderer } from "./navigator.js";

import { landingPage } from "../pages/landing.js";
import { dashboardPage } from "../pages/dashboard.js";
import { practicePage } from "../pages/practice.js";
import { libraryPage } from "../pages/library.js";
import { instructionPage } from "../pages/instruction.js";
import { examPage } from "../pages/exam.js";
import { resultPage } from "../pages/result.js";
import { reviewPage } from "../pages/review.js";
import { leaderboardPage } from "../pages/leaderboard.js";
import { historyPage } from "../pages/history.js";
import { profilePage } from "../pages/profile.js";
import { adminPage } from "../pages/admin.js";
import { loginPage } from "../pages/login.js";
import { registerPage } from "../pages/register.js";

const routes = {
  home: landingPage,
  dashboard: dashboardPage,
  practice: practicePage,
  library: libraryPage,
  instruction: instructionPage,
  exam: examPage,
  result: resultPage,
  review: reviewPage,
  leaderboard: leaderboardPage,
  history: historyPage,
  profile: profilePage,
  admin: adminPage,
  login: loginPage,
  register: registerPage
};

export const protectedRoutes = new Set([
  "dashboard", "practice", "library", "instruction", "exam",
  "result", "review", "leaderboard", "history", "profile", "admin"
]);

function bindGlobalNavigation() {
  document.querySelectorAll("[data-route]").forEach(el => {
    el.onclick = event => {
      event.preventDefault();
      navigate(el.dataset.route);
    };
  });

  const logoutButton = document.querySelector("#logoutButton");
  if (logoutButton) {
    logoutButton.onclick = async () => {
      try {
        await signOut(auth);
        navigate("home");
      } catch (error) {
        showDataError(error);
      }
    };
  }

  document.querySelectorAll("[data-start-package]").forEach(el => {
    el.onclick = () => {
      state.selectedPackageId = el.dataset.startPackage;
      navigate("instruction");
    };
  });
}

export async function render() {
  const root = getAppRoot();
  if (protectedRoutes.has(state.route) && state.authLoading) {
    root.innerHTML = `<main style="min-height:100vh;display:grid;place-items:center;background:var(--paper)"><div class="brand"><span class="brand-mark">LC</span> Memuat akun...</div></main>`;
    return;
  }
  if (protectedRoutes.has(state.route) && !state.user) {
    state.route = "login";
    location.hash = "login";
  }

  const route = state.route;
  const loadId = ++state.loadId;
  if ((state.user || route === "home") && !["login", "register"].includes(route)) {
    root.innerHTML = `<main style="min-height:100vh;display:grid;place-items:center;background:var(--paper)"><div class="brand"><span class="brand-mark">LC</span> Memuat data...</div></main>`;
    try {
      await loadRouteData(route);
    } catch (error) {
      if (loadId !== state.loadId) return;
      console.error("Page data load failed", error);
      root.innerHTML = `<main style="min-height:100vh;display:grid;place-items:center;background:var(--paper)"><section class="card" style="padding:24px;max-width:520px"><h2>Data gagal dimuat</h2><p>${escapeHtml(supabaseErrorMessage(error))}</p><button class="btn btn-primary" id="retryLoad">Coba lagi</button></section></main>`;
      document.querySelector("#retryLoad").onclick = () => render();
      return;
    }
    if (loadId !== state.loadId || route !== state.route) return;
  }

  if (route === "exam" && !state.activeAttempt) {
    state.route = "instruction";
    location.hash = "instruction";
    return render();
  }

  (routes[route] || landingPage)();
  bindGlobalNavigation();
}

setRenderer(render);
