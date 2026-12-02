import { state } from "../state/store.js";

export function topNav() {
  const authAction = state.user
    ? `<button class="btn btn-primary" data-route="dashboard">Buka Dashboard</button>`
    : `<button class="btn btn-outline" data-route="login">Masuk</button><button class="btn btn-primary" data-route="register">Daftar Gratis</button>`;
  return `<header class="topbar">
    <a class="brand" href="#home" data-route="home"><span class="brand-mark">LC</span> LatCPNS</a>
    <nav class="nav">
      <a href="#home" data-route="home">Beranda</a>
      <a href="#dashboard" data-route="dashboard">Latihan SKD</a>
      <a href="#library" data-route="library">Perpustakaan</a>
      <a href="#instruction" data-route="instruction">Simulasi CAT</a>
      <a href="#leaderboard" data-route="leaderboard">Leaderboard</a>
      <div class="nav-actions">${authAction}</div>
    </nav>
  </header>`;
}
