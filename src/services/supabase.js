import { createClient } from "https://esm.sh/@supabase/supabase-js@2.49.1";

export const supabase = createClient(
  "https://xcmvtjwbqhobfcmhlgax.supabase.co",
  "sb_publishable_tUAJk--UalTCUE2gKJJamg_9-gn_JPw"
);

export async function queryData(query) {
  const { data, error } = await query;
  if (error) throw error;
  return data;
}

export async function queryCount(query) {
  const { count, error } = await query;
  if (error) throw error;
  return count || 0;
}

export function supabaseErrorMessage(error) {
  return `Gagal mengakses data: ${error?.message || "kesalahan tidak diketahui"}`;
}
