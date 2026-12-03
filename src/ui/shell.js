import { state } from "../state/store.js";
import { escapeHtml, getAppRoot } from "../utils/dom.js";

export function stat(label, value, detail) {
  return `<div class="stat-card"><div class="stat-label">${label}</div><div class="stat-value">${value}</div><small style="color:#12a150">${detail}</small></div>`;
}

export function shell(content, active = "dashboard") {
  const links = [
    ["dashboard", "⌂", "Dashboard"],
    ["practice", "▤", "Latihan SKD"],
    ["library", "▧", "Perpustakaan"],
    ["instruction", "◷", "Simulasi CAT"],
    ["leaderboard", "↗", "Leaderboard"],
    ["history", "◴", "Riwayat"],
    ["profile", "◉", "Profil"]
  ];
  const displayName = state.profile?.display_name || state.user?.displayName || state.user?.email?.split("@")[0] || "Peserta";
  const initials = displayName.split(" ").filter(Boolean).map(part => part[0]).join("").slice(0, 2).toUpperCase();
  const admin = state.route === "admin";
  const pageNames = {
    dashboard: "Dashboard",
    practice: "Latihan SKD",
    library: "Perpustakaan",
    instruction: "Simulasi CAT",
    leaderboard: "Leaderboard",
    history: "Riwayat latihan",
    profile: "Profil",
    admin: "Ringkasan Data",
    result: "Hasil ujian",
    review: "Pembahasan"
  };
  const pageName = pageNames[state.route] || "Dashboard";
  getAppRoot().innerHTML = `<div class="app-shell">
    <aside class="sidebar">
      <a class="sidebar-brand" href="#dashboard" data-route="dashboard"><span class="brand-mark">LC</span><span><strong>LatCPNS</strong><small>RUANG BELAJAR</small></span></a>
      <div class="sidebar-label">MENU UTAMA</div>
      <nav class="side-nav">${links.slice(0, 5).map(([route, icon, label]) => `<button class="side-link ${active === route ? "active" : ""}" data-route="${route}" title="${label}" aria-label="${label}"><span class="side-icon">${icon}</span><span>${label}</span></button>`).join("")}</nav>
      <div class="sidebar-label">AKTIVITAS</div>
      <nav class="side-nav">${links.slice(5).map(([route, icon, label]) => `<button class="side-link ${active === route ? "active" : ""}" data-route="${route}" title="${label}" aria-label="${label}"><span class="side-icon">${icon}</span><span>${label}</span></button>`).join("")}<button class="side-link ${admin ? "active" : ""}" data-route="admin" title="Ringkasan Data" aria-label="Ringkasan Data"><span class="side-icon">▦</span><span>Ringkasan Data</span></button></nav>
      <div class="sidebar-spacer"></div>
      <div class="sidebar-note"><span class="note-spark">✦</span><strong>Terus bertumbuh.</strong><p>Satu langkah kecil hari ini mendekatkanmu pada tujuan.</p><button data-route="library">Jelajahi materi <span>↗</span></button></div>
      <div class="sidebar-account"><div class="avatar">${initials}</div><div><strong>${escapeHtml(displayName)}</strong><small>Peserta CPNS</small></div><button class="account-more" id="logoutButton" data-logout title="Keluar" style="border:0;background:none">↪</button></div>
    </aside>
    <header class="app-topbar"><div class="topbar-context"><span>RUANG BELAJAR <i>/</i></span><strong>${pageName}</strong></div><div class="topbar-tools"><label class="topbar-search"><span>⌕</span><input placeholder="Cari latihan atau materi..." /></label><button class="topbar-icon" aria-label="Notifikasi">♧<i></i></button><button class="btn btn-outline topbar-logout" data-logout type="button">Keluar</button><button class="avatar topbar-avatar" data-route="profile" title="Profil" aria-label="Profil" style="border:2px solid white;padding:0">${initials}</button></div></header>
    <main class="main">${content}</main>
  </div>`;
}
