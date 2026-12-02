import { state } from "../state/store.js";
import { shell } from "../ui/shell.js";
import { userData, showDataError } from "../services/userApi.js";
import { navigate, render } from "../router/navigator.js";
import { escapeHtml, safeImageUrl, sanitizeHtml, toast } from "../utils/dom.js";

function libraryCard(book) {
  const image = safeImageUrl(book.cover_image_url);
  return `<article class="library-book card">
    <div class="book-cover">
      ${image ? `<img class="book-cover-image" src="${escapeHtml(image)}" alt="" loading="lazy">` : ""}
      <div class="book-cover-shade"></div>
      <span class="book-category">${escapeHtml(book.category_code)}</span>
      <div class="book-cover-art">▤</div>
      <strong>${escapeHtml(book.title)}</strong>
      <small>LATCPNS • MATERI SKD</small>
    </div>
    <div class="book-info"><div class="book-meta"><span>${escapeHtml(book.category_code)}</span><span>${Number(book.read_time_minutes)} menit baca</span></div>
      <h3>${escapeHtml(book.title)}</h3><p>${escapeHtml(book.subtitle)}</p>
      <button class="btn btn-outline" data-book="${escapeHtml(book.id)}">Baca materi <span aria-hidden="true">→</span></button>
    </div>
  </article>`;
}

function filteredBooks() {
  const query = state.libraryQuery.trim().toLocaleLowerCase("id");
  return state.studyBooks.filter(book => {
    const matchesCategory = state.libraryFilter === "Semua" || book.category_code === state.libraryFilter;
    const haystack = `${book.title} ${book.subtitle} ${book.category_code}`.toLocaleLowerCase("id");
    return matchesCategory && haystack.includes(query);
  });
}

function bindBookButtons(container = document) {
  container.querySelectorAll("[data-book]").forEach(el => {
    el.onclick = () => {
      state.selectedBook = el.dataset.book;
      render();
      window.scrollTo(0, 0);
    };
  });
}

function bookReader() {
  const book = state.studyBooks.find(item => item.id === state.selectedBook);
  if (!book) {
    state.selectedBook = null;
    libraryPage();
    return;
  }
  const progress = state.studyProgress[book.id];
  const image = safeImageUrl(book.cover_image_url);
  shell(`<div class="reader-toolbar"><button class="btn btn-muted" id="backToLibrary">← Perpustakaan</button><span>${escapeHtml(book.category_code)} <i>/</i> ${escapeHtml(book.title)}</span><span>${progress?.completed_at ? "Selesai dibaca" : `${Number(book.read_time_minutes)} menit baca`}</span></div>
    <article class="reader-book card">
      <header class="reader-cover">${image ? `<img class="reader-cover-image" src="${escapeHtml(image)}" alt="" loading="lazy">` : ""}<div class="reader-cover-shade"></div><span class="book-category">${escapeHtml(book.category_code)}</span><div class="reader-cover-mark">▤</div><p>LATCPNS • MATERI SKD</p><h1>${escapeHtml(book.title)}</h1><span>${escapeHtml(book.subtitle)}</span></header>
      <div class="reader-content">${sanitizeHtml(book.content_html)}<footer class="reader-pagination"><span>${progress?.completed_at ? "Materi selesai dibaca" : "Simpan progres membaca"}</span><div><button class="btn btn-primary" id="completeMaterial">${progress?.completed_at ? "Sudah selesai" : "Tandai selesai"}</button></div></footer></div>
    </article>`, "library");

  document.querySelector("#backToLibrary").onclick = () => {
    state.selectedBook = null;
    navigate("library");
  };
  document.querySelector("#completeMaterial").onclick = async () => {
    try {
      const saved = await userData("progress.complete", { materialId: book.id });
      state.studyProgress[book.id] = saved;
      toast("Progres belajar disimpan");
      bookReader();
    } catch (error) {
      showDataError(error);
    }
  };
}

export function libraryPage() {
  if (state.selectedBook) {
    bookReader();
    return;
  }
  const books = filteredBooks();
  shell(`<div class="library-hero">
      <div><span class="eyebrow">Pusat Belajar SKD</span><h1>Perpustakaan Materi</h1>
      <p>Kumpulan e-book ringkas untuk memahami TWK, TIU, dan TKP. Pilih materi, baca dengan nyaman, dan lanjutkan persiapanmu.</p></div>
      <div class="library-hero-icon" aria-hidden="true"><div class="hero-book">▤</div><span>Belajar kapan saja</span></div>
    </div>
    <div class="library-toolbar"><label class="library-search"><span aria-hidden="true">⌕</span><input id="librarySearch" type="search" placeholder="Cari judul atau topik materi..." value="${escapeHtml(state.libraryQuery)}"></label>
      <div class="library-filters">${["Semua", ...state.categories.map(item => item.code)].map(categoryName => `<button class="filter-chip ${state.libraryFilter === categoryName ? "active" : ""}" data-library-filter="${categoryName}">${escapeHtml(categoryName)}</button>`).join("")}</div>
    </div>
    <div class="library-summary"><strong id="libraryCount">${books.length} materi</strong><span>Materi belajar pilihan untuk persiapan SKD</span></div>
    <div class="library-grid" id="libraryGrid">${books.length ? books.map(libraryCard).join("") : `<div class="library-empty card"><div>⌕</div><h3>Materi tidak ditemukan</h3><p>Coba kata kunci atau kategori yang berbeda.</p></div>`}</div>`, "library");

  bindBookButtons();
  document.querySelectorAll("[data-library-filter]").forEach(el => {
    el.onclick = () => {
      state.libraryFilter = el.dataset.libraryFilter;
      render();
    };
  });
  const search = document.querySelector("#librarySearch");
  if (search) {
    search.oninput = () => {
      state.libraryQuery = search.value;
      const filtered = filteredBooks();
      const grid = document.querySelector("#libraryGrid");
      grid.innerHTML = filtered.length
        ? filtered.map(libraryCard).join("")
        : `<div class="library-empty card"><div>⌕</div><h3>Materi tidak ditemukan</h3><p>Coba kata kunci atau kategori yang berbeda.</p></div>`;
      document.querySelector("#libraryCount").textContent = `${filtered.length} materi`;
      bindBookButtons(grid);
    };
  }
}
