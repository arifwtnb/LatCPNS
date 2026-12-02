import { initializeApp } from "https://www.gstatic.com/firebasejs/10.12.5/firebase-app.js";
import {
  getAuth,
  createUserWithEmailAndPassword,
  signInWithEmailAndPassword,
  signOut,
  updateProfile,
  onAuthStateChanged
} from "https://www.gstatic.com/firebasejs/10.12.5/firebase-auth.js";

const firebaseConfig = {
  apiKey: "AIzaSyCBvMMP_YkiEtkGDYWyv54yjffoOIT4nEE",
  authDomain: "latcpns-3938d.firebaseapp.com",
  projectId: "latcpns-3938d",
  storageBucket: "latcpns-3938d.firebasestorage.app",
  messagingSenderId: "187754638487",
  appId: "1:187754638487:web:6b30056fcdc411c70d4dd2",
  measurementId: "G-LZ5X60VJD5"
};

const firebaseApp = initializeApp(firebaseConfig);
export const auth = getAuth(firebaseApp);

export {
  createUserWithEmailAndPassword,
  signInWithEmailAndPassword,
  signOut,
  updateProfile,
  onAuthStateChanged
};

export function authErrorMessage(error) {
  const messages = {
    "auth/email-already-in-use": "Email ini sudah terdaftar.",
    "auth/invalid-credential": "Firebase menolak kredensial. Periksa password dan pastikan email hanya memiliki satu akun di Firebase.",
    "auth/invalid-email": "Format email tidak valid.",
    "auth/user-not-found": "Akun tidak ditemukan.",
    "auth/wrong-password": "Password salah.",
    "auth/weak-password": "Password minimal 6 karakter.",
    "auth/user-disabled": "Akun Firebase ini dinonaktifkan.",
    "auth/operation-not-allowed": "Login Email/Password belum aktif di Firebase.",
    "auth/too-many-requests": "Terlalu banyak percobaan. Coba lagi nanti."
  };
  const message = messages[error.code] || error.message || "Autentikasi gagal. Silakan coba lagi.";
  return error.code ? `${message} (${error.code})` : message;
}
