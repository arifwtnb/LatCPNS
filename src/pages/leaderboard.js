import { state } from "../state/store.js";
import { shell } from "../ui/shell.js";
import { formatClock } from "../utils/format.js";
import { escapeHtml } from "../utils/dom.js";

export function leaderboardPage() {
  shell(`<div class="page-title"><div><h1>Leaderboard</h1><p>Hasil ujian selesai dari seluruh peserta.</p></div></div><section class="panel"><table class="table"><thead><tr><th>Rank</th><th>Peserta</th><th>Nilai</th><th>Durasi</th><th>Selesai</th></tr></thead><tbody>${state.leaderboard.map(row => `<tr><td><strong>${Number(row.place)}</strong></td><td>${escapeHtml(row.display_name)}</td><td><strong>${Number(row.total_score)}</strong></td><td>${formatClock(Number(row.duration_seconds || 0))}</td><td>${new Date(row.completed_at).toLocaleDateString("id-ID")}</td></tr>`).join("") || `<tr><td colspan="5">Belum ada hasil ujian.</td></tr>`}</tbody></table></section>`, "leaderboard");
}
