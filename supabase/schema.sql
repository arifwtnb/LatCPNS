-- Run in the Supabase SQL Editor. Private app data is accessed through the server-side API,
-- which verifies Firebase ID tokens; Supabase Third-Party Auth is not required.
-- Existing direct-access policies use the Firebase UID from the verified JWT `sub` claim.
-- Sample exam packages, questions, and library materials provide published starter data.

create extension if not exists pgcrypto;

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

create table if not exists public.profiles (
  user_id text primary key,
  email text not null,
  display_name text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

drop trigger if exists on_auth_user_created on auth.users;
drop function if exists public.handle_new_auth_user();

create table if not exists public.exam_categories (
  code text primary key check (code in ('TWK', 'TIU', 'TKP')),
  name text not null,
  description text
);

insert into public.exam_categories (code, name, description)
values
  ('TWK', 'Tes Wawasan Kebangsaan', 'Nasionalisme, integritas, dan bela negara'),
  ('TIU', 'Tes Intelegensia Umum', 'Verbal, numerik, dan penalaran'),
  ('TKP', 'Tes Karakteristik Pribadi', 'Pelayanan, kerja sama, dan profesionalisme')
on conflict (code) do nothing;

create table if not exists public.exam_packages (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title text not null,
  description text not null default '',
  package_type text not null check (package_type in ('simulation', 'practice')),
  duration_seconds integer not null check (duration_seconds > 0),
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.package_categories (
  package_id uuid not null references public.exam_packages(id) on delete cascade,
  category_code text not null references public.exam_categories(code),
  question_count integer not null check (question_count > 0),
  primary key (package_id, category_code)
);

create table if not exists public.questions (
  id uuid primary key default gen_random_uuid(),
  category_code text not null references public.exam_categories(code),
  prompt text not null,
  explanation text not null default '',
  difficulty text not null default 'medium'
    check (difficulty in ('easy', 'medium', 'hard')),
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.question_options (
  id uuid not null default gen_random_uuid(),
  question_id uuid not null references public.questions(id) on delete cascade,
  option_label text not null check (option_label in ('A', 'B', 'C', 'D', 'E')),
  body text not null,
  score integer not null default 0 check (score >= 0),
  primary key (id),
  unique (question_id, option_label),
  unique (question_id, id)
);

create table if not exists public.question_answer_keys (
  question_id uuid primary key references public.questions(id) on delete cascade,
  correct_option_id uuid not null,
  constraint question_answer_keys_option_fk
    foreign key (question_id, correct_option_id)
    references public.question_options(question_id, id)
);

create table if not exists public.package_questions (
  package_id uuid not null references public.exam_packages(id) on delete cascade,
  question_id uuid not null references public.questions(id) on delete restrict,
  position integer not null check (position > 0),
  primary key (package_id, question_id),
  unique (package_id, position)
);

insert into public.exam_packages
  (id, slug, title, description, package_type, duration_seconds, is_published)
values
  (
    '10000000-0000-4000-8000-000000000001',
    'sample-latihan-dasar-skd',
    'Latihan Dasar SKD - Contoh',
    'Paket contoh berisi enam soal dasar TWK, TIU, dan TKP.',
    'practice',
    1800,
    true
  ),
  (
    '10000000-0000-4000-8000-000000000002',
    'sample-simulasi-mini-skd',
    'Simulasi Mini SKD - Contoh',
    'Simulasi singkat untuk mencoba alur ujian CAT.',
    'simulation',
    900,
    true
  ),
  (
    '10000000-0000-4000-8000-000000000003',
    'sample-simulasi-skd-110',
    'Simulasi SKD 110 Soal - Contoh',
    'Paket latihan orisinal dengan komposisi 30 TWK, 35 TIU, dan 45 TKP.',
    'simulation',
    6000,
    true
  )
on conflict (id) do nothing;

insert into public.questions
  (id, category_code, prompt, explanation, difficulty, is_published)
values
  (
    '20000000-0000-4000-8000-000000000001',
    'TWK',
    'Di lingkungan kerja beredar pesan yang belum terverifikasi dan berpotensi memecah persatuan. Sikap paling tepat adalah ...',
    'Memeriksa sumber sebelum menyebarkan informasi membantu mencegah hoaks dan menjaga persatuan. Koreksi sebaiknya disampaikan dengan tenang dan bertanggung jawab.',
    'easy',
    true
  ),
  (
    '20000000-0000-4000-8000-000000000002',
    'TWK',
    'Seorang petugas diminta mendahulukan pemohon yang dikenalnya, padahal warga lain sudah menunggu sesuai antrean. Tindakan yang tepat adalah ...',
    'Pelayanan publik harus adil dan tidak diskriminatif. Petugas perlu menerapkan urutan layanan yang sama kepada semua warga.',
    'easy',
    true
  ),
  (
    '20000000-0000-4000-8000-000000000003',
    'TIU',
    'Tentukan angka berikutnya pada pola 3, 7, 15, 31, ...',
    'Setiap angka dikalikan dua lalu ditambah satu. Maka angka berikutnya adalah 31 dikali 2 ditambah 1, yaitu 63.',
    'easy',
    true
  ),
  (
    '20000000-0000-4000-8000-000000000004',
    'TIU',
    'Sebuah barang seharga Rp250.000 mendapat potongan harga 20 persen. Berapa harga setelah potongan?',
    'Potongan harga adalah 20 persen dari Rp250.000, yaitu Rp50.000. Harga setelah potongan adalah Rp200.000.',
    'easy',
    true
  ),
  (
    '20000000-0000-4000-8000-000000000005',
    'TKP',
    'Seorang warga kesulitan memahami formulir saat antrean sedang ramai. Apa yang sebaiknya Anda lakukan?',
    'Memberi penjelasan dengan sabar sambil tetap menjaga urutan layanan menunjukkan orientasi pelayanan, empati, dan kedisiplinan.',
    'medium',
    true
  ),
  (
    '20000000-0000-4000-8000-000000000006',
    'TKP',
    'Rekan satu tim terlihat kewalahan sementara tenggat pekerjaan semakin dekat. Sikap terbaik adalah ...',
    'Mencari tahu kendala, menawarkan bantuan yang sesuai, dan berkoordinasi lebih awal menjaga kerja sama sekaligus memastikan tanggung jawab tetap terpenuhi.',
    'medium',
    true
  )
on conflict (id) do nothing;

insert into public.question_options (id, question_id, option_label, body, score)
values
  ('30000000-0000-4000-8000-000000000101', '20000000-0000-4000-8000-000000000001', 'A', 'Menyebarkan pesan agar semua orang segera mengetahuinya.', 0),
  ('30000000-0000-4000-8000-000000000102', '20000000-0000-4000-8000-000000000001', 'B', 'Membalas pesan dengan kata-kata keras agar pengirim jera.', 0),
  ('30000000-0000-4000-8000-000000000103', '20000000-0000-4000-8000-000000000001', 'C', 'Memeriksa kebenaran informasi lalu menyampaikan klarifikasi secara santun.', 5),
  ('30000000-0000-4000-8000-000000000104', '20000000-0000-4000-8000-000000000001', 'D', 'Mengajak rekan kerja memilih pihak yang paling dipercaya.', 0),
  ('30000000-0000-4000-8000-000000000105', '20000000-0000-4000-8000-000000000001', 'E', 'Membiarkan pesan tersebut terus beredar tanpa mencari tahu.', 0),
  ('30000000-0000-4000-8000-000000000201', '20000000-0000-4000-8000-000000000002', 'A', 'Mendahulukan kenalan karena ia meminta bantuan secara pribadi.', 0),
  ('30000000-0000-4000-8000-000000000202', '20000000-0000-4000-8000-000000000002', 'B', 'Menjelaskan bahwa semua pemohon dilayani sesuai urutan dan prosedur.', 5),
  ('30000000-0000-4000-8000-000000000203', '20000000-0000-4000-8000-000000000002', 'C', 'Meminta warga lain menentukan siapa yang boleh didahulukan.', 0),
  ('30000000-0000-4000-8000-000000000204', '20000000-0000-4000-8000-000000000002', 'D', 'Menyarankan kenalan datang kembali pada hari lain tanpa penjelasan.', 0),
  ('30000000-0000-4000-8000-000000000205', '20000000-0000-4000-8000-000000000002', 'E', 'Menghentikan seluruh layanan sampai antrean membubarkan diri.', 0),
  ('30000000-0000-4000-8000-000000000301', '20000000-0000-4000-8000-000000000003', 'A', '47', 0),
  ('30000000-0000-4000-8000-000000000302', '20000000-0000-4000-8000-000000000003', 'B', '55', 0),
  ('30000000-0000-4000-8000-000000000303', '20000000-0000-4000-8000-000000000003', 'C', '61', 0),
  ('30000000-0000-4000-8000-000000000304', '20000000-0000-4000-8000-000000000003', 'D', '62', 0),
  ('30000000-0000-4000-8000-000000000305', '20000000-0000-4000-8000-000000000003', 'E', '63', 5),
  ('30000000-0000-4000-8000-000000000401', '20000000-0000-4000-8000-000000000004', 'A', 'Rp180.000', 0),
  ('30000000-0000-4000-8000-000000000402', '20000000-0000-4000-8000-000000000004', 'B', 'Rp190.000', 0),
  ('30000000-0000-4000-8000-000000000403', '20000000-0000-4000-8000-000000000004', 'C', 'Rp200.000', 5),
  ('30000000-0000-4000-8000-000000000404', '20000000-0000-4000-8000-000000000004', 'D', 'Rp210.000', 0),
  ('30000000-0000-4000-8000-000000000405', '20000000-0000-4000-8000-000000000004', 'E', 'Rp220.000', 0),
  ('30000000-0000-4000-8000-000000000501', '20000000-0000-4000-8000-000000000005', 'A', 'Meminta warga membaca ulang formulir sendiri agar antrean tidak tertunda.', 1),
  ('30000000-0000-4000-8000-000000000502', '20000000-0000-4000-8000-000000000005', 'B', 'Meminta warga tersebut kembali lagi saat kantor lebih sepi.', 2),
  ('30000000-0000-4000-8000-000000000503', '20000000-0000-4000-8000-000000000005', 'C', 'Mengisi seluruh formulir untuk warga tanpa memeriksa kebenaran datanya.', 3),
  ('30000000-0000-4000-8000-000000000504', '20000000-0000-4000-8000-000000000005', 'D', 'Menjelaskan bagian yang membingungkan dengan ramah sambil tetap menjaga antrean.', 5),
  ('30000000-0000-4000-8000-000000000505', '20000000-0000-4000-8000-000000000005', 'E', 'Meminta warga lain membantu tanpa memastikan informasi yang diberikan.', 4),
  ('30000000-0000-4000-8000-000000000601', '20000000-0000-4000-8000-000000000006', 'A', 'Mengambil alih semua tugas rekan tanpa membicarakan pembagian pekerjaan.', 3),
  ('30000000-0000-4000-8000-000000000602', '20000000-0000-4000-8000-000000000006', 'B', 'Mencari tahu kendalanya, menawarkan bantuan, lalu menyepakati prioritas bersama.', 5),
  ('30000000-0000-4000-8000-000000000603', '20000000-0000-4000-8000-000000000006', 'C', 'Menyelesaikan tugas sendiri dan tidak memberi tahu siapa pun tentang risiko keterlambatan.', 2),
  ('30000000-0000-4000-8000-000000000604', '20000000-0000-4000-8000-000000000006', 'D', 'Langsung menyalahkan rekan tersebut di dalam grup kerja.', 1),
  ('30000000-0000-4000-8000-000000000605', '20000000-0000-4000-8000-000000000006', 'E', 'Melaporkan rekan kepada atasan tanpa mencoba berkoordinasi terlebih dahulu.', 4)
on conflict (question_id, option_label) do nothing;

insert into public.question_answer_keys (question_id, correct_option_id)
values
  ('20000000-0000-4000-8000-000000000001', '30000000-0000-4000-8000-000000000103'),
  ('20000000-0000-4000-8000-000000000002', '30000000-0000-4000-8000-000000000202'),
  ('20000000-0000-4000-8000-000000000003', '30000000-0000-4000-8000-000000000305'),
  ('20000000-0000-4000-8000-000000000004', '30000000-0000-4000-8000-000000000403'),
  ('20000000-0000-4000-8000-000000000005', '30000000-0000-4000-8000-000000000504'),
  ('20000000-0000-4000-8000-000000000006', '30000000-0000-4000-8000-000000000602')
on conflict (question_id) do update
set correct_option_id = excluded.correct_option_id;

do $seed$
declare
  question_seed record;
  option_number integer;
  option_rank integer;
  option_body text;
  option_score integer;
  option_id uuid;
  correct_option_id uuid;
  choices text[];
begin
  for question_seed in
    select * from (values
      (7, 'TWK', 'Warga dari berbagai suku bekerja bersama membangun jembatan desa. Nilai Pancasila yang paling tampak adalah ...', 'Kerja bersama lintas suku mengutamakan persatuan dan kepentingan bersama.', 3, null, null),
      (8, 'TWK', 'Pengurus lingkungan memberi kesempatan setiap warga menjalankan ibadah sesuai keyakinannya. Sikap ini mencerminkan sila ...', 'Menghormati kebebasan beribadah mencerminkan Ketuhanan Yang Maha Esa.', 1, null, null),
      (9, 'TWK', 'Dalam rapat warga, keputusan dibuat setelah semua pihak menyampaikan pendapat dan bermusyawarah. Nilai yang diterapkan adalah ...', 'Musyawarah untuk mencapai keputusan bersama mencerminkan sila keempat.', 4, null, null),
      (10, 'TWK', 'Bantuan bencana dibagikan berdasarkan tingkat kebutuhan keluarga, bukan kedekatan dengan petugas. Nilai yang diutamakan adalah ...', 'Pembagian bantuan secara adil sesuai kebutuhan mencerminkan keadilan sosial.', 5, null, null),
      (11, 'TWK', 'Kantor menyediakan jalur layanan yang dapat digunakan warga penyandang disabilitas. Tindakan ini paling sesuai dengan sila ...', 'Menghormati martabat dan hak setiap warga mencerminkan kemanusiaan yang adil dan beradab.', 2, null, null),
      (12, 'TWK', 'Seorang pegawai menghormati rekan yang sedang menjalankan ibadah dan tidak mengganggunya. Perilaku tersebut sesuai dengan sila ...', 'Sikap saling menghormati antarumat beragama mencerminkan sila pertama.', 1, null, null),
      (13, 'TWK', 'Saat muncul kabar yang memicu permusuhan antarkelompok, seorang warga memeriksa fakta dan mengajak masyarakat tetap rukun. Nilai utamanya adalah ...', 'Mencegah perpecahan dan menjaga kerukunan mencerminkan Persatuan Indonesia.', 3, null, null),
      (14, 'TWK', 'Panitia kegiatan memberi ruang bagi warga untuk beribadah menurut agama masing-masing. Prinsip yang dijunjung adalah ...', 'Kebebasan beribadah dan toleransi merupakan pengamalan sila pertama.', 1, null, null),
      (15, 'TWK', 'Pemerintah desa membangun fasilitas umum agar dapat dimanfaatkan warga dari seluruh lapisan. Hal ini mencerminkan sila ...', 'Pemerataan manfaat fasilitas umum mencerminkan keadilan sosial bagi seluruh rakyat.', 5, null, null),
      (16, 'TWK', 'Dalam musyawarah, pendapat kelompok kecil tetap didengar sebelum keputusan dibuat. Nilai yang tercermin adalah ...', 'Mendengar pendapat dan mengambil keputusan dengan musyawarah mencerminkan sila keempat.', 4, null, null),
      (17, 'TWK', 'Seorang aparatur menolak pemberian yang dapat memengaruhi keputusan layanan. Sikap tersebut mendukung ...', 'Menolak penyalahgunaan wewenang membantu mewujudkan keadilan sosial dan sikap adil.', 5, null, null),
      (18, 'TWK', 'Penggunaan bahasa Indonesia dalam kegiatan bersama warga dari berbagai daerah terutama memperkuat ...', 'Bahasa Indonesia menjadi sarana pemersatu masyarakat yang beragam.', 3, null, null),
      (19, 'TWK', 'Warga segera menolong korban kecelakaan tanpa membedakan asal daerah atau latar belakangnya. Tindakan ini sesuai dengan sila ...', 'Menolong sesama dengan menghargai martabat manusia mencerminkan sila kedua.', 2, null, null),
      (20, 'TWK', 'Dua kelompok warga berselisih dan sepakat menyelesaikan masalah melalui pertemuan bersama. Nilai yang dipakai adalah ...', 'Penyelesaian persoalan melalui musyawarah mencerminkan sila keempat.', 4, null, null),
      (21, 'TWK', 'Seseorang tidak memaksakan keyakinannya kepada rekan kerja yang berbeda agama. Sikap ini mencerminkan ...', 'Tidak memaksakan agama atau kepercayaan merupakan pengamalan sila pertama.', 1, null, null),
      (22, 'TWK', 'Petugas memberikan kualitas layanan yang sama kepada warga tanpa melihat status sosialnya. Nilai yang dijalankan adalah ...', 'Perlakuan manusiawi dan tidak diskriminatif mencerminkan sila kedua.', 2, null, null),
      (23, 'TWK', 'Dalam kegiatan nasional, peserta mengutamakan kepentingan bersama di atas perbedaan daerah. Sikap tersebut mencerminkan ...', 'Mengutamakan kepentingan bersama di tengah keberagaman mencerminkan persatuan.', 3, null, null),
      (24, 'TWK', 'Anggaran fasilitas kesehatan disusun dengan mempertimbangkan daerah yang paling membutuhkan. Prinsip utamanya adalah ...', 'Pemerataan kesempatan dan manfaat pelayanan mencerminkan keadilan sosial.', 5, null, null),
      (25, 'TWK', 'Warga memilih wakil untuk menyampaikan aspirasi dan membahas keputusan melalui musyawarah. Hal ini sesuai dengan sila ...', 'Perwakilan dan musyawarah merupakan nilai utama sila keempat.', 4, null, null),
      (26, 'TWK', 'Seorang siswa membela temannya yang dirundung dan mengajak teman lain menghentikan tindakan itu. Perilaku tersebut mencerminkan ...', 'Menghargai martabat dan melindungi sesama mencerminkan kemanusiaan yang adil dan beradab.', 2, null, null),
      (27, 'TWK', 'Warga menjaga kerukunan saat tetangganya merayakan hari besar keagamaan. Nilai Pancasila yang paling dekat adalah ...', 'Kerukunan dan penghormatan terhadap kehidupan beragama mencerminkan sila pertama.', 1, null, null),
      (28, 'TWK', 'Relawan dari berbagai daerah bergotong royong membantu pemulihan setelah bencana. Nilai yang paling menonjol adalah ...', 'Gotong royong lintas daerah memperkuat persatuan bangsa.', 3, null, null),
      (29, 'TWK', 'Air bersih yang terbatas dibagi secara terbuka dengan mempertimbangkan kebutuhan setiap keluarga. Perilaku ini mencerminkan ...', 'Pembagian sumber daya secara proporsional dan adil mencerminkan sila kelima.', 5, null, null),
      (30, 'TWK', 'Murid memilih ketua kelas melalui pembahasan bersama dan menghargai hasil kesepakatan. Nilai yang diterapkan adalah ...', 'Pengambilan keputusan bersama melalui musyawarah mencerminkan sila keempat.', 4, null, null),
      (31, 'TWK', 'Pejabat menggunakan kewenangannya sesuai aturan dan tidak merendahkan warga. Sikap ini sejalan dengan nilai ...', 'Menghormati martabat manusia dan bertindak secara beradab mencerminkan sila kedua.', 2, null, null),
      (32, 'TWK', 'Festival menampilkan budaya daerah sebagai bagian dari kekayaan bersama bangsa Indonesia. Nilai yang diperkuat adalah ...', 'Menghargai keragaman budaya sebagai kekayaan bersama memperkuat Persatuan Indonesia.', 3, null, null),
      (33, 'TWK', 'Program bantuan memberi perhatian kepada warga rentan tanpa mengurangi hak warga lainnya. Prinsip yang dijalankan adalah ...', 'Mewujudkan kesejahteraan secara adil bagi seluruh warga mencerminkan sila kelima.', 5, null, null),
      (34, 'TWK', 'Warga dengan keyakinan berbeda saling memberi ruang untuk menjalankan ibadah dengan aman. Sikap ini mencerminkan ...', 'Jaminan kebebasan beribadah dan toleransi mencerminkan sila pertama.', 1, null, null),
      (35, 'TIU', 'Tentukan angka berikutnya pada pola 2, 5, 11, 23, 47, ...', 'Setiap suku dikali dua lalu ditambah satu. Angka berikutnya adalah 47 kali 2 ditambah 1, yaitu 95.', 3, 95, null),
      (36, 'TIU', 'Tentukan angka berikutnya pada pola 4, 9, 19, 39, 79, ...', 'Setiap suku dikali dua lalu ditambah satu. Angka berikutnya adalah 79 kali 2 ditambah 1, yaitu 159.', 1, 159, null),
      (37, 'TIU', 'Tentukan angka berikutnya pada pola 7, 12, 22, 42, 82, ...', 'Selisihnya berturut-turut 5, 10, 20, dan 40. Selisih berikutnya 80, sehingga suku selanjutnya 162.', 5, 162, null),
      (38, 'TIU', 'Berapakah 18 persen dari 650?', 'Sepuluh persen dari 650 adalah 65 dan delapan persen adalah 52. Jumlahnya 117.', 2, 117, null),
      (39, 'TIU', 'Sebuah nilai sebesar 480 naik 15 persen. Berapakah nilai setelah kenaikan?', 'Lima belas persen dari 480 adalah 72. Nilai akhirnya 480 ditambah 72, yaitu 552.', 4, 552, null),
      (40, 'TIU', 'Tiga mesin menghasilkan 90 barang dalam lima jam. Jika kecepatannya sama, berapa barang yang dihasilkan empat mesin dalam lima jam?', 'Setiap mesin menghasilkan 30 barang dalam lima jam. Empat mesin menghasilkan 120 barang.', 1, 120, null),
      (41, 'TIU', 'Perbandingan dua nilai adalah 4 banding 7 dan jumlah keduanya 132. Berapakah nilai yang lebih kecil?', 'Jumlah bagian adalah 11. Satu bagian bernilai 12, sehingga nilai yang lebih kecil adalah 4 kali 12, yaitu 48.', 3, 48, null),
      (42, 'TIU', 'Kendaraan melaju dengan kecepatan tetap 72 kilometer per jam selama 2,5 jam. Berapa kilometer jarak yang ditempuh?', 'Jarak adalah kecepatan dikali waktu: 72 kali 2,5 sama dengan 180 kilometer.', 2, 180, null),
      (43, 'TIU', 'Rata-rata empat bilangan adalah 75. Tiga bilangan pertama adalah 68, 72, dan 76. Berapakah bilangan keempat?', 'Jumlah empat bilangan adalah 300. Jumlah tiga bilangan pertama 216, maka bilangan keempat 84.', 4, 84, null),
      (44, 'TIU', 'Enam buku tulis berharga 54 ribu rupiah. Dengan harga satuan yang sama, berapa harga sepuluh buku tulis?', 'Harga satu buku 9 ribu rupiah. Sepuluh buku berharga 90 ribu rupiah.', 1, 90, null),
      (45, 'TIU', 'Harga sebuah barang 400 ribu rupiah mendapat diskon 15 persen. Berapa harga setelah diskon?', 'Diskon sebesar 60 ribu rupiah, sehingga harga setelah diskon adalah 340 ribu rupiah.', 5, 340, null),
      (46, 'TIU', 'Jika 3x ditambah 7 sama dengan 64, berapakah nilai x?', 'Kurangi kedua sisi dengan 7, lalu bagi 57 dengan 3. Nilai x adalah 19.', 2, 19, null),
      (47, 'TIU', 'Jika 5x dikurangi 4 sama dengan 81, berapakah nilai x?', 'Tambahkan 4 pada kedua sisi sehingga 5x sama dengan 85. Nilai x adalah 17.', 3, 17, null),
      (48, 'TIU', 'Berapakah tiga per lima dari 250?', '250 dibagi 5 adalah 50. Tiga bagian bernilai 150.', 4, 150, null),
      (49, 'TIU', 'Sebuah bidang berbentuk persegi panjang memiliki panjang 15 meter dan lebar 8 meter. Berapa luasnya?', 'Luas persegi panjang adalah panjang dikali lebar, yaitu 15 kali 8 sama dengan 120 meter persegi.', 1, 120, null),
      (50, 'TIU', 'Sebuah persegi memiliki panjang sisi 13 sentimeter. Berapa kelilingnya?', 'Keliling persegi adalah empat kali panjang sisi, yaitu 52 sentimeter.', 5, 52, null),
      (51, 'TIU', 'Modal 2.000 rupiah menghasilkan bunga sederhana 5 persen per tahun selama dua tahun. Berapa besar bunganya?', 'Bunga sederhana adalah modal dikali suku bunga dikali waktu: 2.000 kali 0,05 kali 2 sama dengan 200.', 3, 200, null),
      (52, 'TIU', 'Sebuah lintasan memiliki panjang 3,5 kilometer. Berapa panjangnya dalam meter?', 'Satu kilometer sama dengan 1.000 meter. Jadi 3,5 kilometer sama dengan 3.500 meter.', 2, 3500, null),
      (53, 'TIU', 'Tentukan angka berikutnya pada pola 2, 4, 8, 16, ...', 'Setiap suku dikali dua. Angka berikutnya adalah 32.', 4, 32, null),
      (54, 'TIU', 'Rasio 120 banding 180 disederhanakan dengan membagi kedua nilai oleh faktor persekutuan terbesarnya. Berapakah faktor tersebut?', 'Faktor persekutuan terbesar dari 120 dan 180 adalah 60.', 1, 60, null),
      (55, 'TIU', 'Tujuh pekerja menyelesaikan pekerjaan dalam 12 hari. Dengan kecepatan sama, berapa hari yang diperlukan empat pekerja?', 'Total pekerjaan setara 7 kali 12 atau 84 hari-kerja. Dibagi 4 pekerja menghasilkan 21 hari.', 5, 21, null),
      (56, 'TIU', 'Dari 60 peserta, 45 orang lulus tes. Berapa persentase peserta yang lulus?', '45 dibagi 60 sama dengan 0,75 atau 75 persen.', 3, 75, null),
      (57, 'TIU', 'Lima apel berharga 15 ribu rupiah. Berapa harga 12 apel jika harga setiap apel sama?', 'Harga satu apel 3 ribu rupiah. Dua belas apel berharga 36 ribu rupiah.', 2, 36, null),
      (58, 'TIU', 'Jika x dibagi 4 lalu ditambah 8 menghasilkan 20, berapakah nilai x?', 'Kurangi 20 dengan 8 lalu kalikan hasilnya dengan 4. Nilai x adalah 48.', 4, 48, null),
      (59, 'TIU', 'Berapa menit dalam 2 jam 45 menit?', 'Dua jam adalah 120 menit. Ditambah 45 menit menjadi 165 menit.', 1, 165, null),
      (60, 'TIU', 'Delapan kotak berisi total 96 barang dengan jumlah sama. Berapa barang yang diperlukan untuk mengisi 14 kotak?', 'Setiap kotak berisi 12 barang. Empat belas kotak memerlukan 168 barang.', 5, 168, null),
      (61, 'TIU', 'Harga beli suatu barang 240 ribu rupiah dan harga jualnya 300 ribu rupiah. Berapa persentase keuntungan terhadap harga beli?', 'Keuntungan 60 ribu rupiah. Persentasenya 60 dibagi 240 dikali 100, yaitu 25 persen.', 3, 25, null),
      (62, 'TIU', 'Berapakah tiga per empat dari 64?', '64 dibagi 4 adalah 16. Tiga bagian bernilai 48.', 2, 48, null),
      (63, 'TIU', 'Tentukan angka berikutnya pada pola 5, 9, 17, 33, 65, ...', 'Setiap suku dikali dua lalu dikurangi satu. Angka berikutnya adalah 129.', 4, 129, null),
      (64, 'TIU', 'Jika 4x ditambah 12 sama dengan 96, berapakah nilai x?', 'Kurangi 96 dengan 12 lalu bagi 84 dengan 4. Nilai x adalah 21.', 1, 21, null),
      (65, 'TIU', 'Sebuah kereta menempuh jarak 270 kilometer dalam tiga jam. Berapa kecepatan rata-ratanya?', 'Kecepatan rata-rata adalah jarak dibagi waktu, yaitu 90 kilometer per jam.', 5, 90, null),
      (66, 'TIU', 'Sebuah pekerjaan terdiri dari 250 tugas. Jika 40 persen sudah selesai, berapa tugas yang belum selesai?', 'Yang belum selesai adalah 60 persen dari 250, yaitu 150 tugas.', 3, 150, null),
      (67, 'TIU', 'Sebuah segitiga memiliki alas 18 sentimeter dan tinggi 20 sentimeter. Berapa luasnya?', 'Luas segitiga adalah setengah kali alas kali tinggi, yaitu 180 sentimeter persegi.', 2, 180, null),
      (68, 'TKP', 'Warga belum memahami persyaratan layanan dan antrean sedang ramai. Apa langkah terbaik yang Anda lakukan?', 'Pelayanan yang baik menjelaskan informasi dengan ramah sambil tetap menjaga prosedur dan ketertiban antrean.', 3, null, 1),
      (69, 'TKP', 'Rekan meminta Anda mengubah tanggal pada dokumen agar keterlambatan tidak diketahui. Apa yang sebaiknya dilakukan?', 'Integritas menuntut penolakan terhadap perubahan yang tidak benar dan penggunaan jalur pelaporan yang sesuai.', 1, null, 2),
      (70, 'TKP', 'Kantor mulai memakai aplikasi layanan baru sementara sebagian prosedurnya belum Anda pahami. Apa tindakan terbaik?', 'Pastikan perubahan dipahami, pelajari prosedur, dan sesuaikan pekerjaan sambil memberi informasi kepada pihak terkait.', 4, null, 4),
      (71, 'TKP', 'Seseorang memberi hadiah setelah Anda membantu memproses permohonannya. Bagaimana Anda bersikap?', 'Tolak pemberian yang dapat menimbulkan konflik kepentingan dan ikuti ketentuan pelaporan yang berlaku.', 2, null, 2),
      (72, 'TKP', 'Tenggat tim semakin dekat dan seorang rekan terlihat tertinggal dari pembagian tugas. Apa yang Anda lakukan?', 'Koordinasi terbuka dan bantuan yang disepakati membantu tim menyelesaikan pekerjaan secara bertanggung jawab.', 5, null, 3),
      (73, 'TKP', 'Seorang warga lanjut usia kesulitan menggunakan fasilitas layanan mandiri. Apa respons terbaik?', 'Bantu warga memahami fasilitas dengan sabar dan sesuai prosedur tanpa mengabaikan warga lain.', 3, null, 1),
      (74, 'TKP', 'Anda melihat data pribadi warga dibagikan ke grup percakapan yang tidak berwenang. Apa langkah terbaik?', 'Lindungi kerahasiaan data, hentikan penyebaran melalui jalur yang tepat, dan laporkan insiden sesuai prosedur.', 1, null, 2),
      (75, 'TKP', 'Anda menemukan proses kerja yang berulang kali menyebabkan antrean menumpuk. Apa yang sebaiknya dilakukan?', 'Cari penyebab berdasarkan fakta dan usulkan perbaikan yang berada dalam kewenangan serta dapat dievaluasi.', 4, null, 5),
      (76, 'TKP', 'Warga menyampaikan keluhan dengan nada tinggi karena layanan terlambat. Bagaimana Anda merespons?', 'Dengarkan keluhan dengan tenang, jelaskan kondisi secara jujur, dan bantu mencari solusi layanan.', 2, null, 1),
      (77, 'TKP', 'Pekerjaan prioritas berubah karena kebutuhan darurat masyarakat. Apa tindakan yang tepat?', 'Konfirmasi prioritas baru, atur ulang pekerjaan, dan sampaikan dampaknya kepada pihak yang berkepentingan.', 5, null, 4),
      (78, 'TKP', 'Rekan satu tim beberapa kali melakukan kesalahan input yang berdampak pada pekerjaan bersama. Apa yang Anda lakukan?', 'Bicarakan kesalahan secara profesional, bantu memeriksa proses, dan sepakati langkah pencegahan bersama.', 3, null, 3),
      (79, 'TKP', 'Anda mengetahui fasilitas umum yang sering rusak karena cara penggunaannya kurang dipahami. Apa langkah terbaik?', 'Periksa penyebab dan usulkan petunjuk atau perbaikan yang sesuai kewenangan, lalu pantau hasilnya.', 1, null, 5),
      (80, 'TKP', 'Dua anggota tim berbeda pendapat tentang pembagian pekerjaan. Bagaimana Anda membantu?', 'Bantu tim memperjelas target dan kapasitas, lalu sepakati pembagian tugas serta tindak lanjut bersama.', 4, null, 3),
      (81, 'TKP', 'Penyedia barang menawarkan keuntungan pribadi agar proses pemeriksaan dipercepat. Apa sikap Anda?', 'Tolak keuntungan pribadi, tetap lakukan pemeriksaan sesuai aturan, dan dokumentasikan kejadian melalui saluran resmi.', 2, null, 2),
      (82, 'TKP', 'Warga kesulitan memahami aplikasi antrean digital yang baru diterapkan. Apa tindakan yang paling tepat?', 'Berikan panduan sederhana dan pastikan warga mendapat akses layanan tanpa melanggar urutan.', 5, null, 1),
      (83, 'TKP', 'Anggota baru bergabung ketika pekerjaan tim sedang padat. Bagaimana Anda membantu?', 'Jelaskan peran dan alur kerja, sepakati tugas yang dapat ditangani, dan tetap berkoordinasi.', 3, null, 3),
      (84, 'TKP', 'Anda mendapat tugas mendesak saat beberapa tugas lain hampir jatuh tempo. Apa yang dilakukan?', 'Tinjau urgensi dan tenggat, klarifikasi prioritas, lalu komunikasikan rencana penyesuaian.', 1, null, 4),
      (85, 'TKP', 'Dua sumber data memberikan informasi yang berbeda untuk laporan penting. Apa langkah terbaik?', 'Verifikasi sumber, telusuri penyebab perbedaan, dan sampaikan hasil beserta batasan datanya.', 4, null, 5),
      (86, 'TKP', 'Seorang kenalan meminta didahulukan dalam antrean tanpa alasan kedaruratan. Bagaimana Anda bertindak?', 'Jelaskan aturan dengan sopan dan terapkan urutan layanan yang adil kepada seluruh warga.', 2, null, 2),
      (87, 'TKP', 'Seorang rekan tidak dapat hadir sementara tugas layanan tetap harus berjalan. Apa respons terbaik?', 'Koordinasikan pembagian ulang tugas secara terbuka dan pastikan penanggung jawab serta progres diketahui tim.', 5, null, 3),
      (88, 'TKP', 'Anda menyadari informasi yang keliru sudah terunggah pada kanal resmi instansi. Apa yang sebaiknya dilakukan?', 'Periksa fakta, koreksi informasi melalui prosedur publikasi, dan beri tahu pihak yang bertanggung jawab.', 3, null, 5),
      (89, 'TKP', 'Warga menanyakan layanan yang berada di luar kewenangan unit Anda. Apa tindakan terbaik?', 'Jelaskan batas kewenangan dan arahkan ke unit yang tepat, serta pastikan informasi rujukannya benar.', 1, null, 1),
      (90, 'TKP', 'Instansi menerapkan aturan kerja baru yang mengubah alur penyelesaian tugas. Apa yang Anda lakukan?', 'Pelajari perubahan, klarifikasi bagian yang belum jelas, dan sesuaikan alur kerja setelah dipastikan.', 4, null, 4),
      (91, 'TKP', 'Rekan merasa tersinggung saat menerima masukan terkait hasil kerja. Bagaimana Anda menyikapinya?', 'Sampaikan masukan dengan menghargai rekan, dengarkan tanggapannya, lalu sepakati perbaikan dan tindak lanjut.', 2, null, 3),
      (92, 'TKP', 'Anda menemukan dokumen rahasia tertinggal di ruang yang dapat diakses umum. Apa langkah terbaik?', 'Amankan dokumen dan serahkan kepada pihak berwenang sesuai prosedur tanpa menyebarkan isinya.', 5, null, 2),
      (93, 'TKP', 'Beberapa tugas penting memiliki tenggat yang berdekatan dan kapasitas Anda terbatas. Apa yang dilakukan?', 'Petakan urgensi, konfirmasi prioritas kepada atasan, dan sampaikan jadwal realistis kepada pihak terkait.', 3, null, 4),
      (94, 'TKP', 'Warga mengusulkan perubahan sederhana yang dapat memperjelas informasi layanan. Apa respons terbaik?', 'Tinjau usulan dan bukti kebutuhannya, lalu ajukan perbaikan melalui mekanisme yang tersedia.', 1, null, 5),
      (95, 'TKP', 'Rekan meminta kata sandi akun kerja Anda agar ia dapat menyelesaikan tugas lebih cepat. Apa tindakan yang tepat?', 'Jaga kerahasiaan akses dan bantu mencari cara resmi agar rekan memperoleh kewenangan yang diperlukan.', 4, null, 2),
      (96, 'TKP', 'Sistem layanan sedang tidak dapat digunakan sementara warga terus datang. Apa yang Anda lakukan?', 'Jelaskan kondisi dengan tenang, gunakan prosedur alternatif yang sah, dan berikan perkiraan tindak lanjut.', 2, null, 1),
      (97, 'TKP', 'Ketentuan baru diumumkan ketika pekerjaan sedang berlangsung dan belum semua tim memahaminya. Apa langkah Anda?', 'Pastikan isi ketentuan dan dampaknya, susun ulang langkah kerja, lalu komunikasikan perubahan kepada tim.', 5, null, 4),
      (98, 'TKP', 'Dua unit memiliki prioritas berbeda dalam proyek bersama. Bagaimana Anda membantu penyelesaian?', 'Samakan kembali tujuan, dengarkan kebutuhan tiap unit, dan sepakati pembagian peran serta jadwal bersama.', 3, null, 3),
      (99, 'TKP', 'Warga yang membutuhkan layanan kurang fasih berbahasa Indonesia. Apa respons yang tepat?', 'Gunakan bahasa yang mudah dipahami atau bantuan resmi yang tersedia sambil memastikan informasi tetap akurat.', 1, null, 1),
      (100, 'TKP', 'Anda melihat ketidaksesuaian pada catatan pengadaan yang perlu segera ditindaklanjuti. Apa yang dilakukan?', 'Periksa dokumen pendukung, catat temuan secara objektif, dan sampaikan melalui jalur pengawasan yang berlaku.', 4, null, 2),
      (101, 'TKP', 'Sumber daya tim terbatas sementara beberapa kebutuhan warga sama-sama mendesak. Apa langkah terbaik?', 'Bandingkan urgensi dan dampak berdasarkan kriteria yang transparan, lalu usulkan penggunaan sumber daya secara terukur.', 2, null, 5),
      (102, 'TKP', 'Atasan menyampaikan kritik terhadap hasil kerja yang Anda susun. Bagaimana Anda merespons?', 'Minta contoh bagian yang perlu diperbaiki, catat masukan, dan sepakati waktu untuk menyampaikan revisi.', 5, null, 3),
      (103, 'TKP', 'Seorang warga tiba-tiba jatuh sakit di area pelayanan yang ramai. Apa tindakan Anda?', 'Utamakan keselamatan, panggil bantuan yang sesuai, dan tetap berkoordinasi agar pelayanan lain tertangani.', 3, null, 1),
      (104, 'TKP', 'Pekerjaan lintas unit mengalami duplikasi karena batas tanggung jawab belum jelas. Apa yang Anda lakukan?', 'Koordinasikan pembagian peran, sepakati satu sumber informasi, dan bagikan pembaruan kepada unit terkait.', 1, null, 3),
      (105, 'TKP', 'Permohonan warga belum lengkap tetapi warga tidak memahami bagian yang kurang. Apa respons terbaik?', 'Tunjukkan kekurangan secara spesifik, jelaskan cara melengkapinya, dan pastikan warga mengetahui langkah berikutnya.', 4, null, 1),
      (106, 'TKP', 'Anda menemukan banyak catatan ganda yang membuat laporan tidak akurat. Apa langkah yang tepat?', 'Validasi data, perbaiki duplikasi dengan jejak perubahan, lalu usulkan pemeriksaan agar masalah tidak berulang.', 2, null, 5),
      (107, 'TKP', 'Jadwal kegiatan perlu berubah karena sebagian besar warga hanya dapat hadir pada waktu lain. Apa yang Anda lakukan?', 'Periksa kendala dan dampak perubahan, koordinasikan jadwal baru, lalu sampaikan informasi kepada seluruh pihak.', 5, null, 4),
      (108, 'TKP', 'Anggota tim merasa pembagian tugas tidak seimbang. Bagaimana Anda menyikapinya?', 'Tinjau beban dan tanggung jawab secara terbuka, lalu sepakati pembagian yang adil sesuai kapasitas dan target.', 3, null, 3),
      (109, 'TKP', 'Tim berhasil menyelesaikan pekerjaan besar, tetapi kontribusi beberapa anggota belum disebutkan. Apa yang Anda lakukan?', 'Sampaikan apresiasi secara proporsional dan pastikan kontribusi tiap anggota diakui dengan wajar.', 1, null, 3),
      (110, 'TKP', 'Tim menerima kebijakan baru yang menimbulkan banyak pertanyaan dalam pelaksanaan. Apa langkah terbaik?', 'Pelajari sumber kebijakan, kumpulkan pertanyaan tim, klarifikasi melalui jalur resmi, lalu bagikan panduan yang terverifikasi.', 4, null, 4)
    ) as seed(question_no, category_code, prompt, explanation, correct_choice, answer_value, option_set)
  loop
    insert into public.questions (id, category_code, prompt, explanation, difficulty, is_published)
    values (
      ('20000000-0000-4000-8000-' || lpad(question_seed.question_no::text, 12, '0'))::uuid,
      question_seed.category_code,
      question_seed.prompt,
      question_seed.explanation,
      case when question_seed.category_code = 'TKP' then 'medium' else 'easy' end,
      true
    )
    on conflict (id) do nothing;

    if question_seed.category_code = 'TWK' then
      choices := array[
        'Ketuhanan Yang Maha Esa',
        'Kemanusiaan yang Adil dan Beradab',
        'Persatuan Indonesia',
        'Kerakyatan yang Dipimpin oleh Hikmat Kebijaksanaan dalam Permusyawaratan/Perwakilan',
        'Keadilan Sosial bagi Seluruh Rakyat Indonesia'
      ];
    elsif question_seed.category_code = 'TKP' then
      case question_seed.option_set
        when 1 then choices := array[
          'Memahami kebutuhan warga, menjelaskan langkah dengan ramah, dan membantu sesuai prosedur.',
          'Memberi arahan singkat dan memastikan warga mengetahui kanal bantuan yang benar.',
          'Meneruskan warga kepada petugas lain tanpa memastikan kebutuhan dan tindak lanjut.',
          'Meminta warga kembali lain waktu tanpa mencari solusi yang tersedia.',
          'Mengabaikan pertanyaan agar pekerjaan sendiri cepat selesai.'
        ];
        when 2 then choices := array[
          'Menolak permintaan yang melanggar aturan, menjelaskan alasannya, dan melapor melalui jalur yang tepat.',
          'Menunda keputusan dan meminta klarifikasi atasan sebelum mengambil tindakan.',
          'Membiarkan permintaan diproses tanpa dokumentasi karena diminta pihak berpengaruh.',
          'Menyetujui sebagian permintaan sebagai balas budi.',
          'Menerima pemberian atau mengubah catatan demi kepentingan pribadi.'
        ];
        when 3 then choices := array[
          'Mengklarifikasi pembagian tugas, menawarkan bantuan, dan menyepakati pembaruan progres bersama.',
          'Menyelesaikan bagian yang mampu dibantu dan memberi tahu koordinator tentang risiko.',
          'Fokus pada tugas sendiri dan menunggu rekan meminta bantuan.',
          'Membiarkan tugas tertunda karena menganggap itu tanggung jawab orang lain.',
          'Menyalahkan rekan di depan tim tanpa mencari fakta.'
        ];
        when 4 then choices := array[
          'Memastikan perubahan prioritas, menyusun ulang pekerjaan, lalu memberi tahu pihak terdampak.',
          'Menyesuaikan pekerjaan yang paling mendesak dan meminta konfirmasi untuk hal yang belum jelas.',
          'Tetap memakai rencana awal tanpa mengecek perubahan kebutuhan.',
          'Menunda pekerjaan sampai ada instruksi berulang.',
          'Menolak perubahan karena merasa cara lama lebih nyaman.'
        ];
        when 5 then choices := array[
          'Memeriksa fakta, mengusulkan solusi sesuai kewenangan, melaksanakan, dan mengevaluasi hasil.',
          'Menyiapkan pilihan solusi dan meminta persetujuan sebelum menerapkan perubahan.',
          'Melaporkan masalah beserta informasi yang tersedia, tetapi belum mengusulkan tindak lanjut.',
          'Menerapkan solusi sendiri tanpa memeriksa dampak atau prosedur.',
          'Membiarkan masalah karena belum diminta secara langsung.'
        ];
      end case;
    end if;

    for option_number in 1..5 loop
      if question_seed.category_code = 'TWK' then
        option_body := choices[option_number];
        option_score := case when option_number = question_seed.correct_choice then 5 else 0 end;
      elsif question_seed.category_code = 'TIU' then
        option_body := (question_seed.answer_value + ((option_number - question_seed.correct_choice) * 2))::text;
        option_score := case when option_number = question_seed.correct_choice then 5 else 0 end;
      else
        option_rank := mod(option_number - question_seed.correct_choice + 5, 5) + 1;
        option_body := choices[option_rank];
        option_score := 6 - option_rank;
      end if;

      option_id := (
        '30000000-0000-4000-8000-' ||
        lpad((question_seed.question_no * 100 + option_number)::text, 12, '0')
      )::uuid;

      insert into public.question_options (id, question_id, option_label, body, score)
      values (
        option_id,
        ('20000000-0000-4000-8000-' || lpad(question_seed.question_no::text, 12, '0'))::uuid,
        chr(64 + option_number),
        option_body,
        option_score
      )
      on conflict (question_id, option_label) do nothing;
    end loop;

    correct_option_id := (
      '30000000-0000-4000-8000-' ||
      lpad((question_seed.question_no * 100 + question_seed.correct_choice)::text, 12, '0')
    )::uuid;

    insert into public.question_answer_keys (question_id, correct_option_id)
    values (
      ('20000000-0000-4000-8000-' || lpad(question_seed.question_no::text, 12, '0'))::uuid,
      correct_option_id
    )
    on conflict (question_id) do update
    set correct_option_id = excluded.correct_option_id;
  end loop;
end;
$seed$;

insert into public.package_categories (package_id, category_code, question_count)
values
  ('10000000-0000-4000-8000-000000000001', 'TWK', 2),
  ('10000000-0000-4000-8000-000000000001', 'TIU', 2),
  ('10000000-0000-4000-8000-000000000001', 'TKP', 2),
  ('10000000-0000-4000-8000-000000000002', 'TWK', 2),
  ('10000000-0000-4000-8000-000000000002', 'TIU', 2),
  ('10000000-0000-4000-8000-000000000002', 'TKP', 2),
  ('10000000-0000-4000-8000-000000000003', 'TWK', 30),
  ('10000000-0000-4000-8000-000000000003', 'TIU', 35),
  ('10000000-0000-4000-8000-000000000003', 'TKP', 45)
on conflict (package_id, category_code) do update
set question_count = excluded.question_count;

insert into public.package_questions (package_id, question_id, position)
values
  ('10000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000001', 1),
  ('10000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000002', 2),
  ('10000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000003', 3),
  ('10000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000004', 4),
  ('10000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000005', 5),
  ('10000000-0000-4000-8000-000000000001', '20000000-0000-4000-8000-000000000006', 6),
  ('10000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000001', 1),
  ('10000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000002', 2),
  ('10000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000003', 3),
  ('10000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000004', 4),
  ('10000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000005', 5),
  ('10000000-0000-4000-8000-000000000002', '20000000-0000-4000-8000-000000000006', 6)
on conflict do nothing;

insert into public.package_questions (package_id, question_id, position)
select
  '10000000-0000-4000-8000-000000000003'::uuid,
  ('20000000-0000-4000-8000-' || lpad(question_no::text, 12, '0'))::uuid,
  question_no
from generate_series(1, 110) as series(question_no)
on conflict do nothing;

create table if not exists public.exam_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id text not null references public.profiles(user_id) on delete cascade,
  owner_email text,
  package_id uuid references public.exam_packages(id) on delete set null,
  status text not null default 'in_progress'
    check (status in ('in_progress', 'completed', 'abandoned')),
  started_at timestamptz not null default now(),
  time_limit_seconds integer not null default 0 check (time_limit_seconds >= 0),
  completed_at timestamptz,
  duration_seconds integer check (duration_seconds is null or duration_seconds >= 0),
  total_score numeric(8, 2),
  category_scores jsonb not null default '{}'::jsonb
    check (jsonb_typeof(category_scores) = 'object'),
  violation_count integer not null default 0 check (violation_count >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check ((status = 'completed') = (completed_at is not null))
);

alter table public.exam_attempts
  add column if not exists time_limit_seconds integer not null default 0;
alter table public.exam_attempts
  add column if not exists owner_email text;

update public.exam_attempts a
set owner_email = lower(trim(p.email))
from public.profiles p
where a.user_id = p.user_id
  and p.email is not null
  and trim(p.email) <> ''
  and a.owner_email is distinct from lower(trim(p.email));

create index if not exists exam_attempts_owner_email_started_at_idx
  on public.exam_attempts (owner_email, started_at desc);

update public.exam_attempts a
set time_limit_seconds = p.duration_seconds
from public.exam_packages p
where a.package_id = p.id and a.time_limit_seconds = 0;

create table if not exists public.exam_answers (
  id uuid primary key default gen_random_uuid(),
  attempt_id uuid not null references public.exam_attempts(id) on delete cascade,
  owner_email text,
  question_id uuid not null references public.questions(id) on delete restrict,
  selected_option_id uuid,
  is_marked boolean not null default false,
  answered_at timestamptz,
  updated_at timestamptz not null default now(),
  unique (attempt_id, question_id),
  constraint exam_answers_option_fk
    foreign key (question_id, selected_option_id)
    references public.question_options(question_id, id)
);

alter table public.exam_answers
  add column if not exists owner_email text;

update public.exam_answers answer
set owner_email = attempt.owner_email
from public.exam_attempts attempt
where answer.attempt_id = attempt.id
  and answer.owner_email is distinct from attempt.owner_email;

create index if not exists exam_answers_owner_email_attempt_id_idx
  on public.exam_answers (owner_email, attempt_id);

create or replace function public.start_exam_attempt(p_package_id uuid)
returns uuid
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
    current_uid text := auth.jwt() ->> 'sub';
    new_attempt_id uuid;
begin
    if current_uid is null then
      raise exception 'Authentication required';
    end if;
    if not exists (select 1 from public.profiles where user_id = current_uid) then
      raise exception 'Profile not found';
    end if;
    if not exists (
      select 1 from public.exam_packages
      where id = p_package_id and is_published
    ) then
      raise exception 'Published package not found';
    end if;

    insert into public.exam_attempts (user_id, package_id, time_limit_seconds)
    select current_uid, id, duration_seconds
    from public.exam_packages
    where id = p_package_id and is_published
    returning id into new_attempt_id;
    return new_attempt_id;
end;
$$;

create or replace function public.complete_exam_attempt(
    p_attempt_id uuid,
    p_duration_seconds integer,
    p_violation_count integer default 0
)
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
    current_uid text := auth.jwt() ->> 'sub';
    score_total numeric(8, 2);
    score_categories jsonb;
    max_duration integer;
    result jsonb;
begin
    if current_uid is null then
      raise exception 'Authentication required';
    end if;
    if not exists (
      select 1 from public.exam_attempts
      where id = p_attempt_id and user_id = current_uid and status = 'in_progress'
    ) then
      raise exception 'Active attempt not found';
    end if;
    select time_limit_seconds into max_duration
    from public.exam_attempts where id = p_attempt_id;

    select coalesce(sum(category_score), 0)::numeric(8, 2),
           coalesce(jsonb_object_agg(category_code, category_score), '{}'::jsonb)
    into score_total, score_categories
    from (
      select q.category_code, sum(o.score)::numeric(8, 2) as category_score
      from public.exam_answers a
      join public.questions q on q.id = a.question_id
      join public.question_options o
        on o.question_id = a.question_id and o.id = a.selected_option_id
      where a.attempt_id = p_attempt_id
      group by q.category_code
    ) scores;

    update public.exam_attempts
    set status = 'completed',
        completed_at = now(),
        duration_seconds = greatest(0, least(p_duration_seconds, max_duration)),
        violation_count = greatest(0, least(p_violation_count, 1000)),
        total_score = score_total,
        category_scores = score_categories
    where id = p_attempt_id
    returning jsonb_build_object(
      'id', id,
      'status', status,
      'total_score', total_score,
      'category_scores', category_scores,
      'duration_seconds', duration_seconds,
      'completed_at', completed_at
    ) into result;
    return result;
end;
$$;

create or replace function public.complete_exam_attempt_for_email(
    p_owner_email text,
    p_attempt_id uuid,
    p_duration_seconds integer,
    p_violation_count integer default 0
)
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
    score_total numeric(8, 2);
    score_categories jsonb;
    max_duration integer;
    result jsonb;
begin
    if p_owner_email is null or trim(p_owner_email) = '' then
      raise exception 'Verified email is required';
    end if;
    if not exists (
      select 1 from public.exam_attempts
      where id = p_attempt_id
        and owner_email = lower(trim(p_owner_email))
        and status = 'in_progress'
    ) then
      raise exception 'Active attempt not found';
    end if;
    select time_limit_seconds into max_duration
    from public.exam_attempts
    where id = p_attempt_id
      and owner_email = lower(trim(p_owner_email));

    select coalesce(sum(category_score), 0)::numeric(8, 2),
           coalesce(jsonb_object_agg(category_code, category_score), '{}'::jsonb)
    into score_total, score_categories
    from (
      select q.category_code, sum(o.score)::numeric(8, 2) as category_score
      from public.exam_answers a
      join public.questions q on q.id = a.question_id
      join public.question_options o
        on o.question_id = a.question_id and o.id = a.selected_option_id
      where a.attempt_id = p_attempt_id
      group by q.category_code
    ) scores;

    update public.exam_attempts
    set status = 'completed',
        completed_at = now(),
        duration_seconds = greatest(0, least(p_duration_seconds, max_duration)),
        violation_count = greatest(0, least(p_violation_count, 1000)),
        total_score = score_total,
        category_scores = score_categories
    where id = p_attempt_id
      and owner_email = lower(trim(p_owner_email))
      and status = 'in_progress'
    returning jsonb_build_object(
      'id', id,
      'status', status,
      'total_score', total_score,
      'category_scores', category_scores,
      'duration_seconds', duration_seconds,
      'completed_at', completed_at
    ) into result;
    return result;
end;
$$;

create or replace function public.get_attempt_result(p_attempt_id uuid)
returns jsonb
language plpgsql
stable
security definer
set search_path = public, pg_temp
as $$
declare
    result jsonb;
begin
    select jsonb_build_object(
      'id', a.id,
      'status', a.status,
      'total_score', a.total_score,
      'category_scores', a.category_scores,
      'duration_seconds', a.duration_seconds,
      'violation_count', a.violation_count,
      'answered_count', (
        select count(*) from public.exam_answers ea
        where ea.attempt_id = a.id and ea.selected_option_id is not null
      ),
      'question_count', (
        select count(*) from public.package_questions pq
        where pq.package_id = a.package_id
      ),
      'started_at', a.started_at,
      'completed_at', a.completed_at,
      'package_title', p.title
    ) into result
    from public.exam_attempts a
    left join public.exam_packages p on p.id = a.package_id
    where a.id = p_attempt_id
      and a.user_id = (auth.jwt() ->> 'sub')
      and a.status = 'completed';

    if result is null then
      raise exception 'Completed attempt not found';
    end if;
    return result;
end;
$$;

create or replace function public.get_attempt_review(p_attempt_id uuid)
returns jsonb
language plpgsql
stable
security definer
set search_path = public, pg_temp
as $$
declare
    result jsonb;
begin
    if not exists (
      select 1 from public.exam_attempts
      where id = p_attempt_id
        and user_id = (auth.jwt() ->> 'sub')
        and status = 'completed'
    ) then
      raise exception 'Completed attempt not found';
    end if;

    select coalesce(jsonb_agg(jsonb_build_object(
      'question_id', q.id,
      'position', pq.position,
      'category_code', q.category_code,
      'prompt', q.prompt,
      'explanation', q.explanation,
      'selected_option_id', a.selected_option_id,
      'options', (
        select jsonb_agg(jsonb_build_object(
          'id', o.id,
          'label', o.option_label,
          'body', o.body,
          'is_correct', (k.correct_option_id = o.id)
        ) order by o.option_label)
        from public.question_options o
        left join public.question_answer_keys k
          on k.question_id = o.question_id
        where o.question_id = q.id
      )
    ) order by pq.position), '[]'::jsonb)
    into result
    from public.package_questions pq
    join public.questions q on q.id = pq.question_id
    left join public.exam_answers a
      on a.attempt_id = p_attempt_id and a.question_id = q.id
    where pq.package_id = (
      select package_id from public.exam_attempts where id = p_attempt_id
    );
    return result;
end;
$$;

create or replace function public.get_leaderboard(p_limit integer default 100)
returns table (
    place bigint,
    user_id text,
    display_name text,
    total_score numeric,
    completed_at timestamptz,
    duration_seconds integer
)
language sql
stable
security definer
set search_path = public, pg_temp
as $$
    with best_attempts as (
      select distinct on (a.user_id)
             a.user_id, a.total_score, a.completed_at, a.duration_seconds
      from public.exam_attempts a
      where a.status = 'completed' and a.total_score is not null
      order by a.user_id, a.total_score desc, a.completed_at asc
    )
    select row_number() over (order by b.total_score desc, b.completed_at asc) as place,
           b.user_id,
           coalesce(nullif(trim(p.display_name), ''), nullif(split_part(p.email, '@', 1), ''), 'Peserta') as display_name,
           b.total_score,
           b.completed_at,
           b.duration_seconds
    from best_attempts b
    join public.profiles p on p.user_id = b.user_id
    order by b.total_score desc, b.completed_at asc
    limit greatest(1, least(p_limit, 100));
$$;

create table if not exists public.study_materials (
  id text primary key,
  category_code text not null references public.exam_categories(code),
  title text not null,
  subtitle text not null default '',
  read_time_minutes integer not null default 1 check (read_time_minutes > 0),
  cover_image_url text,
  content_html text not null default '',
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.study_materials
  add column if not exists cover_image_url text,
  add column if not exists content_html text not null default '';

insert into public.study_materials
  (id, category_code, title, subtitle, read_time_minutes, content_html, is_published)
values
  (
    'sample-library-twk-pancasila',
    'TWK',
    'Mengenal Pancasila dalam Kehidupan Berbangsa',
    'Contoh materi untuk mengisi perpustakaan',
    7,
    $material$
      <h2>Ringkasan</h2>
      <p>Pancasila menjadi dasar negara sekaligus pedoman nilai dalam kehidupan bersama. Dalam soal TWK, pahami makna setiap sila dan cara menerapkannya pada situasi sehari-hari.</p>
      <h3>Lima sila dan contoh penerapan</h3>
      <ol>
        <li><strong>Ketuhanan Yang Maha Esa:</strong> menghormati kebebasan beribadah dan menjaga toleransi.</li>
        <li><strong>Kemanusiaan yang Adil dan Beradab:</strong> memperlakukan setiap orang dengan bermartabat dan menolak perundungan.</li>
        <li><strong>Persatuan Indonesia:</strong> mengutamakan kepentingan bersama serta menghargai keberagaman.</li>
        <li><strong>Kerakyatan yang Dipimpin oleh Hikmat Kebijaksanaan:</strong> menyelesaikan perbedaan melalui musyawarah.</li>
        <li><strong>Keadilan Sosial bagi Seluruh Rakyat Indonesia:</strong> bersikap adil dan mendukung kesempatan yang setara.</li>
      </ol>
      <h3>Tips menjawab soal</h3>
      <p>Perhatikan nilai utama dalam kasus. Pilih tindakan yang menghargai hak orang lain, mengutamakan kepentingan umum, dan dilakukan secara bertanggung jawab.</p>
    $material$,
    true
  ),
  (
    'sample-library-tiu-numerik',
    'TIU',
    'Dasar Penalaran Numerik',
    'Contoh materi untuk mengisi perpustakaan',
    8,
    $material$
      <h2>Mulai dari informasi yang diketahui</h2>
      <p>Soal numerik menguji ketepatan membaca hubungan antarangka. Catat besaran, satuan, dan operasi yang diperlukan sebelum menghitung.</p>
      <h3>Persentase</h3>
      <p>Persentase berarti bagian per seratus. Untuk mencari 15 persen dari 240, hitung 0,15 dikali 240 sehingga hasilnya 36.</p>
      <h3>Perbandingan</h3>
      <p>Jika perbandingan dua nilai adalah 2 banding 3 dan jumlahnya 50, jumlah bagian adalah 5. Satu bagian bernilai 10, sehingga kedua nilai adalah 20 dan 30.</p>
      <h3>Pola bilangan</h3>
      <p>Bandingkan selisih atau rasio antarangka berurutan. Contoh 4, 7, 10, 13 memiliki selisih tetap 3, sehingga angka berikutnya adalah 16.</p>
      <h3>Strategi cepat</h3>
      <ul>
        <li>Ubah informasi soal menjadi persamaan sederhana.</li>
        <li>Periksa kembali satuan dan tanda operasi.</li>
        <li>Gunakan perkiraan untuk mendeteksi hasil yang tidak masuk akal.</li>
      </ul>
    $material$,
    true
  ),
  (
    'sample-library-tkp-pelayanan',
    'TKP',
    'Pelayanan Publik yang Berintegritas',
    'Contoh materi untuk mengisi perpustakaan',
    7,
    $material$
      <h2>Prinsip pelayanan</h2>
      <p>Pelayanan publik yang baik berorientasi pada kebutuhan masyarakat, dilaksanakan secara adil, dan mengikuti aturan yang berlaku. Integritas berarti tetap jujur dan konsisten meskipun menghadapi tekanan.</p>
      <h3>Sikap yang perlu dikembangkan</h3>
      <ul>
        <li>Mendengarkan kebutuhan warga dengan sopan dan tidak menghakimi.</li>
        <li>Memberikan informasi yang jelas, akurat, dan mudah dipahami.</li>
        <li>Melayani secara setara tanpa membeda-bedakan latar belakang.</li>
        <li>Menjaga kerahasiaan data dan menolak pemberian yang melanggar aturan.</li>
        <li>Mencari solusi sesuai prosedur dan meneruskan masalah bila berada di luar kewenangan.</li>
      </ul>
      <h3>Contoh situasi</h3>
      <p>Jika antrean sedang ramai dan seorang warga belum memahami persyaratan, jelaskan langkah yang dibutuhkan dengan tenang. Jangan memotong antrean secara tidak adil; bantu warga menemukan kanal bantuan yang tepat.</p>
      <blockquote><p>Pilih tindakan yang membantu masyarakat tanpa mengabaikan aturan, keadilan, dan tanggung jawab.</p></blockquote>
    $material$,
    true
  )
on conflict (id) do nothing;

comment on column public.study_materials.content_html is
  'HTML body for the material. Sanitize allowed tags before rendering in the browser.';
comment on column public.study_materials.cover_image_url is
  'Image URL, preferably a Supabase Storage public or signed URL.';

create table if not exists public.study_progress (
  user_id text not null references public.profiles(user_id) on delete cascade,
  owner_email text,
  material_id text not null references public.study_materials(id) on delete cascade,
  last_page integer not null default 0 check (last_page >= 0),
  completed_at timestamptz,
  updated_at timestamptz not null default now(),
  primary key (user_id, material_id)
);

alter table public.study_progress
  add column if not exists owner_email text;

update public.study_progress progress
set owner_email = lower(trim(profile.email))
from public.profiles profile
where progress.user_id = profile.user_id
  and profile.email is not null
  and trim(profile.email) <> ''
  and progress.owner_email is distinct from lower(trim(profile.email));

create index if not exists study_progress_owner_email_idx
  on public.study_progress (owner_email, material_id);

-- Remove the demo records from earlier schema drafts without touching real content.
delete from public.exam_answers ea
using public.exam_attempts a, public.exam_packages p
where ea.attempt_id = a.id
  and a.package_id = p.id
  and p.slug = 'contoh-skd-6-soal';

delete from public.exam_answers
where question_id in (
  '00000000-0000-4000-8000-000000000101',
  '00000000-0000-4000-8000-000000000102',
  '00000000-0000-4000-8000-000000000103',
  '00000000-0000-4000-8000-000000000104',
  '00000000-0000-4000-8000-000000000105',
  '00000000-0000-4000-8000-000000000106'
);

delete from public.exam_attempts a
using public.exam_packages p
where a.package_id = p.id and p.slug = 'contoh-skd-6-soal';

delete from public.package_questions pq
using public.exam_packages p
where pq.package_id = p.id and p.slug = 'contoh-skd-6-soal';

delete from public.package_questions
where question_id in (
  '00000000-0000-4000-8000-000000000101',
  '00000000-0000-4000-8000-000000000102',
  '00000000-0000-4000-8000-000000000103',
  '00000000-0000-4000-8000-000000000104',
  '00000000-0000-4000-8000-000000000105',
  '00000000-0000-4000-8000-000000000106'
);

delete from public.package_categories pc
using public.exam_packages p
where pc.package_id = p.id and p.slug = 'contoh-skd-6-soal';

delete from public.exam_packages where slug = 'contoh-skd-6-soal';

delete from public.question_answer_keys
where question_id in (
  '00000000-0000-4000-8000-000000000101',
  '00000000-0000-4000-8000-000000000102',
  '00000000-0000-4000-8000-000000000103',
  '00000000-0000-4000-8000-000000000104',
  '00000000-0000-4000-8000-000000000105',
  '00000000-0000-4000-8000-000000000106'
);

delete from public.questions
where id in (
  '00000000-0000-4000-8000-000000000101',
  '00000000-0000-4000-8000-000000000102',
  '00000000-0000-4000-8000-000000000103',
  '00000000-0000-4000-8000-000000000104',
  '00000000-0000-4000-8000-000000000105',
  '00000000-0000-4000-8000-000000000106'
);

delete from public.study_progress
where material_id in ('demo-pancasila', 'demo-numerik', 'demo-pelayanan');
delete from public.study_materials
where id in ('demo-pancasila', 'demo-numerik', 'demo-pelayanan');

create index if not exists exam_attempts_user_started_idx
  on public.exam_attempts (user_id, started_at desc);
create index if not exists exam_attempts_completed_score_idx
  on public.exam_attempts (total_score desc)
  where status = 'completed';
create index if not exists exam_answers_attempt_idx
  on public.exam_answers (attempt_id);
create index if not exists package_questions_question_idx
  on public.package_questions (question_id);

drop trigger if exists profiles_set_updated_at on public.profiles;
create trigger profiles_set_updated_at
before update on public.profiles
for each row execute function public.set_updated_at();

drop trigger if exists exam_packages_set_updated_at on public.exam_packages;
create trigger exam_packages_set_updated_at
before update on public.exam_packages
for each row execute function public.set_updated_at();

drop trigger if exists questions_set_updated_at on public.questions;
create trigger questions_set_updated_at
before update on public.questions
for each row execute function public.set_updated_at();

drop trigger if exists exam_attempts_set_updated_at on public.exam_attempts;
create trigger exam_attempts_set_updated_at
before update on public.exam_attempts
for each row execute function public.set_updated_at();

drop trigger if exists exam_answers_set_updated_at on public.exam_answers;
create trigger exam_answers_set_updated_at
before update on public.exam_answers
for each row execute function public.set_updated_at();

drop trigger if exists study_materials_set_updated_at on public.study_materials;
create trigger study_materials_set_updated_at
before update on public.study_materials
for each row execute function public.set_updated_at();

alter table public.profiles enable row level security;
alter table public.exam_categories enable row level security;
alter table public.exam_packages enable row level security;
alter table public.package_categories enable row level security;
alter table public.questions enable row level security;
alter table public.question_options enable row level security;
alter table public.question_answer_keys enable row level security;
alter table public.package_questions enable row level security;
alter table public.exam_attempts enable row level security;
alter table public.exam_answers enable row level security;
alter table public.study_materials enable row level security;
alter table public.study_progress enable row level security;

grant usage on schema public to anon, authenticated;
grant select on public.exam_categories, public.exam_packages,
  public.package_categories,
  public.package_questions, public.study_materials to anon, authenticated;
revoke select on public.questions from public, anon, authenticated;
grant select (id, category_code, prompt, difficulty)
  on public.questions to anon, authenticated;
grant select (is_published) on public.questions to anon, authenticated;
revoke select on public.question_options from public, anon, authenticated;
grant select (id, question_id, option_label, body)
  on public.question_options to anon, authenticated;
grant select, insert, update on public.profiles to authenticated;
grant select on public.exam_attempts to authenticated;
revoke insert, update, delete on public.exam_attempts from anon, authenticated;
grant select, insert, update, delete on public.exam_answers to authenticated;
grant select, insert, update, delete on public.study_progress to authenticated;
revoke all on public.question_answer_keys from public, anon, authenticated;
revoke all on function public.start_exam_attempt(uuid) from public;
revoke all on function public.complete_exam_attempt(uuid, integer, integer) from public;
revoke all on function public.complete_exam_attempt_for_email(text, uuid, integer, integer) from public, anon, authenticated;
revoke all on function public.get_attempt_result(uuid) from public;
revoke all on function public.get_attempt_review(uuid) from public;
revoke all on function public.get_leaderboard(integer) from public;
grant execute on function public.start_exam_attempt(uuid) to authenticated;
grant execute on function public.complete_exam_attempt(uuid, integer, integer) to authenticated;
grant execute on function public.complete_exam_attempt_for_email(text, uuid, integer, integer) to service_role;
grant execute on function public.get_attempt_result(uuid) to authenticated;
grant execute on function public.get_attempt_review(uuid) to authenticated;
grant execute on function public.get_leaderboard(integer) to anon, authenticated;

drop policy if exists "Published categories are readable" on public.exam_categories;
create policy "Published categories are readable"
on public.exam_categories for select to anon, authenticated
using (true);

drop policy if exists "Published packages are readable" on public.exam_packages;
create policy "Published packages are readable"
on public.exam_packages for select to anon, authenticated
using (is_published);

drop policy if exists "Published package categories are readable" on public.package_categories;
create policy "Published package categories are readable"
on public.package_categories for select to anon, authenticated
using (exists (
  select 1 from public.exam_packages p
  where p.id = package_id and p.is_published
));

drop policy if exists "Published questions are readable" on public.questions;
create policy "Published questions are readable"
on public.questions for select to anon, authenticated
using (is_published);

drop policy if exists "Options for published questions are readable" on public.question_options;
create policy "Options for published questions are readable"
on public.question_options for select to anon, authenticated
using (exists (
  select 1 from public.questions q
  where q.id = question_id and q.is_published
));

drop policy if exists "Published package questions are readable" on public.package_questions;
create policy "Published package questions are readable"
on public.package_questions for select to anon, authenticated
using (exists (
  select 1 from public.exam_packages p
  join public.questions q on q.id = question_id
  where p.id = package_id and p.is_published and q.is_published
));

drop policy if exists "Users read own profile" on public.profiles;
create policy "Users read own profile"
on public.profiles for select to authenticated
using (user_id = (select auth.jwt() ->> 'sub'));

drop policy if exists "Users create own profile" on public.profiles;
create policy "Users create own profile"
on public.profiles for insert to authenticated
with check (user_id = (select auth.jwt() ->> 'sub'));

drop policy if exists "Users update own profile" on public.profiles;
create policy "Users update own profile"
on public.profiles for update to authenticated
using (user_id = (select auth.jwt() ->> 'sub'))
with check (user_id = (select auth.jwt() ->> 'sub'));

drop policy if exists "Users read own attempts" on public.exam_attempts;
create policy "Users read own attempts"
on public.exam_attempts for select to authenticated
using (user_id = (select auth.jwt() ->> 'sub'));

drop policy if exists "Users create own attempts" on public.exam_attempts;
drop policy if exists "Users update own attempts" on public.exam_attempts;

drop policy if exists "Users read own answers" on public.exam_answers;
create policy "Users read own answers"
on public.exam_answers for select to authenticated
using (exists (
  select 1 from public.exam_attempts a
  where a.id = attempt_id
    and a.user_id = (select auth.jwt() ->> 'sub')
));

drop policy if exists "Users create own answers" on public.exam_answers;
create policy "Users create own answers"
on public.exam_answers for insert to authenticated
with check (exists (
  select 1 from public.exam_attempts a
  where a.id = attempt_id
    and a.user_id = (select auth.jwt() ->> 'sub')
    and a.status = 'in_progress'
    and exists (
      select 1 from public.package_questions pq
      where pq.package_id = a.package_id and pq.question_id = exam_answers.question_id
    )
));

drop policy if exists "Users update own answers" on public.exam_answers;
create policy "Users update own answers"
on public.exam_answers for update to authenticated
using (exists (
  select 1 from public.exam_attempts a
  where a.id = attempt_id
    and a.user_id = (select auth.jwt() ->> 'sub')
    and a.status = 'in_progress'
    and exists (
      select 1 from public.package_questions pq
      where pq.package_id = a.package_id and pq.question_id = exam_answers.question_id
    )
))
with check (exists (
  select 1 from public.exam_attempts a
  where a.id = attempt_id
    and a.user_id = (select auth.jwt() ->> 'sub')
    and a.status = 'in_progress'
    and exists (
      select 1 from public.package_questions pq
      where pq.package_id = a.package_id and pq.question_id = exam_answers.question_id
    )
));

drop policy if exists "Users delete own answers" on public.exam_answers;
create policy "Users delete own answers"
on public.exam_answers for delete to authenticated
using (exists (
  select 1 from public.exam_attempts a
  where a.id = attempt_id
    and a.user_id = (select auth.jwt() ->> 'sub')
    and a.status = 'in_progress'
));

drop policy if exists "Published study materials are readable" on public.study_materials;
create policy "Published study materials are readable"
on public.study_materials for select to anon, authenticated
using (is_published);

drop policy if exists "Users read own study progress" on public.study_progress;
create policy "Users read own study progress"
on public.study_progress for select to authenticated
using (user_id = (select auth.jwt() ->> 'sub'));

drop policy if exists "Users create own study progress" on public.study_progress;
create policy "Users create own study progress"
on public.study_progress for insert to authenticated
with check (user_id = (select auth.jwt() ->> 'sub'));

drop policy if exists "Users update own study progress" on public.study_progress;
create policy "Users update own study progress"
on public.study_progress for update to authenticated
using (user_id = (select auth.jwt() ->> 'sub'))
with check (user_id = (select auth.jwt() ->> 'sub'));

drop policy if exists "Users delete own study progress" on public.study_progress;
create policy "Users delete own study progress"
on public.study_progress for delete to authenticated
using (user_id = (select auth.jwt() ->> 'sub'));
