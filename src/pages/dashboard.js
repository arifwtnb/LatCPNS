import { state } from "../state/store.js";
import { shell, stat } from "../ui/shell.js";
import { escapeHtml } from "../utils/dom.js";

export function dashboardPage() {
  const completed = state.attempts.filter(attempt => attempt.status === "completed");
  const scores = completed.map(attempt => Number(attempt.total_score || 0));
  const average = scores.length ? Math.round(scores.reduce((sum, score) => sum + score, 0) / scores.length) : 0;
  const best = scores.length ? Math.max(...scores) : 0;
  const rank = state.leaderboard.findIndex(row => row.user_id === state.user.uid) + 1;
  const welcomeName = state.profile?.display_name || state.user.displayName || state.user.email;

  shell(`<section class="dashboard-welcome"><div class="welcome-copy"><span class="welcome-kicker"><i></i> RUANG BELAJAR</span><h1>Selamat datang,<br><em>${escapeHtml(welcomeName)}</em></h1><p>Lanjutkan persiapan SKD dan pantau perkembangan latihan Anda.</p><button class="btn btn-light" data-route="instruction">Mulai latihan <span>↗</span></button></div><div class="welcome-art" aria-hidden="true"><div class="art-orbit orbit-one"></div><div class="art-orbit orbit-two"></div><div class="art-star">✳</div><div class="art-score"><span>NILAI TERBAIK</span><strong>${best}</strong><small>${completed.length} ujian selesai</small></div><div class="art-caption">UJIAN SELESAI <strong>${completed.length}</strong></div></div></section>
    <div class="stats-grid">${stat("Ujian Selesai", completed.length, "Total tersimpan")}${stat("Rata-rata SKD", average, "Nilai rata-rata")}${stat("Nilai Tertinggi", best, "Nilai terbaik")}${stat("Peringkat", rank || "—", rank ? "Leaderboard" : "Belum masuk")}</div>
    <div class="dashboard-grid"><section class="panel"><div class="panel-head"><h3>Paket Tersedia</h3><button class="btn btn-muted" data-route="practice">Lihat semua</button></div>
      ${state.packages.length ? state.packages.slice(0, 4).map((p, i) => `<div class="package-row"><div class="package-icon">${i + 1}</div><div><strong>${escapeHtml(p.title)}</strong><small>${escapeHtml(p.category)} • ${p.count} soal • ${escapeHtml(p.duration)}</small></div><button class="btn btn-outline" data-start-package="${p.id}">Mulai</button></div>`).join("") : `<p class="empty-state">Belum ada paket latihan yang dipublikasikan.</p>`}</section>
      <section class="panel"><div class="panel-head"><h3>Leaderboard</h3><button class="btn btn-muted" data-route="leaderboard">Lihat</button></div>
      ${state.leaderboard.length ? state.leaderboard.slice(0, 5).map((row, i) => `<div class="rank-row"><div class="rank-num">${i + 1}</div><div class="rank-avatar">${escapeHtml((row.display_name || "P").slice(0, 2).toUpperCase())}</div><strong>${escapeHtml(row.display_name || "Peserta")}</strong><strong>${Number(row.total_score || 0)}</strong></div>`).join("") : `<p class="empty-state">Belum ada hasil ujian.</p>`}</section></div>`, "dashboard");
}
