import { state } from "../state/store.js";
import { shell } from "../ui/shell.js";
import { beginExam } from "../services/examService.js";
import { render } from "../router/navigator.js";
import { escapeHtml } from "../utils/dom.js";

export function instructionPage() {
  const selected = state.selectedPackage;
  shell(`<div class="page-title"><div><h1>Instruksi Ujian</h1><p>Pilih paket latihan dari konten yang dipublikasikan.</p></div></div>
    <section class="panel" style="max-width:760px;margin:auto"><label for="packageSelect" style="font-weight:800">Paket ujian</label><select id="packageSelect" style="width:100%;margin:8px 0 18px;padding:12px;border:1px solid var(--line);border-radius:8px">${state.packages.map(item => `<option value="${item.id}" ${item.id === selected?.id ? "selected" : ""}>${escapeHtml(item.title)}</option>`).join("")}</select>
      ${selected ? `<div class="panel-head"><div><small style="color:var(--blue);font-weight:800">${escapeHtml(selected.package_type.toUpperCase())}</small><h2 style="margin:7px 0">${escapeHtml(selected.title)}</h2><p>${escapeHtml(selected.description)}</p></div><span class="status">${selected.count} Soal</span></div>
      <table class="table"><tr><td>Durasi</td><td>${escapeHtml(selected.duration)}</td></tr><tr><td>Kategori</td><td>${escapeHtml(selected.category || "—")}</td></tr></table>` : `<p class="empty-state">Belum ada paket ujian yang dipublikasikan.</p>`}
      <div style="border-top:1px solid var(--line);margin-top:12px;padding-top:16px"><h3>Petunjuk Pengerjaan</h3><ul style="color:var(--muted);line-height:1.9"><li>Pilih satu jawaban untuk setiap soal.</li><li>Gunakan tombol ragu-ragu untuk menandai soal.</li><li>Jawaban tersimpan ke Supabase secara otomatis.</li></ul></div>
      <div style="display:flex;justify-content:flex-end;gap:10px"><button class="btn btn-muted" data-route="dashboard">Kembali</button><button class="btn btn-primary" id="startExam" ${selected ? "" : "disabled"}>Mulai Ujian</button></div></section>`, "instruction");

  const packageSelect = document.querySelector("#packageSelect");
  if (packageSelect) {
    packageSelect.onchange = () => {
      state.selectedPackageId = packageSelect.value;
      render();
    };
  }
  const startExamButton = document.querySelector("#startExam");
  if (startExamButton) {
    startExamButton.onclick = () => beginExam(state.selectedPackageId);
  }
}
