import { state } from "../state/store.js";
import { toast } from "../utils/dom.js";

const examLockKey = "latcpns-active-exam-tab";
let examChannel = null;
let examHeartbeat = null;
let onResumeExamTimer = () => {};

export function setExamTimerResumer(fn) {
  onResumeExamTimer = typeof fn === "function" ? fn : () => {};
}

export function enterFullscreen() {
  const root = document.documentElement;
  if (!document.fullscreenElement && root.requestFullscreen) {
    root.requestFullscreen().catch(() => {
      showFullscreenLock("Browser tidak mengizinkan mode fullscreen.");
    });
  }
  state.examStarted = true;
  openExamChannel();
}

export function preventExamExitKeys(event) {
  if (!state.examStarted || state.route !== "exam") return;
  if (
    event.key === "Escape" ||
    event.key === "F11" ||
    (event.altKey && event.key === "Tab") ||
    (event.ctrlKey && event.key === "l") ||
    (event.ctrlKey && event.key === "w")
  ) {
    event.preventDefault();
    event.stopPropagation();
  }
}

export function showFullscreenLock(message = "Mode fullscreen harus aktif selama ujian.") {
  if (document.querySelector("#fullscreen-lock")) return;
  state.examLocked = true;
  clearInterval(window.examTimer);
  state.violationCount++;
  const overlay = document.createElement("div");
  overlay.id = "fullscreen-lock";
  overlay.innerHTML = `<div class="multitab-card"><div class="multitab-icon">!</div><h2>Mode fullscreen diperlukan</h2><p>${message} Pelanggaran tercatat: ${state.violationCount}</p><button class="btn btn-primary" id="resumeFullscreen">Aktifkan Fullscreen</button></div>`;
  document.body.appendChild(overlay);
  document.querySelector("#resumeFullscreen").onclick = () => {
    const root = document.documentElement;
    if (!root.requestFullscreen) return;
    root.requestFullscreen().then(() => {
      state.examLocked = false;
      overlay.remove();
      if (state.route === "exam") onResumeExamTimer();
    }).catch(() => toast("Fullscreen ditolak browser"));
  };
}

export function showTabSwitchLock() {
  if (document.querySelector("#tabswitch-lock")) return;
  state.violationCount++;
  state.examLocked = true;
  const overlay = document.createElement("div");
  overlay.id = "tabswitch-lock";
  overlay.innerHTML = `<div class="multitab-card"><div class="multitab-icon">!</div><h2>Pindah tab terdeteksi</h2><p>Jaga halaman ujian tetap aktif. Pelanggaran tercatat (${state.violationCount}).</p><button class="btn btn-primary" id="resumeExam">Kembali ke ujian</button></div>`;
  document.body.appendChild(overlay);
  document.querySelector("#resumeExam").onclick = () => {
    state.examLocked = false;
    overlay.remove();
  };
}

export function openExamChannel() {
  if (!("BroadcastChannel" in window) || examChannel) return;
  examChannel = new BroadcastChannel("latcpns-exam-session");
  examChannel.onmessage = event => {
    if (!state.examStarted || event.data.tabId === state.tabId) return;
    if (event.data.type === "exam-open") {
      lockExamForMultiTab();
      examChannel.postMessage({ type: "exam-conflict", tabId: state.tabId });
    }
    if (event.data.type === "exam-conflict") lockExamForMultiTab();
  };
}

function hasActiveExamLock() {
  try {
    const active = JSON.parse(localStorage.getItem(examLockKey));
    if (!active || active.tabId === state.tabId) return false;
    return Date.now() - Number(active.updatedAt || 0) < 5000;
  } catch (_) {
    return false;
  }
}

export function acquireExamLock() {
  if (hasActiveExamLock()) {
    lockExamForMultiTab();
    return false;
  }
  localStorage.setItem(examLockKey, JSON.stringify({ tabId: state.tabId, updatedAt: Date.now() }));
  state.examStarted = true;
  openExamChannel();
  if (examChannel) examChannel.postMessage({ type: "exam-open", tabId: state.tabId });
  clearInterval(examHeartbeat);
  examHeartbeat = setInterval(() => {
    if (!state.examStarted) return;
    localStorage.setItem(examLockKey, JSON.stringify({ tabId: state.tabId, updatedAt: Date.now() }));
  }, 1000);
  return true;
}

export function releaseExamLock() {
  const active = JSON.parse(localStorage.getItem(examLockKey) || "null");
  if (active && active.tabId === state.tabId) localStorage.removeItem(examLockKey);
  clearInterval(examHeartbeat);
  state.examStarted = false;
  if (examChannel) examChannel.close();
  examChannel = null;
  if (document.fullscreenElement && document.exitFullscreen) {
    document.exitFullscreen().catch(() => {});
  }
}

export function lockExamForMultiTab() {
  state.examLocked = true;
  clearInterval(window.examTimer);
  const overlay = document.createElement("div");
  overlay.id = "multitab-lock";
  overlay.innerHTML = `<div class="multitab-card"><div class="multitab-icon">×</div><h2>Ujian dibekukan</h2><p>Sesi CAT hanya dapat dibuka pada satu tab. Tutup tab atau jendela lain, lalu kembali ke halaman ini.</p><button class="btn btn-primary" id="closeOtherTab">Saya sudah menutup tab lain</button></div>`;
  document.body.appendChild(overlay);
  document.querySelector("#closeOtherTab").onclick = () => {
    const active = JSON.parse(localStorage.getItem(examLockKey) || "null");
    if (active && active.tabId !== state.tabId) {
      if (Date.now() - Number(active.updatedAt || 0) >= 5000) {
        localStorage.removeItem(examLockKey);
      } else {
        toast("Tab lain masih terdeteksi");
        return;
      }
    }
    localStorage.removeItem(examLockKey);
    if (!acquireExamLock()) return;
    state.examLocked = false;
    overlay.remove();
  };
}
