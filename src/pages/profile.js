import { state } from "../state/store.js";
import { shell } from "../ui/shell.js";
import { auth, updateProfile } from "../services/firebase.js";
import { userData, showDataError } from "../services/userApi.js";
import { render } from "../router/navigator.js";
import { escapeHtml, toast } from "../utils/dom.js";

export function profilePage() {
  const displayName = state.profile?.display_name || state.user?.displayName || state.user?.email?.split("@")[0] || "Peserta";
  const email = state.profile?.email || state.user?.email || "";
  const initials = displayName.split(" ").filter(Boolean).map(part => part[0]).join("").slice(0, 2).toUpperCase();
  shell(`<div class="page-title"><div><h1>Profil Pengguna</h1><p>Kelola informasi akun Anda.</p></div></div><section class="panel" style="max-width:720px"><div style="display:flex;flex-wrap:wrap;gap:16px;align-items:center;margin-bottom:20px"><div class="avatar" style="width:64px;height:64px;font-size:20px;margin:0">${initials}</div><div><h2 style="margin:0">${escapeHtml(displayName)}</h2><small style="color:#667085">${escapeHtml(email)}</small></div></div><label style="display:block;margin:12px 0 6px;font-weight:700">Nama lengkap</label><input id="profileName" value="${escapeHtml(displayName)}" style="width:100%;padding:12px;border:1px solid var(--line);border-radius:8px"><label style="display:block;margin:12px 0 6px;font-weight:700">Email</label><input value="${escapeHtml(email)}" disabled style="width:100%;padding:12px;border:1px solid var(--line);border-radius:8px;background:#f8fafc"><div style="display:flex;flex-wrap:wrap;justify-content:space-between;gap:10px;margin-top:18px"><button class="btn btn-danger" data-logout type="button">Keluar Akun</button><button class="btn btn-primary" id="saveProfile">Simpan Perubahan</button></div></section>`, "profile");

  const saveBtn = document.querySelector("#saveProfile");
  if (saveBtn) {
    saveBtn.onclick = async () => {
      const name = document.querySelector("#profileName").value.trim();
      if (!name) return toast("Nama tidak boleh kosong");
      try {
        await updateProfile(auth.currentUser, { displayName: name });
        await userData("profile.update", { displayName: name });
        state.user = auth.currentUser;
        state.profile = { ...state.profile, display_name: name };
        toast("Profil berhasil diperbarui");
        render();
      } catch (error) {
        showDataError(error);
      }
    };
  }
}
