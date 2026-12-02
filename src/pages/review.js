import { state } from "../state/store.js";
import { shell } from "../ui/shell.js";
import { escapeHtml } from "../utils/dom.js";

export function reviewPage() {
  shell(`<div class="page-title"><div><h1>Pembahasan Soal</h1><p>${escapeHtml(state.attemptResult?.package_title || "Ujian tersimpan")}</p></div><button class="btn btn-outline" data-route="result">Kembali ke hasil</button></div>
    ${state.attemptReview.length ? state.attemptReview.map((question, index) => `<article class="card review-card"><div class="question-meta"><strong>Soal ${index + 1}</strong><span class="status">${escapeHtml(question.category_code)}</span></div><h3 style="font-size:16px">${escapeHtml(question.prompt)}</h3>${question.options.map(option => `<div class="review-answer" style="margin:6px 0;background:${option.is_correct ? "#eaf4ff" : option.id === question.selected_option_id ? "#fff0f0" : "#f8fafc"}">${escapeHtml(option.label)}. ${escapeHtml(option.body)}${option.is_correct ? " — Jawaban benar" : option.id === question.selected_option_id ? " — Jawaban Anda" : ""}</div>`).join("")}<p style="color:#667085;font-size:13px"><strong>Pembahasan:</strong> ${escapeHtml(question.explanation || "Tidak ada pembahasan.")}</p></article>`).join("") : `<p class="empty-state">Tidak ada pembahasan untuk ujian ini.</p>`}`, "history");
}
