function enhancePage() {
  const chapters = document.querySelector<HTMLElement>(".chapters");
  const current = chapters?.querySelector<HTMLElement>(".current");
  if (chapters && current && chapters.scrollHeight > chapters.clientHeight) {
    chapters.scrollTop = current.offsetTop - chapters.clientHeight / 2;
  }

  const editor = document.querySelector<HTMLButtonElement>(".editor");
  const stamp = document.querySelector<HTMLElement>(".stamp");
  if (editor && stamp) {
    editor.disabled = false;
    editor.onclick = () => {
      const approve = editor.getAttribute("aria-pressed") !== "true";
      editor.setAttribute("aria-pressed", String(approve));
      stamp.textContent = approve ? "Approved for publication" : "";
    };
  }

  for (const block of Array.from(
    document.querySelectorAll<HTMLElement>("pre.code"),
  )) {
    const code = block.querySelector("code");
    if (!code || block.querySelector("button") || !navigator.clipboard)
      continue;
    const button = document.createElement("button");
    button.type = "button";
    button.textContent = "Copy";
    button.setAttribute("aria-live", "polite");
    let timer: number;
    button.onclick = async () => {
      try {
        await navigator.clipboard.writeText(code.textContent ?? "");
        button.textContent = "Copied";
      } catch {
        button.textContent = "Select manually";
      }
      window.clearTimeout(timer);
      timer = window.setTimeout(() => {
        button.textContent = "Copy";
      }, 2300);
    };
    block.append(button);
  }
}

if (document.readyState === "loading") {
  document.addEventListener("DOMContentLoaded", enhancePage);
} else {
  enhancePage();
}
document.addEventListener("poet:live-reloaded", enhancePage);
