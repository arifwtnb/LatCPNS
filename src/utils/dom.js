export function getAppRoot() {
  return document.querySelector("#app");
}

export function escapeHtml(value) {
  return String(value).replace(/[&<>"']/g, character => ({
    "&": "&amp;",
    "<": "&lt;",
    ">": "&gt;",
    '"': "&quot;",
    "'": "&#39;"
  })[character]);
}

export function safeImageUrl(value) {
  if (!value) return "";
  try {
    const url = new URL(value, location.origin);
    return url.protocol === "https:" || url.origin === location.origin ? url.href : "";
  } catch (_) {
    return "";
  }
}

export function sanitizeHtml(html) {
  const allowedTags = new Set([
    "H1", "H2", "H3", "H4", "P", "UL", "OL", "LI",
    "STRONG", "EM", "B", "I", "BLOCKQUOTE", "IMG", "A", "BR", "HR", "PRE", "CODE"
  ]);
  const parsed = new DOMParser().parseFromString(String(html || ""), "text/html");
  const cleanNode = node => {
    if (node.nodeType === Node.TEXT_NODE) return document.createTextNode(node.textContent);
    if (node.nodeType !== Node.ELEMENT_NODE) return document.createDocumentFragment();
    const element = node;
    const children = [...element.childNodes].map(cleanNode);
    if (!allowedTags.has(element.tagName)) {
      const fragment = document.createDocumentFragment();
      children.forEach(child => fragment.append(child));
      return fragment;
    }
    const clean = document.createElement(element.tagName.toLowerCase());
    if (element.tagName === "IMG") {
      const src = safeImageUrl(element.getAttribute("src"));
      if (!src) return document.createDocumentFragment();
      clean.src = src;
      clean.alt = element.getAttribute("alt") || "";
      clean.loading = "lazy";
    } else if (element.tagName === "A") {
      const href = element.getAttribute("href") || "";
      if (/^(https:\/\/|mailto:)/i.test(href)) {
        clean.href = href;
        clean.rel = "noopener noreferrer";
        clean.target = "_blank";
      }
    }
    children.forEach(child => clean.append(child));
    return clean;
  };
  const output = document.createDocumentFragment();
  [...parsed.body.childNodes].map(cleanNode).forEach(node => output.append(node));
  const container = document.createElement("div");
  container.append(output);
  return container.innerHTML;
}

export function toast(message) {
  const toastEl = document.querySelector("#toast");
  if (!toastEl) return;
  toastEl.textContent = message;
  toastEl.classList.add("show");
  setTimeout(() => toastEl.classList.remove("show"), 2200);
}

export function showAuthFeedback(message) {
  const feedback = document.querySelector("#authFeedback");
  if (feedback) {
    feedback.textContent = message;
    feedback.style.display = "block";
  }
  toast(message);
}
