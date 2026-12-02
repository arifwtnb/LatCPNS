import { auth } from "./firebase.js";
import { supabaseErrorMessage } from "./supabase.js";
import { showAuthFeedback, toast } from "../utils/dom.js";

const profileSyncs = new Map();

export async function userData(action, fields = {}) {
  const user = auth.currentUser;
  if (!user) throw new Error("Silakan masuk untuk mengakses data akun.");
  const token = await user.getIdToken();
  const response = await fetch("/api/user-data", {
    method: "POST",
    headers: {
      "Authorization": `Bearer ${token}`,
      "Content-Type": "application/json"
    },
    body: JSON.stringify({ ...fields, action })
  });
  let result;
  try {
    result = await response.json();
  } catch {
    throw new Error(`Server data mengembalikan respons tidak valid (HTTP ${response.status}).`);
  }
  if (!response.ok) throw new Error(result.error || `Permintaan data gagal (HTTP ${response.status}).`);
  return result.data;
}

export async function ensureProfile(user, fallbackDisplayName = user.displayName) {
  const requestedName = (fallbackDisplayName || user.displayName || "").trim();
  const pending = profileSyncs.get(user.uid);
  if (pending) {
    const existing = await pending;
    if (!requestedName || existing?.display_name?.trim()) return existing;
  }

  const request = userData("profile.ensure", {
    displayName: requestedName
  });
  profileSyncs.set(user.uid, request);
  try {
    return await request;
  } finally {
    if (profileSyncs.get(user.uid) === request) profileSyncs.delete(user.uid);
  }
}

export function showDataError(error) {
  console.error("User data request failed", error);
  const message = supabaseErrorMessage(error);
  if (document.querySelector("#authFeedback")) {
    showAuthFeedback(message);
  } else {
    toast(message);
  }
}
