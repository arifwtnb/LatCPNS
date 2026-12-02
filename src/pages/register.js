import { state } from "../state/store.js";
import {
  auth,
  createUserWithEmailAndPassword,
  updateProfile,
  authErrorMessage
} from "../services/firebase.js";
import { ensureProfile, userData } from "../services/userApi.js";
import { supabaseErrorMessage } from "../services/supabase.js";
import { navigate } from "../router/navigator.js";
import { getAppRoot, showAuthFeedback, toast } from "../utils/dom.js";

export function registerPage() {
  getAppRoot().innerHTML = `<main style="min-height:100vh;display:grid;place-items:center;background:linear-gradient(135deg,#edf7ff,#f8fbff)"><section class="card" style="width:min(420px,calc(100% - 32px));padding:28px"><div class="brand" style="justify-content:center;margin-bottom:24px"><span class="brand-mark">LC</span> LatCPNS</div><h2 style="text-align:center;margin:0 0 6px">Buat akun baru</h2><p style="text-align:center;color:#667085;margin:0 0 20px">Mulai persiapan SKD CPNS Anda</p><form id="registerForm"><label style="font-weight:700;font-size:13px">Nama lengkap</label><input id="registerName" type="text" required minlength="2" placeholder="Nama Anda" style="width:100%;padding:12px;margin:6px 0 12px;border:1px solid var(--line);border-radius:8px"><label style="font-weight:700;font-size:13px">Email</label><input id="registerEmail" type="email" required placeholder="nama@email.com" style="width:100%;padding:12px;margin:6px 0 12px;border:1px solid var(--line);border-radius:8px"><label style="font-weight:700;font-size:13px">Password</label><input id="registerPassword" type="password" required minlength="6" placeholder="Minimal 6 karakter" style="width:100%;padding:12px;margin:6px 0;border:1px solid var(--line);border-radius:8px"><button class="btn btn-primary" id="registerSubmit" type="submit" style="width:100%;margin-top:16px">Daftar Gratis</button></form><p id="authFeedback" role="status" style="display:none;color:#b42318;font-size:12px;line-height:1.5;margin:8px 0"></p><p style="text-align:center;color:#667085;font-size:12px;margin:14px 0 8px">Sudah punya akun? <a href="#login" data-route="login" style="color:var(--blue);font-weight:800">Masuk</a></p><button class="btn btn-muted" style="width:100%" data-route="home">Kembali ke Beranda</button></section></main>`;

  document.querySelector("#registerForm")?.addEventListener("submit", async event => {
    event.preventDefault();
    const button = document.querySelector("#registerSubmit");
    button.disabled = true;
    button.textContent = "Membuat akun...";
    let credential;
    try {
      credential = await createUserWithEmailAndPassword(
        auth,
        document.querySelector("#registerEmail").value.trim(),
        document.querySelector("#registerPassword").value
      );
    } catch (error) {
      console.error("Firebase sign-up failed", error);
      showAuthFeedback(authErrorMessage(error));
      button.disabled = false;
      button.textContent = "Daftar Gratis";
      return;
    }

    const displayName = document.querySelector("#registerName").value.trim();
    state.user = credential.user;
    button.textContent = "Menyimpan profil...";
    try {
      await updateProfile(credential.user, { displayName });
    } catch (error) {
      console.error("Firebase account was created but display name update failed", error);
    }

    let profileError = null;
    try {
      state.profile = await ensureProfile(credential.user, displayName);
      if (displayName && !state.profile?.display_name?.trim()) {
        state.profile = await userData("profile.update", { displayName });
      }
      state.user = auth.currentUser;
    } catch (error) {
      console.error("Firebase account was created but profile sync failed", error);
      profileError = error;
    }
    button.textContent = "Akun sudah dibuat";
    navigate("dashboard");
    if (profileError) {
      toast(supabaseErrorMessage(profileError));
    }
  });
}
