import { state } from "../state/store.js";
import { auth, signInWithEmailAndPassword, authErrorMessage } from "../services/firebase.js";
import { ensureProfile } from "../services/userApi.js";
import { supabaseErrorMessage } from "../services/supabase.js";
import { navigate } from "../router/navigator.js";
import { getAppRoot, showAuthFeedback, toast } from "../utils/dom.js";

export function loginPage() {
  getAppRoot().innerHTML = `<main style="min-height:100vh;display:grid;place-items:center;background:linear-gradient(135deg,#edf7ff,#f8fbff)"><section class="card" style="width:min(420px,calc(100% - 32px));padding:28px"><div class="brand" style="justify-content:center;margin-bottom:24px"><span class="brand-mark">LC</span> LatCPNS</div><h2 style="text-align:center;margin:0 0 6px">Masuk ke akun</h2><p style="text-align:center;color:#667085;margin:0 0 20px">Lanjutkan persiapan CPNS Anda</p><form id="loginForm"><label style="font-weight:700;font-size:13px">Email</label><input id="loginEmail" type="email" required placeholder="nama@email.com" style="width:100%;padding:12px;margin:6px 0 12px;border:1px solid var(--line);border-radius:8px"><label style="font-weight:700;font-size:13px">Password</label><input id="loginPassword" type="password" required minlength="6" placeholder="Minimal 6 karakter" style="width:100%;padding:12px;margin:6px 0;border:1px solid var(--line);border-radius:8px"><button class="btn btn-primary" id="loginSubmit" type="submit" style="width:100%;margin-top:16px">Masuk</button></form><p id="authFeedback" role="status" style="display:none;color:#b42318;font-size:12px;line-height:1.5;margin:8px 0"></p><p style="text-align:center;color:#667085;font-size:12px;margin:14px 0 8px">Belum punya akun? <a href="#register" data-route="register" style="color:var(--blue);font-weight:800">Daftar</a></p><button class="btn btn-muted" style="width:100%" data-route="home">Kembali ke Beranda</button></section></main>`;

  document.querySelector("#loginForm")?.addEventListener("submit", async event => {
    event.preventDefault();
    const button = document.querySelector("#loginSubmit");
    button.disabled = true;
    button.textContent = "Memproses...";
    let credential;
    try {
      credential = await signInWithEmailAndPassword(
        auth,
        document.querySelector("#loginEmail").value.trim(),
        document.querySelector("#loginPassword").value
      );
    } catch (error) {
      console.error("Firebase sign-in failed", error);
      showAuthFeedback(authErrorMessage(error));
      button.disabled = false;
      button.textContent = "Masuk";
      return;
    }
    state.user = credential.user;
    let profileError = null;
    try {
      state.profile = await ensureProfile(credential.user);
    } catch (error) {
      console.error("Firebase login succeeded but Supabase profile sync failed", error);
      profileError = error;
    }
    navigate("dashboard");
    if (profileError) {
      toast(supabaseErrorMessage(profileError));
    }
  });
}
