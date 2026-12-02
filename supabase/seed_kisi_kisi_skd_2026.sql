-- Materi Kisi-Kisi SKD Terbaru + Paket Latihan Contoh & Pembahasan (21 Soal)
-- Mencakup seluruh submateri TWK (5), TIU (10), dan TKP (6) serta bobot nilai & ambang batas.
-- Jalankan di Supabase SQL Editor setelah supabase/schema.sql

begin;

insert into public.study_materials
  (id, category_code, title, subtitle, read_time_minutes, content_html, is_published)
values
  (
    'kisi-2026-twk-materi-contoh',
    'TWK',
    'Kisi-Kisi, Materi, dan Contoh Soal TWK Terbaru',
    'Rincian 5 materi TWK (30 soal), ambang batas 65, serta contoh soal & pembahasan per subtopik.',
    10,
    $material$
      <h2>Rincian Materi dan Bobot Nilai TWK</h2>
      <p><strong>Tes Wawasan Kebangsaan (TWK)</strong> terdiri atas <strong>30 soal</strong> yang mengukur penguasaan pengetahuan dan kemampuan mengimplementasikan nilai-nilai kebangsaan Indonesia.</p>
      <ul>
        <li><strong>Bobot nilai:</strong> Benar bernilai <strong>5</strong>, salah atau kosong bernilai <strong>0</strong>.</li>
        <li><strong>Ambang batas (kebutuhan umum):</strong> <strong>65</strong> dari nilai maksimal <strong>150</strong>.</li>
      </ul>
      <h3>Cakupan Lima Submateri TWK</h3>
      <ol>
        <li><strong>Nasionalisme:</strong> Cinta tanah air, menghargai keberagaman, dan menjaga persatuan.</li>
        <li><strong>Integritas:</strong> Keselarasan pikiran, perkataan, dan tindakan, serta kejujuran dan tanggung jawab.</li>
        <li><strong>Bela Negara:</strong> Kesetiaan pada Pancasila, rela berkorban, dan kemampuan awal bela negara.</li>
        <li><strong>Empat Konsensus Kebangsaan</strong> <em>(sebelumnya disebut Pilar Negara)</em>: Pancasila, UUD 1945, NKRI, dan Bhinneka Tunggal Ika.</li>
        <li><strong>Bahasa Indonesia</strong> <em>(sebelumnya disebut Bahasa Negara)</em>: Pengetahuan kebahasaan dan penggunaan bahasa Indonesia yang baik dan benar.</li>
      </ol>
      <hr>
      <h2>Contoh Soal dan Pembahasan per Submateri</h2>
      <h3>1. Nasionalisme</h3>
      <p><strong>Soal:</strong> Di sebuah lingkungan kerja yang majemuk, beredar produk kerajinan lokal yang mutunya setara dengan produk impor namun kalah populer. Sikap ASN yang paling mencerminkan nasionalisme adalah ...</p>
      <p><strong>Kunci &amp; Pembahasan:</strong> Memilih, mempromosikan, dan mendorong penggunaan produk lokal bermutu sebagai bagian dari penguatan kemandirian ekonomi bangsa tanpa merendahkan pihak luar mencerminkan cinta tanah air yang sehat dan konstruktif.</p>
      <h3>2. Integritas</h3>
      <p><strong>Soal:</strong> Rekan kerja mengajak Anda membulatkan ke atas bukti pengeluaran rapat agar sisa dana dapat dipakai untuk konsumsi tambahan ruangan. Sikap berintegritas yang tepat adalah ...</p>
      <p><strong>Kunci &amp; Pembahasan:</strong> Menolak penggelembungan anggaran dan melaporkan pertanggungjawaban sesuai pengeluaran riil menjaga keselarasan antara perkataan, tindakan, kejujuran, dan akuntabilitas publik.</p>
      <h3>3. Bela Negara</h3>
      <p><strong>Soal:</strong> Seorang aparatur menjaga ketertiban protokol keamanan data kantor agar informasi strategis layanan publik tidak bocor ke pihak tidak berwenang. Perilaku tersebut mencerminkan ...</p>
      <p><strong>Kunci &amp; Pembahasan:</strong> Kesadaran menjaga kedaulatan informasi dan ketahanan instansi dari ancaman nonmiliter siber merupakan wujud pengabdian sesuai profesi dalam bela negara.</p>
      <h3>4. Empat Konsensus Kebangsaan</h3>
      <p><strong>Soal:</strong> Dalam UUD 1945, lembaga negara yang berwenang memutus perselisihan tentang hasil pemilihan umum pada tingkat pertama dan terakhir adalah ...</p>
      <p><strong>Kunci &amp; Pembahasan:</strong> Berdasarkan <strong>Pasal 24C ayat (1) UUD 1945</strong>, kewenangan tersebut dimiliki secara konstitusional oleh <strong>Mahkamah Konstitusi (MK)</strong>.</p>
      <h3>5. Bahasa Indonesia</h3>
      <p><strong>Soal:</strong> Manakah penulisan kata baku dan ejaan yang tepat sesuai EYD V: <em>(A) analisa resiko</em>, <em>(B) analisis risiko</em>, atau <em>(C) analisa risiko</em>?</p>
      <p><strong>Kunci &amp; Pembahasan:</strong> Jawaban yang tepat adalah <strong>(B) analisis risiko</strong>, karena menurut KBBI bentuk bakunya adalah <em>analisis</em> (bukan <em>analisa</em>) dan <em>risiko</em> (bukan <em>resiko</em>).</p>
    $material$,
    true
  ),
  (
    'kisi-2026-tiu-materi-contoh',
    'TIU',
    'Kisi-Kisi, Materi, dan Contoh Soal TIU Terbaru',
    'Rincian Verbal (termasuk Penalaran Induktif), Numerik, dan Figural (termasuk Penalaran Matriks), ambang batas 80, serta pembahasan.',
    12,
    $material$
      <h2>Rincian Materi dan Bobot Nilai TIU</h2>
      <p><strong>Tes Intelegensia Umum (TIU)</strong> terdiri atas <strong>35 soal</strong> untuk mengukur kemampuan bernalar secara verbal, numerik, dan figural.</p>
      <ul>
        <li><strong>Bobot nilai:</strong> Benar bernilai <strong>5</strong>, salah atau kosong bernilai <strong>0</strong>.</li>
        <li><strong>Ambang batas (kebutuhan umum):</strong> <strong>80</strong> dari nilai maksimal <strong>175</strong>.</li>
      </ul>
      <h3>Cakupan Tiga Kemampuan Utama TIU</h3>
      <ol>
        <li><strong>Kemampuan Verbal:</strong> Silogisme, <strong>Penalaran Induktif</strong> <em>(menggantikan analogi verbal)</em>, dan Penalaran Analitis.</li>
        <li><strong>Kemampuan Numerik:</strong> Berhitung sederhana, deret angka, perbandingan kuantitatif, dan soal cerita.</li>
        <li><strong>Kemampuan Figural:</strong> Serial, analogi gambar, dan <strong>Penalaran Matriks</strong> <em>(menggantikan ketidaksamaan)</em>.</li>
      </ol>
      <hr>
      <h2>Contoh Soal dan Pembahasan per Kemampuan</h2>
      <h3>1. Kemampuan Verbal (Silogisme &amp; Penalaran Induktif)</h3>
      <p><strong>Contoh Silogisme:</strong> Semua peserta yang lolos tahap akhir memiliki skor TWK minimal 65 dan skor TIU minimal 80. Skor TWK Raka adalah 85, sedangkan skor TIU Raka adalah 75. Simpulan yang sah adalah ...</p>
      <p><strong>Pembahasan:</strong> Syarat lolos menuntut <em>keduanya</em> terpenuhi (TWK ≥ 65 dan TIU ≥ 80). Karena TIU Raka kurang dari 80, dengan modus tollens disimpulkan <strong>Raka tidak lolos tahap akhir</strong>.</p>
      <p><strong>Contoh Penalaran Induktif:</strong> Tiga dinas yang menerapkan formulir elektronik disertai petugas pendamping mencatat penurunan berkas salah sebesar 48%, sedangkan dinas tanpa pendamping hanya turun 5%. Simpulan induktif yang paling kuat adalah <strong>kombinasi formulir elektronik dan pendampingan petugas berperan lebih efektif menekan kesalahan berkas</strong>.</p>
      <h3>2. Kemampuan Numerik (Deret, Perbandingan Kuantitatif, Soal Cerita)</h3>
      <p><strong>Contoh Deret:</strong> 6, 11, 21, 36, 56, ... → Selisih bertambah +5, +10, +15, +20, maka selisih berikutnya +25 sehingga suku selanjutnya adalah <strong>81</strong>.</p>
      <p><strong>Contoh Perbandingan Kuantitatif:</strong> Diketahui x = 3⁴ dan y = 4³. Jika P = x - y dan Q = 17, maka x = 81, y = 64, sehingga P = 81 - 64 = 17. Jadi <strong>P = Q</strong>.</p>
      <h3>3. Kemampuan Figural (Serial &amp; Penalaran Matriks)</h3>
      <p><strong>Contoh Penalaran Matriks 3×3:</strong> Baris 1: [● | ▲▲ | ■■■], Baris 2: [▲ | ■■ | ●●●], Baris 3: [■ | ●● | ?].</p>
      <p><strong>Pembahasan:</strong> Setiap baris dan kolom memuat ketiga bentuk {●, ▲, ■} masing-masing satu kali, serta kolom ke-1, ke-2, ke-3 berturut-turut berisi 1, 2, dan 3 simbol. Pada baris 3 dan kolom 3, bentuk yang belum muncul adalah ▲ dengan jumlah 3, sehingga hasilnya adalah <strong>▲▲▲</strong>.</p>
    $material$,
    true
  ),
  (
    'kisi-2026-tkp-materi-contoh',
    'TKP',
    'Kisi-Kisi, Materi, dan Contoh Soal TKP Terbaru',
    'Rincian 6 aspek TKP (45 soal) termasuk Adaptasi TIK dan Anti Radikalisme, ambang batas 166, serta pembahasan skor 1–5.',
    11,
    $material$
      <h2>Rincian Materi dan Bobot Nilai TKP</h2>
      <p><strong>Tes Karakteristik Pribadi (TKP)</strong> terdiri atas <strong>45 soal</strong> situasional untuk menilai perilaku kerja, etika pelayanan, adaptasi teknologi, dan komitmen kebangsaan.</p>
      <ul>
        <li><strong>Bobot nilai:</strong> Setiap pilihan jawaban bernilai <strong>1 sampai 5</strong>, sedangkan tidak menjawab (kosong) bernilai <strong>0</strong>.</li>
        <li><strong>Ambang batas (kebutuhan umum):</strong> <strong>166</strong> dari nilai maksimal <strong>225</strong>.</li>
      </ul>
      <h3>Cakupan Enam Aspek Penilaian TKP</h3>
      <ol>
        <li><strong>Pelayanan Publik:</strong> Keramahan, kecekatan, dan perbaikan layanan berkelanjutan.</li>
        <li><strong>Jejaring Kerja:</strong> Kolaborasi internal dan eksternal yang produktif.</li>
        <li><strong>Sosial Budaya:</strong> Interaksi sosial positif dan penghormatan terhadap keberagaman.</li>
        <li><strong>Adaptasi Teknologi Informasi dan Komunikasi</strong> <em>(sebelumnya disebut TIK)</em>: Penyesuaian diri dan pemanfaatan TIK secara bijak serta etis.</li>
        <li><strong>Profesionalisme:</strong> Keahlian, akuntabilitas, integritas, dan komitmen kerja.</li>
        <li><strong>Anti Radikalisme:</strong> Penolakan terhadap kekerasan, pemaksaan keyakinan, serta penerimaan perbedaan.</li>
      </ol>
      <hr>
      <h2>Contoh Kasus dan Analisis Skor TKP</h2>
      <h3>1. Adaptasi TIK</h3>
      <p><strong>Kasus:</strong> Instansi menerapkan sistem tanda tangan elektronik baru, tetapi beberapa rekan bingung saat mengoperasikannya menjelang tenggat pengiriman surat.</p>
      <p><strong>Pilihan Skor 5:</strong> Mempelajari panduan resmi secara cepat, membagikan langkah praktis penggunaannya kepada rekan, serta membantu memastikan proses berjalan sesuai prosedur keamanan akun (proaktif, kolaboratif, dan tetap etis menjaga kredensial masing-masing).</p>
      <h3>2. Anti Radikalisme</h3>
      <p><strong>Kasus:</strong> Di forum diskusi warga, seseorang memaksakan keyakinannya dan mengajak memusuhi kelompok yang berbeda pendapat dengan ancaman kekerasan.</p>
      <p><strong>Pilihan Skor 5:</strong> Menolak tegas segala bentuk pemaksaan maupun kekerasan, mengajak kembali pada dialog damai yang menghormati perbedaan, dan berkoordinasi dengan pihak berwenang bila terdapat ancaman nyata.</p>
      <blockquote><p><strong>Strategi menjawab TKP:</strong> Jangan pernah mengosongkan jawaban karena semua opsi memberi poin 1–5. Cari tindakan yang paling aktif, solutif, tuntas, ramah aturan, dan menjaga keharmonisan bersama.</p></blockquote>
    $material$,
    true
  )
on conflict (id) do update set
  category_code = excluded.category_code,
  title = excluded.title,
  subtitle = excluded.subtitle,
  read_time_minutes = excluded.read_time_minutes,
  content_html = excluded.content_html,
  is_published = excluded.is_published;

insert into public.exam_packages
  (id, slug, title, description, package_type, duration_seconds, is_published)
values (
  '10000000-0000-4000-8000-000000000006',
  'latihan-kisi-kisi-skd-2026',
  'Latihan Kisi-Kisi SKD Terbaru - Contoh & Pembahasan',
  '21 soal latihan representatif untuk seluruh submateri TWK (5), TIU (10), dan TKP (6) sesuai kisi-kisi terbaru lengkap dengan pembahasan.',
  'practice',
  1800,
  true
)
on conflict (id) do update set
  slug = excluded.slug,
  title = excluded.title,
  description = excluded.description,
  package_type = excluded.package_type,
  duration_seconds = excluded.duration_seconds,
  is_published = excluded.is_published;

insert into public.questions
  (id, category_code, prompt, explanation, difficulty, is_published)
values
  ('20000000-0000-4000-8003-000000000001', 'TWK', '[Nasionalisme] Di lingkungan kerja yang majemuk, muncul produk kerajinan lokal bermutu setara produk impor namun kurang dikenal. Sikap ASN yang paling mencerminkan nasionalisme adalah ...', 'Cinta tanah air diwujudkan secara positif dengan mendukung dan mempromosikan karya anak bangsa yang bermutu tanpa bersikap anti-asing secara sempit.', 'medium', true),
  ('20000000-0000-4000-8003-000000000002', 'TWK', '[Integritas] Rekan kerja mengajak Anda membulatkan ke atas nilai kuitansi konsumsi rapat agar sisa dana dapat digunakan membeli camilan tambahan untuk ruangan. Sikap berintegritas yang tepat adalah ...', 'Integritas menuntut kesesuaian antara bukti pengeluaran dengan fakta riil serta menolak manipulasi anggaran dalam bentuk apa pun.', 'medium', true),
  ('20000000-0000-4000-8003-000000000003', 'TWK', '[Bela Negara] Seorang aparatur disiplin menjaga kerahasiaan akses dan keamanan data layanan publik agar tidak bocor akibat tautan mencurigakan. Dalam perspektif bela negara masa kini, sikap tersebut mencerminkan ...', 'Menjaga keamanan informasi negara dari ancaman siber nonmiliter merupakan wujud kesadaran dan pengabdian sesuai profesi dalam bela negara.', 'medium', true),
  ('20000000-0000-4000-8003-000000000004', 'TWK', '[Empat Konsensus Kebangsaan] Berdasarkan Pasal 24C ayat (1) UUD Negara Republik Indonesia Tahun 1945, lembaga negara yang berwenang memutus perselisihan tentang hasil pemilihan umum pada tingkat pertama dan terakhir adalah ...', 'Pasal 24C ayat (1) UUD 1945 menetapkan bahwa Mahkamah Konstitusi berwenang mengadili pada tingkat pertama dan terakhir yang putusannya bersifat final untuk memutus perselisihan tentang hasil pemilihan umum.', 'medium', true),
  ('20000000-0000-4000-8003-000000000005', 'TWK', '[Bahasa Indonesia] Penulisan kata baku yang seluruhnya tepat sesuai Kamus Besar Bahasa Indonesia (KBBI) dan kaidah EYD V terdapat pada pasangan kata ...', 'Menurut KBBI, bentuk baku yang tepat adalah ''analisis'' (bukan analisa) dan ''risiko'' (bukan resiko), serta ''praktik'' (bukan praktek) dan ''jadwal'' (bukan jadual).', 'medium', true),
  ('20000000-0000-4000-8003-000000000006', 'TIU', '[Silogisme] Semua peserta yang lolos tahap akhir memiliki skor TWK minimal 65 dan skor TIU minimal 80. Diketahui skor TWK Raka adalah 85, sedangkan skor TIU Raka adalah 75. Simpulan yang paling sah adalah ...', 'Syarat lolos menuntut TWK ≥ 65 DAN TIU ≥ 80 sekaligus. Karena skor TIU Raka 75 (< 80), maka berdasarkan modus tollens, Raka tidak lolos tahap akhir.', 'medium', true),
  ('20000000-0000-4000-8003-000000000007', 'TIU', '[Penalaran Induktif] Tiga dinas yang menerapkan formulir elektronik disertai petugas pendamping mencatat penurunan pengembalian berkas tidak lengkap sebesar 48 persen. Sementara itu, Dinas Z yang memakai formulir elektronik tanpa pendampingan petugas hanya mencatat penurunan sebesar 5 persen. Simpulan induktif yang paling kuat didukung data tersebut adalah ...', 'Membandingkan kelompok dengan dan tanpa pendampingan menunjukkan bahwa kombinasi formulir elektronik dan pendampingan petugas berperan lebih besar menekan kesalahan berkas dibanding formulir elektronik saja.', 'hard', true),
  ('20000000-0000-4000-8003-000000000008', 'TIU', '[Penalaran Analitis] Empat sesi belajar SKD (TWK, TIU, TKP, dan Pemantapan) dijadwalkan pada urutan sesi ke-1 sampai ke-4 dengan ketentuan: (1) TKP dijadwalkan tepat setelah TIU. (2) Pemantapan dijadwalkan sebelum TWK. (3) Sesi pertama bukan TIU dan sesi keempat bukan TKP. Materi apakah yang dijadwalkan pada sesi ketiga?', 'Karena TKP tepat setelah TIU, pasangan (TIU, TKP) bisa di (1,2), (2,3), atau (3,4). Syarat (3) melarang TIU=1 dan TKP=4, sehingga wajib TIU=2 dan TKP=3. Sisa sesi {1, 4} diisi Pemantapan=1 dan TWK=4. Jadi materi pada sesi ketiga adalah TKP.', 'hard', true),
  ('20000000-0000-4000-8003-000000000009', 'TIU', '[Berhitung Sederhana] Berapakah hasil dari (45% dari 200) - (3/4 × 48) + √144?', 'Hitung tiap bagian: 45% × 200 = 90; (3/4) × 48 = 36; √144 = 12. Maka 90 - 36 + 12 = 66.', 'medium', true),
  ('20000000-0000-4000-8003-000000000010', 'TIU', '[Deret Angka] Tentukan angka berikutnya pada pola bilangan: 6, 11, 21, 36, 56, ...', 'Selisih antar suku berurutan adalah +5, +10, +15, +20. Selisih berikutnya adalah +25, sehingga suku selanjutnya adalah 56 + 25 = 81.', 'medium', true),
  ('20000000-0000-4000-8003-000000000011', 'TIU', '[Perbandingan Kuantitatif] Diketahui x = 3⁴ dan y = 4³. Jika P = x - y dan Q = 17, manakah hubungan yang benar antara P dan Q?', 'Hitung x = 3⁴ = 81 dan y = 4³ = 64. Maka P = 81 - 64 = 17. Karena Q = 17, maka P = Q.', 'medium', true),
  ('20000000-0000-4000-8003-000000000012', 'TIU', '[Soal Cerita] Perbandingan skor TWK dan skor TIU seorang peserta latihan adalah 4 : 5. Apabila selisih skor keduanya adalah 25 poin, berapakah jumlah skor TWK dan TIU peserta tersebut?', 'Selisih bagian = 5 - 4 = 1 bagian yang bernilai 25 poin. Jumlah bagian = 4 + 5 = 9 bagian, sehingga total skor TWK dan TIU adalah 9 × 25 = 225 poin.', 'medium', true),
  ('20000000-0000-4000-8003-000000000013', 'TIU', '[Figural - Serial] Perhatikan deret figur berurutan berikut: [▲ | ○] → [▶ | ●●] → [▼ | ○○○] → [◀ | ●●●●] → ... Figur pada urutan ke-5 adalah ...', 'Segitiga panah berputar 90 derajat searah jarum jam tiap langkah (▲ → ▶ → ▼ → ◀ → ▲), jumlah lingkaran bertambah satu tiap langkah (menjadi 5 pada urutan ke-5), dan warna lingkaran bergantian putih-hitam (○, ●, ○, ●, ○). Jadi urutan ke-5 adalah [▲ | ○○○○○].', 'medium', true),
  ('20000000-0000-4000-8003-000000000014', 'TIU', '[Figural - Analogi Gambar] Perhatikan analogi figur berikut: [■, ↑, ○] : [□, ↓, ●] :: [▲, ←, ◇] : ...', 'Elemen pertama dan ketiga mengalami inversi warna/isian (■ → □ dan ○ → ●; maka ▲ → △ dan ◇ → ◆), sedangkan panah di tengah berputar 180 derajat (↑ → ↓; maka ← → →). Hasilnya [△, →, ◆].', 'medium', true),
  ('20000000-0000-4000-8003-000000000015', 'TIU', '[Figural - Penalaran Matriks] Perhatikan matriks figur 3×3 berikut: Baris 1: [● | ▲▲ | ■■■], Baris 2: [▲ | ■■ | ●●●], Baris 3: [■ | ●● | ?]. Figur yang tepat untuk menggantikan (?) adalah ...', 'Setiap baris dan kolom memuat ketiga simbol {●, ▲, ■} masing-masing satu kali, sedangkan kolom ke-1, ke-2, dan ke-3 selalu berisi 1, 2, dan 3 simbol. Pada baris 3 dan kolom 3, simbol yang belum muncul adalah ▲ dengan jumlah 3. Jadi ? adalah ▲▲▲.', 'medium', true),
  ('20000000-0000-4000-8003-000000000016', 'TKP', '[Pelayanan Publik] Seorang warga datang dengan berkas yang belum lengkap dan tampak bingung membaca alur pengisian formulir daring di ruang layanan. Sikap terbaik Anda adalah ...', 'Pelayanan publik yang prima memadukan keramahan, kecekatan membantu pemahaman warga, serta perbaikan berkelanjutan tanpa melanggar ketertiban prosedur.', 'medium', true),
  ('20000000-0000-4000-8003-000000000017', 'TKP', '[Jejaring Kerja] Tim Anda dan unit lain memiliki jadwal kegiatan bersama yang saling bergantung, namun koordinasi mulai terhambat karena masing-masing sibuk dengan target internal. Langkah Anda adalah ...', 'Jejaring kerja membutuhkan komunikasi proaktif yang menyelaraskan target lintas unit dan menjaga komitmen jadwal bersama.', 'medium', true),
  ('20000000-0000-4000-8003-000000000018', 'TKP', '[Sosial Budaya] Anda bekerja bersama rekan-rekan dari latar belakang daerah dan kebiasaan komunikasi yang sangat beragam. Suatu hari terjadi salah paham kecil akibat perbedaan gaya penyampaian antarrekan. Sikap Anda adalah ...', 'Interaksi sosial positif menghargai keberagaman gaya budaya dan menjembatani kesalahpahaman dengan komunikasi yang empatik dan terbuka.', 'medium', true),
  ('20000000-0000-4000-8003-000000000019', 'TKP', '[Adaptasi TIK] Instansi menerapkan sistem tanda tangan elektronik baru, tetapi beberapa rekan kerja masih ragu menggunakannya menjelang tenggat pengiriman surat dinas. Langkah paling tepat adalah ...', 'Adaptasi TIK mencakup kemauan cepat menguasai teknologi baru, membantu rekan beradaptasi, serta menjaga etika dan keamanan akun digital masing-masing.', 'medium', true),
  ('20000000-0000-4000-8003-000000000020', 'TKP', '[Profesionalisme] Anda menerima dua penugasan penting dengan tenggat yang berdekatan, sementara hasil pemeriksaan awal menunjukkan data salah satu tugas masih perlu validasi tambahan. Tindakan paling profesional adalah ...', 'Profesionalisme menggabungkan ketelitian mutu, kejujuran menyampaikan kondisi kapasitas, dan pengelolaan prioritas secara terukur.', 'medium', true),
  ('20000000-0000-4000-8003-000000000021', 'TKP', '[Anti Radikalisme] Dalam forum diskusi lingkungan masyarakat, seorang peserta mulai memaksakan keyakinannya kepada pihak lain disertai ancaman kekerasan apabila kehendaknya tidak diikuti. Sikap Anda yang paling tepat adalah ...', 'Anti radikalisme menegaskan penolakan terhadap kekerasan dan pemaksaan kehendak, perlindungan terhadap keberagaman yang sah, serta koordinasi dengan pihak berwenang bila ada ancaman.', 'medium', true)
on conflict (id) do update set
  category_code = excluded.category_code,
  prompt = excluded.prompt,
  explanation = excluded.explanation,
  difficulty = excluded.difficulty,
  is_published = excluded.is_published;

insert into public.question_options
  (id, question_id, option_label, body, score)
values
  ('30000000-0000-4000-8003-000000000101', '20000000-0000-4000-8003-000000000001', 'A', 'Melarang seluruh pegawai memakai barang produksi luar negeri meskipun dibutuhkan secara teknis.', 0),
  ('30000000-0000-4000-8003-000000000102', '20000000-0000-4000-8003-000000000001', 'B', 'Membagi lingkungan kerja berdasarkan daerah asal penghasil kerajinan.', 0),
  ('30000000-0000-4000-8003-000000000103', '20000000-0000-4000-8003-000000000001', 'C', 'Tetap memilih produk impor karena kemasan luar negeri selalu lebih meyakinkan.', 0),
  ('30000000-0000-4000-8003-000000000104', '20000000-0000-4000-8003-000000000001', 'D', 'Tidak peduli pada perkembangan usaha lokal karena bukan tugas administratif kantor.', 0),
  ('30000000-0000-4000-8003-000000000105', '20000000-0000-4000-8003-000000000001', 'E', 'Menggunakan dan mempromosikan produk lokal bermutu tersebut dalam kegiatan kedinasan yang relevan tanpa merendahkan pihak lain.', 5),
  ('30000000-0000-4000-8003-000000000201', '20000000-0000-4000-8003-000000000002', 'A', 'Membiarkan praktik tersebut karena nilainya dianggap kecil dibandingkan total anggaran.', 0),
  ('30000000-0000-4000-8003-000000000202', '20000000-0000-4000-8003-000000000002', 'B', 'Mengurangi kualitas konsumsi rapat tanpa mengubah pagu agar tetap mendapat sisa uang.', 0),
  ('30000000-0000-4000-8003-000000000203', '20000000-0000-4000-8003-000000000002', 'C', 'Menolak penggelembungan nominal dan melaporkan bukti pertanggungjawaban sesuai biaya pengeluaran sebenarnya.', 5),
  ('30000000-0000-4000-8003-000000000204', '20000000-0000-4000-8003-000000000002', 'D', 'Menyetujui usulan rekan selama selisih dananya dibagi rata untuk seluruh pegawai ruangan.', 0),
  ('30000000-0000-4000-8003-000000000205', '20000000-0000-4000-8003-000000000002', 'E', 'Meminta rekan tersebut yang menandatangani kuitansi agar nama Anda tidak tercantum.', 0),
  ('30000000-0000-4000-8003-000000000301', '20000000-0000-4000-8003-000000000003', 'A', 'Kewajiban teknis khusus petugas keamanan gerbang kantor di luar jam kerja.', 0),
  ('30000000-0000-4000-8003-000000000302', '20000000-0000-4000-8003-000000000003', 'B', 'Kesiapsiagaan bela negara menghadapi ancaman nonmiliter melalui pengabdian profesional sesuai bidang tugas.', 5),
  ('30000000-0000-4000-8003-000000000303', '20000000-0000-4000-8003-000000000003', 'C', 'Tanggung jawab mutlak penyedia jaringan internet komersial tanpa peran aparatur.', 0),
  ('30000000-0000-4000-8003-000000000304', '20000000-0000-4000-8003-000000000003', 'D', 'Upaya menghambat keterbukaan informasi publik kepada masyarakat umum.', 0),
  ('30000000-0000-4000-8003-000000000305', '20000000-0000-4000-8003-000000000003', 'E', 'Prosedur sementara yang hanya berlaku pada masa darurat perang terbuka.', 0),
  ('30000000-0000-4000-8003-000000000401', '20000000-0000-4000-8003-000000000004', 'A', 'Komisi Yudisial', 0),
  ('30000000-0000-4000-8003-000000000402', '20000000-0000-4000-8003-000000000004', 'B', 'Dewan Perwakilan Rakyat', 0),
  ('30000000-0000-4000-8003-000000000403', '20000000-0000-4000-8003-000000000004', 'C', 'Mahkamah Konstitusi', 5),
  ('30000000-0000-4000-8003-000000000404', '20000000-0000-4000-8003-000000000004', 'D', 'Majelis Permusyawaratan Rakyat', 0),
  ('30000000-0000-4000-8003-000000000405', '20000000-0000-4000-8003-000000000004', 'E', 'Mahkamah Agung', 0),
  ('30000000-0000-4000-8003-000000000501', '20000000-0000-4000-8003-000000000005', 'A', 'analisa risiko', 0),
  ('30000000-0000-4000-8003-000000000502', '20000000-0000-4000-8003-000000000005', 'B', 'analisa jadual', 0),
  ('30000000-0000-4000-8003-000000000503', '20000000-0000-4000-8003-000000000005', 'C', 'analisa resiko', 0),
  ('30000000-0000-4000-8003-000000000504', '20000000-0000-4000-8003-000000000005', 'D', 'analisis risiko', 5),
  ('30000000-0000-4000-8003-000000000505', '20000000-0000-4000-8003-000000000005', 'E', 'analisis resiko', 0),
  ('30000000-0000-4000-8003-000000000601', '20000000-0000-4000-8003-000000000006', 'A', 'Skor TIU minimal untuk lolos tahap akhir dapat diturunkan menjadi 75.', 0),
  ('30000000-0000-4000-8003-000000000602', '20000000-0000-4000-8003-000000000006', 'B', 'Semua peserta dengan skor TWK 85 pasti tidak lolos tahap akhir.', 0),
  ('30000000-0000-4000-8003-000000000603', '20000000-0000-4000-8003-000000000006', 'C', 'Raka berpeluang lolos apabila mengikuti tes ulang pada sesi berikutnya.', 0),
  ('30000000-0000-4000-8003-000000000604', '20000000-0000-4000-8003-000000000006', 'D', 'Raka lolos tahap akhir karena skor TWK melebihi batas minimal.', 0),
  ('30000000-0000-4000-8003-000000000605', '20000000-0000-4000-8003-000000000006', 'E', 'Raka tidak lolos tahap akhir.', 5),
  ('30000000-0000-4000-8003-000000000701', '20000000-0000-4000-8003-000000000007', 'A', 'Formulir elektronik sama sekali tidak bermanfaat dalam meningkatkan akurasi pengisian berkas.', 0),
  ('30000000-0000-4000-8003-000000000702', '20000000-0000-4000-8003-000000000007', 'B', 'Jumlah pemohon di Dinas Z pasti seratus kali lebih sedikit daripada tiga dinas lainnya.', 0),
  ('30000000-0000-4000-8003-000000000703', '20000000-0000-4000-8003-000000000007', 'C', 'Kombinasi formulir elektronik dan pendampingan petugas berperan lebih efektif menekan kesalahan kelengkapan berkas dibandingkan formulir elektronik saja.', 5),
  ('30000000-0000-4000-8003-000000000704', '20000000-0000-4000-8003-000000000007', 'D', 'Pengembalian berkas akan menjadi nol persen apabila formulir elektronik dihapus.', 0),
  ('30000000-0000-4000-8003-000000000705', '20000000-0000-4000-8003-000000000007', 'E', 'Seluruh dinas di Indonesia wajib menutup layanan formulir elektronik pada akhir tahun.', 0),
  ('30000000-0000-4000-8003-000000000801', '20000000-0000-4000-8003-000000000008', 'A', 'TWK', 0),
  ('30000000-0000-4000-8003-000000000802', '20000000-0000-4000-8003-000000000008', 'B', 'TIU', 0),
  ('30000000-0000-4000-8003-000000000803', '20000000-0000-4000-8003-000000000008', 'C', 'TKP', 5),
  ('30000000-0000-4000-8003-000000000804', '20000000-0000-4000-8003-000000000008', 'D', 'Pemantapan', 0),
  ('30000000-0000-4000-8003-000000000805', '20000000-0000-4000-8003-000000000008', 'E', 'Tidak dapat ditentukan', 0),
  ('30000000-0000-4000-8003-000000000901', '20000000-0000-4000-8003-000000000009', 'A', '54', 0),
  ('30000000-0000-4000-8003-000000000902', '20000000-0000-4000-8003-000000000009', 'B', '60', 0),
  ('30000000-0000-4000-8003-000000000903', '20000000-0000-4000-8003-000000000009', 'C', '66', 5),
  ('30000000-0000-4000-8003-000000000904', '20000000-0000-4000-8003-000000000009', 'D', '72', 0),
  ('30000000-0000-4000-8003-000000000905', '20000000-0000-4000-8003-000000000009', 'E', '78', 0),
  ('30000000-0000-4000-8003-000000001001', '20000000-0000-4000-8003-000000000010', 'A', '71', 0),
  ('30000000-0000-4000-8003-000000001002', '20000000-0000-4000-8003-000000000010', 'B', '76', 0),
  ('30000000-0000-4000-8003-000000001003', '20000000-0000-4000-8003-000000000010', 'C', '81', 5),
  ('30000000-0000-4000-8003-000000001004', '20000000-0000-4000-8003-000000000010', 'D', '86', 0),
  ('30000000-0000-4000-8003-000000001005', '20000000-0000-4000-8003-000000000010', 'E', '91', 0),
  ('30000000-0000-4000-8003-000000001101', '20000000-0000-4000-8003-000000000011', 'A', 'P > Q', 0),
  ('30000000-0000-4000-8003-000000001102', '20000000-0000-4000-8003-000000000011', 'B', 'P < Q', 0),
  ('30000000-0000-4000-8003-000000001103', '20000000-0000-4000-8003-000000000011', 'C', 'P = Q', 5),
  ('30000000-0000-4000-8003-000000001104', '20000000-0000-4000-8003-000000000011', 'D', 'P = 2Q', 0),
  ('30000000-0000-4000-8003-000000001105', '20000000-0000-4000-8003-000000000011', 'E', 'Informasi yang diberikan tidak cukup untuk menentukan hubungan P dan Q', 0),
  ('30000000-0000-4000-8003-000000001201', '20000000-0000-4000-8003-000000000012', 'A', '175', 0),
  ('30000000-0000-4000-8003-000000001202', '20000000-0000-4000-8003-000000000012', 'B', '200', 0),
  ('30000000-0000-4000-8003-000000001203', '20000000-0000-4000-8003-000000000012', 'C', '225', 5),
  ('30000000-0000-4000-8003-000000001204', '20000000-0000-4000-8003-000000000012', 'D', '250', 0),
  ('30000000-0000-4000-8003-000000001205', '20000000-0000-4000-8003-000000000012', 'E', '275', 0),
  ('30000000-0000-4000-8003-000000001301', '20000000-0000-4000-8003-000000000013', 'A', '[▲ | ●●●●●]', 0),
  ('30000000-0000-4000-8003-000000001302', '20000000-0000-4000-8003-000000000013', 'B', '[▶ | ○○○○○]', 0),
  ('30000000-0000-4000-8003-000000001303', '20000000-0000-4000-8003-000000000013', 'C', '[▼ | ○○○○○]', 0),
  ('30000000-0000-4000-8003-000000001304', '20000000-0000-4000-8003-000000000013', 'D', '[▲ | ○○○○○]', 5),
  ('30000000-0000-4000-8003-000000001305', '20000000-0000-4000-8003-000000000013', 'E', '[▲ | ○○○○]', 0),
  ('30000000-0000-4000-8003-000000001401', '20000000-0000-4000-8003-000000000014', 'A', '[△, →, ◆]', 5),
  ('30000000-0000-4000-8003-000000001402', '20000000-0000-4000-8003-000000000014', 'B', '[△, ←, ◆]', 0),
  ('30000000-0000-4000-8003-000000001403', '20000000-0000-4000-8003-000000000014', 'C', '[△, →, ◇]', 0),
  ('30000000-0000-4000-8003-000000001404', '20000000-0000-4000-8003-000000000014', 'D', '[▽, →, ◆]', 0),
  ('30000000-0000-4000-8003-000000001405', '20000000-0000-4000-8003-000000000014', 'E', '[▲, →, ◆]', 0),
  ('30000000-0000-4000-8003-000000001501', '20000000-0000-4000-8003-000000000015', 'A', '▲▲', 0),
  ('30000000-0000-4000-8003-000000001502', '20000000-0000-4000-8003-000000000015', 'B', '▲▲▲', 5),
  ('30000000-0000-4000-8003-000000001503', '20000000-0000-4000-8003-000000000015', 'C', '▲', 0),
  ('30000000-0000-4000-8003-000000001504', '20000000-0000-4000-8003-000000000015', 'D', '●●●', 0),
  ('30000000-0000-4000-8003-000000001505', '20000000-0000-4000-8003-000000000015', 'E', '■■■', 0),
  ('30000000-0000-4000-8003-000000001601', '20000000-0000-4000-8003-000000000016', 'A', 'Meminta warga melengkapi berkas terlebih dahulu sesuai daftar syarat yang tertempel di dinding.', 3),
  ('30000000-0000-4000-8003-000000001602', '20000000-0000-4000-8003-000000000016', 'B', 'Menunjukkan kekurangan dokumen secara jelas dan mengarahkan warga ke meja informasi untuk membaca panduan ulang.', 4),
  ('30000000-0000-4000-8003-000000001603', '20000000-0000-4000-8003-000000000016', 'C', 'Mengembalikan berkas langsung karena loket hanya memproses permohonan yang sudah 100 persen lengkap.', 1),
  ('30000000-0000-4000-8003-000000001604', '20000000-0000-4000-8003-000000000016', 'D', 'Menyarankan warga meminta bantuan anggota keluarganya di rumah untuk mengisi formulir daring.', 2),
  ('30000000-0000-4000-8003-000000001605', '20000000-0000-4000-8003-000000000016', 'E', 'Menyambut dengan ramah, menjelaskan bagian yang kurang secara spesifik beserta langkah melengkapinya di aplikasi, serta mencatat kendala yang sering muncul sebagai bahan perbaikan panduan layanan.', 5),
  ('30000000-0000-4000-8003-000000001701', '20000000-0000-4000-8003-000000000017', 'A', 'Memisahkan jadwal kegiatan tanpa melibatkan unit mitra agar tim sendiri lebih cepat selesai.', 1),
  ('30000000-0000-4000-8003-000000001702', '20000000-0000-4000-8003-000000000017', 'B', 'Melaporkan kepada atasan bahwa unit lain sulit diajak bekerja sama sebelum mencoba berkoordinasi.', 2),
  ('30000000-0000-4000-8003-000000001703', '20000000-0000-4000-8003-000000000017', 'C', 'Mengirimkan daftar target tim Anda kepada unit lain agar mereka dapat menyesuaikan jadwalnya.', 4),
  ('30000000-0000-4000-8003-000000001704', '20000000-0000-4000-8003-000000000017', 'D', 'Menginisiasi pertemuan sinkronisasi singkat dengan koordinator unit mitra untuk menyamakan prioritas, membagi peran secara jelas, dan menyepakati pembaruan progres berkala.', 5),
  ('30000000-0000-4000-8003-000000001705', '20000000-0000-4000-8003-000000000017', 'E', 'Menjalankan bagian tugas tim sendiri terlebih dahulu sambil menunggu unit lain menghubungi.', 3),
  ('30000000-0000-4000-8003-000000001801', '20000000-0000-4000-8003-000000000018', 'A', 'Membuka komunikasi yang hangat dan saling menghargai, meluruskan maksud kedua pihak tanpa menghakimi latar belakang budaya, dan mendorong kerja sama yang harmonis.', 5),
  ('30000000-0000-4000-8003-000000001802', '20000000-0000-4000-8003-000000000018', 'B', 'Menjaga jarak dari kedua pihak agar tidak ikut terbawa suasana canggung di kantor.', 2),
  ('30000000-0000-4000-8003-000000001803', '20000000-0000-4000-8003-000000000018', 'C', 'Menasihati rekan yang bersuara keras agar menyesuaikan diri dengan kebiasaan mayoritas ruangan.', 3),
  ('30000000-0000-4000-8003-000000001804', '20000000-0000-4000-8003-000000000018', 'D', 'Tetap bersikap netral dan ramah kepada kedua rekan sambil mengajak mereka fokus kembali ke pekerjaan.', 4),
  ('30000000-0000-4000-8003-000000001805', '20000000-0000-4000-8003-000000000018', 'E', 'Memihak rekan yang memiliki latar belakang daerah sama dengan Anda.', 1),
  ('30000000-0000-4000-8003-000000001901', '20000000-0000-4000-8003-000000000019', 'A', 'Meminjamkan akun dan kode OTP pribadi Anda kepada rekan agar surat dinas segera terkirim.', 1),
  ('30000000-0000-4000-8003-000000001902', '20000000-0000-4000-8003-000000000019', 'B', 'Meminta izin atasan untuk tetap memakai tanda tangan basah manual sampai seluruh rekan terbiasa.', 2),
  ('30000000-0000-4000-8003-000000001903', '20000000-0000-4000-8003-000000000019', 'C', 'Mempelajari panduan resmi sistem baru secara cepat, menyusun catatan langkah praktis untuk dibagikan ke rekan, dan mendampingi mereka menggunakannya secara aman dengan akun masing-masing.', 5),
  ('30000000-0000-4000-8003-000000001904', '20000000-0000-4000-8003-000000000019', 'D', 'Meneruskan tautan video tutorial resmi dari tim IT ke grup percakapan kantor.', 3),
  ('30000000-0000-4000-8003-000000001905', '20000000-0000-4000-8003-000000000019', 'E', 'Menggunakan sistem baru untuk tugas pribadi terlebih dahulu dan menjawab jika ada rekan yang bertanya.', 4),
  ('30000000-0000-4000-8003-000000002001', '20000000-0000-4000-8003-000000000020', 'A', 'Memetakan urgensi dan kebutuhan validasi kedua tugas, mengomunikasikan rencana prioritas secara transparan kepada atasan, dan menuntaskan keduanya dengan standar mutu yang terjaga.', 5),
  ('30000000-0000-4000-8003-000000002002', '20000000-0000-4000-8003-000000000020', 'B', 'Berusaha menyelesaikan kedua tugas secepatnya tanpa melakukan validasi data tambahan.', 3),
  ('30000000-0000-4000-8003-000000002003', '20000000-0000-4000-8003-000000000020', 'C', 'Mengerjakan tugas yang datanya sudah lengkap terlebih dahulu lalu meminta waktu tambahan untuk validasi tugas kedua.', 4),
  ('30000000-0000-4000-8003-000000002004', '20000000-0000-4000-8003-000000000020', 'D', 'Menunda kedua pekerjaan karena merasa pembagian tugas dari atasan tidak seimbang.', 1),
  ('30000000-0000-4000-8003-000000002005', '20000000-0000-4000-8003-000000000020', 'E', 'Menyerahkan tugas yang datanya belum lengkap kepada rekan baru agar Anda fokus pada satu tugas.', 2),
  ('30000000-0000-4000-8003-000000002101', '20000000-0000-4000-8003-000000000021', 'A', 'Mengimbau forum menghentikan perdebatan panas dan mendinginkan suasana di lokasi diskusi.', 4),
  ('30000000-0000-4000-8003-000000002102', '20000000-0000-4000-8003-000000000021', 'B', 'Membiarkan pemaksaan kehendak itu berlangsung selama tidak terjadi bentrokan fisik di tempat.', 2),
  ('30000000-0000-4000-8003-000000002103', '20000000-0000-4000-8003-000000000021', 'C', 'Memilih keluar dari ruang diskusi agar tidak terlibat konflik dengan peserta tersebut.', 3),
  ('30000000-0000-4000-8003-000000002104', '20000000-0000-4000-8003-000000000021', 'D', 'Mendukung tekanan peserta tersebut agar forum cepat menghasilkan satu keputusan seragam.', 1),
  ('30000000-0000-4000-8003-000000002105', '20000000-0000-4000-8003-000000000021', 'E', 'Menolak tegas ancaman kekerasan dan pemaksaan keyakinan, mengajak peserta kembali berdialog damai yang menghormati perbedaan, serta berkoordinasi dengan pengurus/aparat berwenang demi keamanan bersama.', 5)
on conflict (question_id, option_label) do update set
  body = excluded.body,
  score = excluded.score;

insert into public.question_answer_keys
  (question_id, correct_option_id)
values
  ('20000000-0000-4000-8003-000000000001', '30000000-0000-4000-8003-000000000105'),
  ('20000000-0000-4000-8003-000000000002', '30000000-0000-4000-8003-000000000203'),
  ('20000000-0000-4000-8003-000000000003', '30000000-0000-4000-8003-000000000302'),
  ('20000000-0000-4000-8003-000000000004', '30000000-0000-4000-8003-000000000403'),
  ('20000000-0000-4000-8003-000000000005', '30000000-0000-4000-8003-000000000504'),
  ('20000000-0000-4000-8003-000000000006', '30000000-0000-4000-8003-000000000605'),
  ('20000000-0000-4000-8003-000000000007', '30000000-0000-4000-8003-000000000703'),
  ('20000000-0000-4000-8003-000000000008', '30000000-0000-4000-8003-000000000803'),
  ('20000000-0000-4000-8003-000000000009', '30000000-0000-4000-8003-000000000903'),
  ('20000000-0000-4000-8003-000000000010', '30000000-0000-4000-8003-000000001003'),
  ('20000000-0000-4000-8003-000000000011', '30000000-0000-4000-8003-000000001103'),
  ('20000000-0000-4000-8003-000000000012', '30000000-0000-4000-8003-000000001203'),
  ('20000000-0000-4000-8003-000000000013', '30000000-0000-4000-8003-000000001304'),
  ('20000000-0000-4000-8003-000000000014', '30000000-0000-4000-8003-000000001401'),
  ('20000000-0000-4000-8003-000000000015', '30000000-0000-4000-8003-000000001502'),
  ('20000000-0000-4000-8003-000000000016', '30000000-0000-4000-8003-000000001605'),
  ('20000000-0000-4000-8003-000000000017', '30000000-0000-4000-8003-000000001704'),
  ('20000000-0000-4000-8003-000000000018', '30000000-0000-4000-8003-000000001801'),
  ('20000000-0000-4000-8003-000000000019', '30000000-0000-4000-8003-000000001903'),
  ('20000000-0000-4000-8003-000000000020', '30000000-0000-4000-8003-000000002001'),
  ('20000000-0000-4000-8003-000000000021', '30000000-0000-4000-8003-000000002105')
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id;

insert into public.package_categories (package_id, category_code, question_count)
values
  ('10000000-0000-4000-8000-000000000006', 'TWK', 5),
  ('10000000-0000-4000-8000-000000000006', 'TIU', 10),
  ('10000000-0000-4000-8000-000000000006', 'TKP', 6)
on conflict (package_id, category_code) do update set
  question_count = excluded.question_count;

insert into public.package_questions (package_id, question_id, position)
select
  '10000000-0000-4000-8000-000000000006'::uuid,
  ('20000000-0000-4000-8003-' || lpad(question_no::text, 12, '0'))::uuid,
  question_no
from generate_series(1, 21) as series(question_no)
on conflict (package_id, question_id) do update set
  position = excluded.position;

commit;
