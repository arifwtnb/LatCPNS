import { state } from "../state/store.js";
import { shell, stat } from "../ui/shell.js";

export function adminPage() {
  shell(`<div class="page-title"><div><h1>Ringkasan Data</h1><p>Jumlah data yang tersedia dari Supabase.</p></div></div>
    <div class="stats-grid">${stat("Profil Anda", state.dashboardStats[0], "Terbaca oleh akun")}${stat("Soal tersedia", state.dashboardStats[1], "Terpublikasi")}${stat("Paket tersedia", state.dashboardStats[2], "Terpublikasi")}${stat("Riwayat Anda", state.dashboardStats[3], "Semua status")}</div>
    <section class="panel"><p>Konten ini bersumber dari database. Pengelolaan konten memerlukan peran admin yang dikonfigurasi secara terpisah.</p></section>`, "admin");
}
