-- Inject Materi Perpustakaan TWK (5 Modul Terstruktur)
-- Jalankan di Supabase SQL Editor setelah supabase/schema.sql

begin;

insert into public.study_materials
  (id, category_code, title, subtitle, read_time_minutes, content_html, is_published)
values
  (
    'twk-nasionalisme-bela-negara-antiradikalisme',
    'TWK',
    'Nasionalisme, Patriotisme, Bela Negara, dan Anti-Radikalisme',
    'Pengantar TWK, kisi-kisi materi, serta perbedaan nasionalisme, patriotisme, bela negara, radikalisme, dan terorisme.',
    8,
    $material$
      <h2>Pengantar Tes Wawasan Kebangsaan (TWK)</h2>
      <p>TWK merupakan salah satu subtes dalam seleksi CPNS maupun Sekolah Kedinasan yang menguji pengetahuan dan penghayatan nilai kebangsaan sebagai warga negara Indonesia. Berdasarkan ketentuan ambang batas umum, nilai minimal TWK adalah <strong>65</strong> (dari skor maksimal 150). Untuk bersaing secara kompetitif pada pemeringkatan nasional, usahakan menargetkan skor di atas <strong>100</strong>.</p>
      <h3>Cakupan Kisi-Kisi Utama TWK</h3>
      <ul>
        <li>Nasionalisme, patriotisme, bela negara, radikalisme, dan terorisme</li>
        <li>Pancasila dan implementasinya</li>
        <li>Negara Kesatuan Republik Indonesia (NKRI)</li>
        <li>Bhinneka Tunggal Ika (termasuk wawasan budaya, tarian, lagu daerah, dan adat istiadat)</li>
        <li>Konstitusi dan UUD 1945</li>
        <li>Tata Negara dan lembaga pemerintahan</li>
        <li>Integritas</li>
        <li>Bahasa Indonesia</li>
      </ul>
      <hr>
      <h2>Nasionalisme, Patriotisme, dan Bela Negara</h2>
      <h3>1. Nasionalisme</h3>
      <p><strong>Nasionalisme</strong> adalah perasaan cinta terhadap tanah air, baik bangsa maupun negara.</p>
      <ul>
        <li>Membeli dan mencintai produk dalam negeri.</li>
        <li>Mengikuti kegiatan upacara kenegaraan dengan khidmat.</li>
        <li>Berpartisipasi dalam perlombaan dan mewakili nama baik bangsa dan negara.</li>
      </ul>
      <h3>2. Patriotisme</h3>
      <p><strong>Patriotisme</strong> adalah sikap rela berkorban demi bangsa dan negara yang tumbuh dari kesadaran dan inisiatif diri sendiri.</p>
      <ul>
        <li>Melakukan pembelaan tanah air saat menghadapi agresi dan peperangan.</li>
        <li>Ikut menjaga keamanan lingkungan tempat tinggal.</li>
        <li>Merawat dan menjaga fasilitas umum agar tidak rusak.</li>
      </ul>
      <h3>3. Bela Negara</h3>
      <p><strong>Bela negara</strong> adalah tindakan melakukan pembelaan terhadap negara dengan segenap jiwa dan raga atas dasar <strong>arahan atau perintah negara</strong>.</p>
      <blockquote><p><strong>Kunci pembeda:</strong> Patriotisme muncul atas kesadaran diri sendiri, sedangkan bela negara dilakukan berdasarkan arahan atau seruan resmi negara/pemerintah (contoh: mengikuti arahan pemerintah menukarkan mata uang asing ke rupiah untuk memperkuat nilai tukar rupiah).</p></blockquote>
      <hr>
      <h2>Radikalisme dan Terorisme</h2>
      <h3>Radikalisme</h3>
      <p><strong>Radikalisme</strong> adalah suatu paham yang dibentuk oleh sekelompok orang yang menginginkan perubahan atau pembaruan sosial dan politik secara drastis melalui penekanan, ketegangan, dan berpotensi memicu kekerasan.</p>
      <h3>Terorisme</h3>
      <p><strong>Terorisme</strong> adalah perbuatan yang menggunakan kekerasan atau ancaman kekerasan yang menimbulkan suasana teror atau rasa takut secara meluas, dapat menimbulkan korban massal, serta merusak atau menghancurkan objek vital strategis, lingkungan hidup, fasilitas publik, maupun tempat ibadah.</p>
      <ul>
        <li><strong>Perbedaan utama:</strong> Radikalisme adalah <em>paham/pemikirannya</em>, sedangkan terorisme adalah <em>tindakannya</em>.</li>
        <li><strong>Kaitan dengan Pancasila dalam soal TWK:</strong> Kasus terorisme yang menimbulkan <strong>korban jiwa</strong> merupakan pelanggaran terhadap <strong>Sila ke-2</strong> (Kemanusiaan yang Adil dan Beradab). Jika <strong>tidak ada korban jiwa</strong> (misalnya merusak fasilitas atau mengancam persatuan), umumnya dikaitkan dengan pelanggaran <strong>Sila ke-3</strong> (Persatuan Indonesia).</li>
      </ul>
    $material$,
    true
  ),
  (
    'twk-pancasila-ideologi-dan-sejarah',
    'TWK',
    'Pancasila: Ideologi Terbuka, Dimensi, dan Sejarah Perumusan',
    'Syarat dan dimensi ideologi terbuka, asal-usul kausalitas, rumusan BPUPKI, hingga hasil sidang PPKI I–III.',
    10,
    $material$
      <h2>Pancasila sebagai Ideologi Terbuka</h2>
      <p>Pancasila adalah dasar negara Republik Indonesia sekaligus pedoman hidup bangsa. Sebagai <strong>ideologi terbuka</strong>, Pancasila memenuhi tiga syarat nilai (rumus cepat: <strong>DaMenTis</strong>):</p>
      <ol>
        <li><strong>Nilai Dasar:</strong> Nilai hakiki Pancasila yang bersifat tetap dan tidak berubah dari dulu hingga sekarang.</li>
        <li><strong>Nilai Instrumental:</strong> Penjabaran dari nilai dasar dalam bentuk instrumen hukum dan kebijakan, seperti UUD 1945 dan peraturan perundang-undangan.</li>
        <li><strong>Nilai Praktis:</strong> Nilai yang dapat dipraktikkan langsung dalam kehidupan masyarakat sehari-hari.</li>
      </ol>
      <h3>Tiga Dimensi Pancasila</h3>
      <ul>
        <li><strong>Dimensi Realitas:</strong> Nilai-nilai Pancasila bersumber dari kenyataan hidup yang nyata ada di dalam masyarakat Indonesia.</li>
        <li><strong>Dimensi Idealitas:</strong> Pancasila mengandung nilai dasar sebagai pandangan hidup dan cita-cita luhur untuk masa depan yang lebih baik.</li>
        <li><strong>Dimensi Fleksibilitas:</strong> Pancasila memiliki keluwesan sehingga mampu berkembang bersama pemikiran-pemikiran baru zaman tanpa kehilangan jati dirinya.</li>
      </ul>
      <h3>Asal-Usul Pancasila (Kausalitas)</h3>
      <p>Rumus cepat: <strong>MaMa Lilis dan Effi</strong></p>
      <ul>
        <li><strong>Kausa Materialis:</strong> Bahan penyusunnya (adat istiadat, budaya, dan nilai religius bangsa Indonesia).</li>
        <li><strong>Kausa Formalis:</strong> Bentuk rumusannya (tercantum resmi dalam Pembukaan UUD 1945).</li>
        <li><strong>Kausa Efisien:</strong> Pihak yang merumuskan dan mengesahkannya (BPUPKI dan PPKI).</li>
        <li><strong>Kausa Finalis:</strong> Tujuan dibuatnya Pancasila (sebagai dasar negara).</li>
      </ul>
      <hr>
      <h2>Sejarah Perumusan Pancasila</h2>
      <p><strong>BPUPKI</strong> dibentuk pada <strong>1 Maret 1945</strong>, diresmikan pada <strong>29 April 1945</strong> (bertepatan dengan hari ulang tahun Kaisar Hirohito), dan dibubarkan pada <strong>7 Agustus 1945</strong>.</p>
      <h3>Sidang I BPUPKI (29 Mei – 1 Juni 1945)</h3>
      <p>Membahas perumusan dasar negara dengan tiga tokoh pengusul (rumus cepat: <strong>Ya, Suno</strong> — Yamin, Soepomo, Soekarno):</p>
      <ul>
        <li><strong>Muhammad Yamin</strong> (rumus cepat: <em>Bangsa ManTu RaJah</em>): (1) Peri Kebangsaan, (2) Peri Kemanusiaan, (3) Peri Ketuhanan, (4) Peri Kerakyatan, dan (5) Kesejahteraan Sosial.</li>
        <li><strong>Prof. Dr. Soepomo</strong> (rumus cepat: <em>Tuan GaTin MuRa</em>): (1) Persatuan, (2) Kekeluargaan, (3) Keseimbangan Lahir dan Batin, (4) Musyawarah, dan (5) Keadilan Rakyat.</li>
        <li><strong>Ir. Soekarno</strong> (rumus cepat: <em>Bang Iman Masih Rasis Tuhan</em>): (1) Kebangsaan Indonesia, (2) Internasionalisme atau Perikemanusiaan, (3) Mufakat atau Demokrasi, (4) Kesejahteraan Sosial, dan (5) Ketuhanan Yang Maha Esa.</li>
      </ul>
      <p><strong>Sidang II BPUPKI (10–16 Juli 1945)</strong> melibatkan pembahasan rancangan UUD oleh panitia perumus (setelah pembentukan Panitia Sembilan). Pada <strong>7 Agustus 1945</strong>, BPUPKI dibubarkan dan dibentuklah <strong>PPKI</strong>.</p>
      <h3>Hasil Sidang PPKI</h3>
      <ul>
        <li><strong>Sidang PPKI I (18 Agustus 1945):</strong> (1) Menetapkan UUD 1945, (2) Memilih Presiden dan Wakil Presiden, (3) Selama masa peralihan Presiden dibantu oleh Komite Nasional.</li>
        <li><strong>Sidang PPKI II (19 Agustus 1945):</strong> (1) Pembentukan kementerian/kabinet awal, (2) Membentuk 8 provinsi.</li>
        <li><strong>Sidang PPKI III (22 Agustus 1945):</strong> (1) Pembentukan Komite Nasional Indonesia, (2) Pembentukan BKR (Badan Keamanan Rakyat), (3) Pembentukan PNI (Partai Nasional Indonesia).</li>
      </ul>
      <blockquote><p><strong>Tips belajar:</strong> Pelajari dan pahami 45 butir pengamalan Pancasila karena soal TWK sangat sering menguji penerapannya dalam studi kasus sehari-hari.</p></blockquote>
    $material$,
    true
  ),
  (
    'twk-nkri-dan-bhinneka-tunggal-ika',
    'TWK',
    'NKRI, Asas Kewarganegaraan, dan Bhinneka Tunggal Ika',
    'Bentuk negara desentralisasi, unsur negara, asas ius soli vs ius sanguinis, serta sejarah semboyan Bhinneka Tunggal Ika.',
    7,
    $material$
      <h2>Negara Kesatuan Republik Indonesia (NKRI)</h2>
      <p>NKRI merupakan negara kesatuan berbentuk republik dengan sistem <strong>desentralisasi</strong>, di mana pemerintah daerah menjalankan otonomi seluas-luasnya di luar bidang pemerintahan yang oleh undang-undang ditentukan sebagai urusan pemerintah pusat.</p>
      <h3>Unsur Terbentuknya Negara</h3>
      <ol>
        <li>Rakyat (unsur konstitutif)</li>
        <li>Wilayah (unsur konstitutif)</li>
        <li>Pemerintah yang berdaulat (unsur konstitutif)</li>
        <li>Pengakuan dari negara lain (unsur deklaratif)</li>
      </ol>
      <h3>Asas Kewarganegaraan</h3>
      <ul>
        <li><strong>Asas Ius Soli (tempat kelahiran):</strong> Kewarganegaraan seseorang ditentukan berdasarkan negara tempat ia dilahirkan. Contoh negara: Argentina, Brasil, Kanada, Meksiko, Chile, Kuba, Ekuador, Panama, Paraguay, Peru, Pakistan, Uruguay, Venezuela, Jamaika, dan lainnya.</li>
        <li><strong>Asas Ius Sanguinis (keturunan/darah):</strong> Kewarganegaraan seseorang ditentukan berdasarkan keturunan orang tuanya. Contoh negara: Turki, India, Belanda, Yunani, Tiongkok (RRC), Jepang, Spanyol, Korea Selatan, Italia, Polandia, Malaysia, dan Brunei Darussalam.</li>
      </ul>
      <hr>
      <h2>Bhinneka Tunggal Ika</h2>
      <p>Semboyan <strong>Bhinneka Tunggal Ika</strong> berasal dari bahasa <strong>Jawa Kuno</strong>:</p>
      <ul>
        <li><strong>Bhinneka</strong> (berbeda-beda) → mencerminkan <em>realitas sosial</em></li>
        <li><strong>Tunggal</strong> (satu) → mencerminkan <em>cita-cita kebangsaan</em></li>
        <li><strong>Ika</strong> (itu)</li>
      </ul>
      <h3>Fakta Sejarah dan Landasan Hukum</h3>
      <ul>
        <li>Diambil dari <strong>Kitab Sutasoma</strong> karya <strong>Empu Tantular</strong> pada masa Kerajaan Majapahit.</li>
        <li>Pencetus usulan sebagai semboyan negara: <strong>Muhammad Yamin</strong>, dan dilanjutkan lengkap dengan kalimat <em>Tan Hana Dharma Mangrwa</em> oleh <strong>I Gusti Bagus Sugriwa</strong>.</li>
        <li>Kutipan asli bait Sutasoma: <em>"Rwâneka dhâtu winuwus Buddha Wiswa, Bhinnêki rakwa ring apan kena parwanosen, Mangka ng Jinatwa kalawan Siwatatwa tunggal, Bhinnêka tunggal ika tan hana dharma mangrwa."</em></li>
        <li>Awalnya digunakan untuk mempersatukan umat Hindu Siwa dan umat Buddha pada masa Majapahit.</li>
        <li>Diresmikan sebagai semboyan negara pada <strong>17 Agustus 1950</strong>, diatur dalam <strong>PP No. 99 Tahun 1951</strong>, dan ditegaskan dalam <strong>UUD 1945 Pasal 36A</strong>.</li>
      </ul>
    $material$,
    true
  ),
  (
    'twk-konstitusi-dan-tata-negara',
    'TWK',
    'Sumber Hukum, Konstitusi, dan Kewenangan Tata Negara',
    'Sumber hukum formal, tujuan peraturan perundang-undangan, serta 6 urusan pemerintahan absolut pemerintah pusat.',
    8,
    $material$
      <h2>Konstitusi dan Sumber Hukum Formal</h2>
      <p>Dalam ilmu hukum tata negara, <strong>sumber hukum formal</strong> terbagi menjadi lima jenis utama:</p>
      <ol>
        <li><strong>Undang-Undang (<em>statute</em>):</strong> Peraturan tertulis negara yang memiliki kekuatan hukum mengikat, dibentuk dan dipelihara oleh penguasa negara.</li>
        <li><strong>Kebiasaan (<em>custom</em>/adat):</strong> Perbuatan manusia yang dilakukan berulang-ulang dalam hal yang sama dan diakui masyarakat sehingga pelanggarannya dirasakan sebagai pelanggaran hukum.</li>
        <li><strong>Keputusan Hakim (Yurisprudensi):</strong> Putusan hakim terdahulu yang dijadikan dasar rujukan oleh hakim-hakim lain dalam memutus perkara serupa.</li>
        <li><strong>Traktat (<em>treaty</em>):</strong> Perjanjian formal antara dua negara atau lebih (khususnya menyangkut bidang ekonomi dan politik) yang mengikat warga negara dari negara bersangkutan.</li>
        <li><strong>Pendapat Sarjana Hukum (Doktrin):</strong> Pendapat para ilmuwan atau pakar hukum terkemuka yang berpengaruh dalam pengambilan keputusan hukum.</li>
      </ol>
      <h3>Tujuan Peraturan Perundang-Undangan</h3>
      <p>Peraturan perundang-undangan adalah peraturan tertulis yang dibentuk oleh lembaga negara atau pejabat berwenang dan mengikat secara umum. Pelaksanaan pemerintahan berlandaskan peraturan dimaksudkan untuk:</p>
      <ul>
        <li>Menjamin kepastian hukum karena Indonesia adalah negara hukum.</li>
        <li>Melindungi masyarakat dari tindakan sewenang-wenang aparatur maupun pihak lain.</li>
        <li>Melindungi aparatur dari tindakan masyarakat yang melawan hukum.</li>
      </ul>
      <blockquote><p><strong>Catatan sejarah tata urutan:</strong> Ketentuan tata urutan dalam <em>Tap MPR No. III/MPR/2000</em> (UUD 1945, Tap MPR, UU, Perpu, PP, Keppres, Perda) kini <strong>sudah tidak berlaku</strong> dan telah digantikan oleh UU Pembentukan Peraturan Perundang-undangan (UU No. 12 Tahun 2011 beserta perubahannya).</p></blockquote>
      <hr>
      <h2>Tata Negara dan Kewenangan Pemerintah Pusat</h2>
      <p>Penyelenggara pemerintahan negara terdiri atas lembaga pemerintah pusat dan pemerintah daerah (birokrasi pemerintah). Urusan pemerintahan yang sepenuhnya menjadi kewenangan mutlak (absolut) Pemerintah Pusat meliputi <strong>6 bidang utama</strong>:</p>
      <ol>
        <li><strong>Politik Luar Negeri:</strong> Mengangkat pejabat diplomatik/perwakilan di lembaga internasional, menetapkan kebijakan luar negeri, melaksanakan perjanjian antarnegara, dan menetapkan kebijakan perdagangan luar negeri.</li>
        <li><strong>Pertahanan:</strong> Membentuk angkatan bersenjata, menyatakan damai dan perang, menyatakan keadaan bahaya, membangun sistem pertahanan serta persenjataan, dan menetapkan kebijakan bela negara.</li>
        <li><strong>Keamanan:</strong> Membentuk kepolisian negara, menetapkan kebijakan keamanan nasional, serta menindak individu maupun organisasi yang melanggar hukum dan keamanan negara.</li>
        <li><strong>Moneter dan Fiskal Nasional:</strong> Mencetak uang dan menentukan nilai mata uang, menetapkan kebijakan moneter, serta mengendalikan peredaran uang.</li>
        <li><strong>Yustisi:</strong> Mendirikan lembaga peradilan, mengangkat hakim dan jaksa, mendirikan lembaga pemasyarakatan, menetapkan kebijakan kehakiman dan keimigrasian, memberi grasi/amnesti/abolisi, serta membentuk peraturan berskala nasional.</li>
        <li><strong>Agama:</strong> Menetapkan hari libur keagamaan nasional, memberikan pengakuan atas keberadaan agama, dan menetapkan kebijakan penyelenggaraan kehidupan keagamaan.</li>
      </ol>
    $material$,
    true
  ),
  (
    'twk-integritas-aparatur',
    'TWK',
    'Integritas: Nilai Inti, Etos Kerja, dan Sikap ASN',
    'Pengertian integritas serta 9 nilai utama integritas yang terbagi ke dalam nilai inti, etos kerja, dan nilai sikap.',
    5,
    $material$
      <h2>Memahami Konsep Integritas</h2>
      <p><strong>Integritas</strong> adalah praktik bersikap jujur dan menunjukkan kepatuhan yang konsisten serta tanpa kompromi terhadap prinsip, nilai moral, dan etika yang kuat. Dalam etika publik, integritas tercermin dari keselarasan antara pikiran, perkataan, dan ketepatan tindakan seseorang.</p>
      <h3>Sembilan Nilai Integritas</h3>
      <p>Nilai-nilai integritas dikelompokkan ke dalam tiga pilar utama yang sering diujikan dalam kasus-kasus TWK maupun TKP:</p>
      <h4>1. Nilai Inti Integritas</h4>
      <ul>
        <li><strong>Jujur:</strong> Lurus hati, tidak berbohong, dan tidak memanipulasi data atau dokumen.</li>
        <li><strong>Disiplin:</strong> Taat pada aturan, prosedur kerja, dan ketepatan waktu.</li>
        <li><strong>Tanggung Jawab:</strong> Berani menanggung konsekuensi tugas serta menuntaskan kewajiban dengan baik.</li>
      </ul>
      <h4>2. Etos Kerja Integritas</h4>
      <ul>
        <li><strong>Mandiri:</strong> Tidak bergantung secara tidak wajar kepada pihak lain dalam mengambil keputusan yang benar.</li>
        <li><strong>Kerja Keras:</strong> Bersungguh-sungguh mengerahkan kemampuan terbaik untuk hasil bermutu.</li>
        <li><strong>Sederhana:</strong> Bersahaja, tidak berlebihan, dan menjauhi gaya hidup yang memicu penyimpangan.</li>
      </ul>
      <h4>3. Nilai Sikap Integritas</h4>
      <ul>
        <li><strong>Berani:</strong> Tegas menolak penyimpangan, suap, atau gratifikasi meski menghadapi tekanan.</li>
        <li><strong>Peduli:</strong> Peka terhadap kondisi masyarakat, rekan kerja, dan kepentingan bersama.</li>
        <li><strong>Adil:</strong> Memberikan perlakuan setara dan proporsional sesuai hak dan aturan tanpa pilih kasih.</li>
      </ul>
      <blockquote><p><strong>Tips menjawab soal Integritas:</strong> Pilih tindakan yang konsisten menjaga kejujuran dan aturan meski tidak diawasi, berani menolak benturan kepentingan, serta mengutamakan akuntabilitas publik.</p></blockquote>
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

commit;
