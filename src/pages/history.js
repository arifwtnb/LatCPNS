import { state } from "../state/store.js";
import { shell } from "../ui/shell.js";
import { navigate } from "../router/navigator.js";
import { escapeHtml } from "../utils/dom.js";

export function historyPage() {
  shell(`<div class="page-title"><div><h1>Riwayat Latihan</h1><p>Ujian yang tersimpan di akun Anda.</p></div></div><section class="panel"><table class="table"><thead><tr><th>Paket</th><th>Jenis</th><th>Tanggal</th><th>Nilai</th><th>Status</th><th></th></tr></thead><tbody>${state.attempts.map(attempt => `<tr><td><strong>${escapeHtml(attempt.exam_packages?.title || "Paket dihapus")}</strong></td><td>${escapeHtml(attempt.exam_packages?.package_type || "—")}</td><td>${new Date(attempt.completed_at || attempt.started_at).toLocaleString("id-ID")}</td><td>${attempt.total_score == null ? "—" : Number(attempt.total_score)}</td><td><span class="status">${escapeHtml(attempt.status)}</span></td><td>${attempt.status === "completed" ? `<button class="btn btn-muted" data-attempt-result="${attempt.id}">Detail</button>` : "—"}</td></tr>`).join("") || `<tr><td colspan="6">Belum ada riwayat latihan.</td></tr>`}</tbody></table></section>`, "history");

  document.querySelectorAll("[data-attempt-result]").forEach(el => {
    el.onclick = () => {
      const attempt = state.attempts.find(item => item.id === el.dataset.attemptResult);
      if (!attempt) return;
      state.activeAttempt = attempt;
      state.attemptResult = null;
      state.attemptReview = [];
      navigate("result");
    };
  });
}
