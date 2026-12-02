import { state } from "../state/store.js";
import { enterFullscreen } from "../utils/examGuard.js";

let renderHandler = () => {};

export function setRenderer(fn) {
  renderHandler = typeof fn === "function" ? fn : () => {};
}

export function render() {
  return renderHandler();
}

export function navigate(route) {
  if (route === "exam" && !state.examStarted) {
    enterFullscreen();
  }
  state.route = route;
  location.hash = route;
  window.scrollTo(0, 0);
  return renderHandler();
}
