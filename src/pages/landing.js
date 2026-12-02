import { state } from "../state/store.js";
import { topNav } from "../ui/topNav.js";
import { escapeHtml, getAppRoot } from "../utils/dom.js";

function featureCard(icon, title, text) {
  return `<article class="card feature-card"><div class="feature-icon">${icon}</div><h3>${title}</h3><p>${text}</p></article>`;
}

function categoryCard(code, color, title, text) {
  return `<article class="card category-card"><div class="category-badge" style="background:${color}">${escapeHtml(code)}</div><div><h3>${escapeHtml(title)}</h3><p>${escapeHtml(text)}</p></div></article>`;
}

export function landingPage() {
  const previewPackage = state.packages[0];
  getAppRoot().innerHTML = `${topNav()}<main>
    <section class="hero"><div class="hero-inner">
      <div><div class="eyebrow">Persiapan CPNS Lebih Terarah</div><h1>Latihan CAT CPNS.<br>Raih Hasil Terbaik.</h1>
      <p>Uji kemampuan TWK, TIU, dan TKP dengan pengalaman pengerjaan seperti CAT resmi, pembahasan lengkap, dan ranking nasional.</p>
      <div class="hero-actions"><button class="btn btn-primary" data-route="dashboard">Mulai Latihan</button><button class="btn btn-outline" data-route="instruction">Coba Simulasi</button></div></div>
      <div class="hero-card"><div class="mock-head"><div class="mock-logo"><i></i> LatCPNS</div><div class="mock-badge">Latihan CAT</div></div>
        <div class="mock-question"><strong>${previewPackage ? escapeHtml(previewPackage.title) : "Materi latihan segera tersedia"}</strong><div class="mock-option">${previewPackage ? `${previewPackage.count} soal • ${escapeHtml(previewPackage.duration)}` : "Paket latihan akan ditampilkan di sini."}</div><div class="mock-option selected">${previewPackage ? escapeHtml(previewPackage.category) : "TWK • TIU • TKP"}</div></div><div class="mock-stats"><div class="mock-stat"></div><div class="mock-stat"></div><div class="mock-stat"></div></div>
      </div>
    </div></section>
    <section class="section"><div class="section-head"><div class="eyebrow">Fitur Utama</div><h2>Semua yang Anda butuhkan</h2><p>Belajar lebih efektif dengan fitur latihan yang terstruktur.</p></div>
      <div class="feature-grid">
        ${featureCard("◎", "Latihan Berdasarkan Kategori", "Fokuskan latihan pada kategori yang tersedia.")}
        ${featureCard("▦", "Simulasi CAT", "Kerjakan paket ujian dengan timer dan navigasi soal.")}
        ${featureCard("↗", "Hasil & Pembahasan", "Lihat nilai dan pembahasan setelah ujian selesai.")}
        ${featureCard("♛", "Leaderboard", "Bandingkan hasil terbaik dengan peserta lain.")}
        ${featureCard("↻", "Pemulihan Sesi", "Jawaban ujian aktif tersimpan di Supabase.")}
        ${featureCard("⌁", "Konten Terpusat", "Paket, soal, dan materi dimuat dari Supabase.")}
      </div>
    </section>
    <section class="section" style="padding-top:20px"><div class="section-head"><div class="eyebrow">Materi SKD</div><h2>Pilih kategori latihan</h2></div><div class="category-grid">
      ${state.categories.map(item => categoryCard(item.code, "#d8efff", item.name, item.description || "")).join("")}
    </div></section>
  </main>`;
}
