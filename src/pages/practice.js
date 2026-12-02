import { state } from "../state/store.js";
import { shell } from "../ui/shell.js";
import { escapeHtml } from "../utils/dom.js";

export function practicePage() {
  shell(`<div class="page-title"><div><h1>Latihan SKD</h1><p>Pilih paket latihan berdasarkan kategori.</p></div></div>
    <section class="panel" style="margin-top:18px"><div class="panel-head"><h3>Paket Tersedia</h3></div>${state.packages.length ? state.packages.map((p, i) => `<div class="package-row"><div class="package-icon">${i + 1}</div><div><strong>${escapeHtml(p.title)}</strong><small>${escapeHtml(p.category)} • ${p.count} soal • ${escapeHtml(p.duration)}</small></div><button class="btn btn-primary" data-start-package="${p.id}">Mulai</button></div>`).join("") : `<p class="empty-state">Belum ada paket yang dipublikasikan.</p>`}</section>`, "practice");
}
