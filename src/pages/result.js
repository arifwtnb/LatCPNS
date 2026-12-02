import { state } from "../state/store.js";
import { shell } from "../ui/shell.js";
import { formatClock } from "../utils/format.js";
import { escapeHtml } from "../utils/dom.js";

export function resultPage() {
  const resultData = state.attemptResult;
  if (!resultData) {
    shell(`<section class="panel"><p>Belum ada hasil ujian untuk ditampilkan.</p><button class="btn btn-primary" data-route="history">Buka riwayat</button></section>`, "history");
    return;
  }
  const categories = resultData.category_scores || {};
  const total = Number(resultData.total_score || 0);
  const answered = Number(resultData.answered_count ?? Object.keys(state.answers).length);
  const questionCount = Number(resultData.question_count ?? state.questions.length);
  const duration = formatClock(Number(resultData.duration_seconds || 0));
  shell(`<div class="page-title"><div><h1>Hasil Ujian</h1><p>${escapeHtml(resultData.package_title || "Paket ujian")} • ${new Date(resultData.completed_at).toLocaleString("id-ID")}</p></div><button class="btn btn-outline" data-route="history">Riwayat</button></div>
    <section class="result-hero"><small>Nilai Total</small><h2>${total}</h2><p>Hasil tersimpan di akun Anda</p></section>
    <div class="score-grid">${Object.entries(categories).map(([code, score]) => `<div class="score-card"><small>${escapeHtml(code)}</small><strong>${Number(score)}</strong></div>`).join("")}</div>
    <div class="dashboard-grid"><section class="panel"><div class="panel-head"><h3>Ringkasan Jawaban</h3></div><table class="table"><tr><td>Terjawab</td><td>${answered}</td></tr><tr><td>Tidak dijawab</td><td>${Math.max(0, questionCount - answered)}</td></tr><tr><td>Durasi</td><td>${duration}</td></tr><tr><td>Pelanggaran</td><td>${Number(resultData.violation_count ?? state.violationCount)}</td></tr></table></section><section class="panel"><div class="panel-head"><h3>Pembahasan</h3></div><p>Lihat ulasan jawaban dan penjelasan setiap soal.</p><button class="btn btn-primary" data-route="review">Buka pembahasan</button></section></div>`, "history");
}
