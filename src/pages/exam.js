import { state } from "../state/store.js";
import { persistCurrentAnswer, saveAnswer, startTimer, submitExam } from "../services/examService.js";
import { showDataError } from "../services/userApi.js";
import { escapeHtml, getAppRoot } from "../utils/dom.js";

function renderQuestion() {
  const q = state.questions[state.current];
  document.querySelector("#questionPanel").innerHTML = `<div class="question-meta"><strong>Soal ${state.current + 1} dari ${state.questions.length}</strong><span class="status">${escapeHtml(q.category)}</span></div><div class="question-text">${escapeHtml(q.text)}</div>
    ${q.options.map(option => `<button class="option ${state.answers[state.current] === option.id ? "selected" : ""}" data-answer="${option.id}"><span class="option-letter">${escapeHtml(option.option_label)}</span><span>${escapeHtml(option.body)}</span></button>`).join("")}
    <div class="exam-actions"><button class="btn btn-muted" id="prevQ" ${state.current === 0 ? "disabled" : ""}>‹ Sebelumnya</button><button class="btn ${state.marked.has(state.current) ? "btn-danger" : "btn-outline"}" id="markQ">${state.marked.has(state.current) ? "Hapus Ragu-ragu" : "Tandai Ragu-ragu"}</button><button class="btn btn-primary" id="nextQ">${state.current === state.questions.length - 1 ? "Selesai" : "Selanjutnya ›"}</button></div>`;

  document.querySelector("#questionGrid").innerHTML = state.questions
    .map((_, i) => `<button class="qnum ${state.answers[i] != null ? "answered" : ""} ${state.marked.has(i) ? "marked" : ""} ${i === state.current ? "current" : ""}" data-q="${i}">${i + 1}</button>`)
    .join("");

  document.querySelectorAll("[data-answer]").forEach(el => {
    el.onclick = () => saveAnswer(el.dataset.answer, renderQuestion);
  });
  document.querySelectorAll("[data-q]").forEach(el => {
    el.onclick = () => {
      state.current = Number(el.dataset.q);
      renderQuestion();
    };
  });
  document.querySelector("#prevQ").onclick = () => {
    if (state.current > 0) {
      state.current--;
      renderQuestion();
    }
  };
  document.querySelector("#markQ").onclick = async () => {
    state.marked.has(state.current) ? state.marked.delete(state.current) : state.marked.add(state.current);
    try {
      await persistCurrentAnswer();
      renderQuestion();
    } catch (error) {
      showDataError(error);
    }
  };
  document.querySelector("#nextQ").onclick = () => {
    if (state.current < state.questions.length - 1) {
      state.current++;
      renderQuestion();
    } else {
      submitExam();
    }
  };
  document.querySelector("#submitExam").onclick = submitExam;
}

export function examPage() {
  if (!state.activeAttempt || !state.questions.length) {
    getAppRoot().innerHTML = `<main class="main"><section class="panel"><h2>Tidak ada ujian aktif</h2><p>Mulai ujian dari paket yang tersedia.</p><button class="btn btn-primary" data-route="instruction">Pilih paket</button></section></main>`;
    return;
  }
  getAppRoot().innerHTML = `<div class="exam-layout"><header class="exam-header"><div class="brand"><span class="brand-mark">LC</span> LatCPNS</div><div class="timer" id="timer">01:30:00</div></header>
    <div class="exam-body"><section class="card question-panel" id="questionPanel"></section><aside class="card nav-panel"><div class="legend"><span><i class="dot" style="background:#12a150"></i> Dijawab</span><span><i class="dot" style="background:#ef8e23"></i> Ragu</span><span><i class="dot" style="background:#e6edf3"></i> Kosong</span></div><div class="question-grid" id="questionGrid"></div><div class="save-state" id="saveState">Tersimpan otomatis</div><button class="btn btn-primary" style="width:100%;margin-top:14px" id="submitExam">Selesai Ujian</button></aside></div></div>`;
  renderQuestion();
  startTimer();
}
