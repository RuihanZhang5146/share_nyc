const ui = JSON.parse(document.getElementById("share-ui").textContent);
const message = (key, values = {}) => ui[key].replace(/\{(\w+)\}/g, (marker, name) => values[name] ?? marker);

const themeToggle = document.querySelector("[data-theme-toggle]");
const root = document.documentElement;
const setTheme = (theme) => {
  root.dataset.theme = theme;
  themeToggle.setAttribute("aria-label", message(theme === "dark" ? "light_theme" : "dark_theme"));
};
themeToggle.hidden = false;
setTheme(root.dataset.theme);
themeToggle.addEventListener("click", () => {
  const theme = root.dataset.theme === "dark" ? "light" : "dark";
  setTheme(theme);
  try {
    localStorage.setItem("share-theme", theme);
  } catch {
    // The current page can still switch themes.
  }
});

const menuButton = document.querySelector("[data-menu]");
const nav = document.getElementById("primary-nav");
const setMenu = (open) => {
  nav.classList.toggle("is-open", open);
  menuButton.setAttribute("aria-expanded", String(open));
  menuButton.setAttribute("aria-label", message(open ? "close_navigation" : "open_navigation"));
};
menuButton.hidden = false;
menuButton.addEventListener("click", () => setMenu(menuButton.getAttribute("aria-expanded") === "false"));
document.querySelector(".header").addEventListener("keydown", (event) => {
  if (event.key === "Escape" && menuButton.getAttribute("aria-expanded") === "true") {
    setMenu(false);
    menuButton.focus();
  }
});

const picker = document.querySelector("[data-language-picker]");
const pickerSummary = picker.querySelector("summary");
const preferenceKey = `share-language:${root.dataset.siteBase || "/"}`;
let preferredLanguage;
try {
  preferredLanguage = localStorage.getItem(preferenceKey);
} catch {
  // The language links also work without local storage.
}
for (const link of picker.querySelectorAll("[data-language]")) {
  const locale = link.dataset.language;
  if (locale === preferredLanguage && locale !== root.lang) {
    link.dataset.preferred = "";
    link.title = message("preferred_language");
  }
  link.addEventListener("click", () => {
    try {
      localStorage.setItem(preferenceKey, locale);
    } catch {
      // Navigation itself does not depend on local storage.
    }
    const target = new URL(link.href);
    target.search = location.search;
    target.hash = location.hash;
    link.href = target.href;
  });
}
picker.addEventListener("keydown", (event) => {
  if (event.key === "Escape" && picker.open) {
    event.preventDefault();
    event.stopPropagation();
    picker.open = false;
    pickerSummary.focus();
  }
});
document.addEventListener("click", (event) => {
  if (picker.open && !picker.contains(event.target)) picker.open = false;
});

const printButton = document.querySelector("[data-print]");
if (printButton) {
  printButton.hidden = false;
  printButton.addEventListener("click", () => window.print());
}

const composingSearchInputs = new WeakSet();
const dialog = document.getElementById("search-dialog");
const searchOpener = document.querySelector("[data-search-open]");
if (typeof dialog.showModal === "function") {
  searchOpener.addEventListener("click", (event) => {
    if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
    event.preventDefault();
    dialog.showModal();
    dialog.querySelector("input").focus();
  });
  dialog.querySelector("[data-search-close]").addEventListener("click", () => dialog.close());
  dialog.addEventListener("keydown", (event) => {
    if (event.key === "Escape" && !event.isComposing && !composingSearchInputs.has(event.target)) {
      event.preventDefault();
      dialog.close();
    }
  });
  dialog.addEventListener("cancel", (event) => {
    if (composingSearchInputs.has(document.activeElement)) event.preventDefault();
  });
  dialog.addEventListener("close", () => searchOpener.focus());
}

let searchIndex;
const loadIndex = (url) => {
  searchIndex ??= fetch(url).then((response) => {
    if (!response.ok) throw new Error("Search index unavailable");
    return response.json();
  }).catch((error) => {
    searchIndex = undefined;
    throw error;
  });
  return searchIndex;
};
const normalize = (text) => text.normalize("NFKD")
  .toLocaleLowerCase()
  .replace(/\p{M}/gu, "")
  .replace(/[^\p{L}\p{N}]+/gu, " ")
  .trim();
const ignoredWords = new Set(["a", "an", "the", "is", "to", "in", "and", "i", "me", "my", "how", "do"]);

function rankSearch(entries, query) {
  const phrase = normalize(query);
  const terms = phrase.split(" ").filter((word) => word && !ignoredWords.has(word));
  if (!terms.length) return [];

  return entries.flatMap((entry) => {
    const title = normalize(entry.title);
    const summary = normalize(entry.summary ?? "");
    const tags = normalize(entry.tags ?? "");
    const allWords = `${title} ${summary} ${tags}`;
    const compactWords = allWords.replaceAll(" ", "");
    const exact = title.includes(phrase);
    if (!exact && !terms.every((word) => allWords.includes(word) ||
        (/\p{Script=Han}|\p{Script=Hiragana}|\p{Script=Katakana}|\p{Script=Hangul}/u.test(word) && compactWords.includes(word)))) {
      return [];
    }
    const relevance = terms.reduce((score, word) => score +
      (title.includes(word) ? 5 : summary.includes(word) ? 2 : 1), 0);
    return [{ entry, score: relevance + (exact ? 8 : 0) + (entry.priority ?? 0) }];
  }).sort((first, second) => second.score - first.score);
}

for (const surface of document.querySelectorAll("[data-search-surface]")) {
  const form = surface.querySelector("form");
  const input = form.querySelector("input");
  const status = surface.querySelector("[data-search-status]");
  const results = surface.querySelector("[data-search-results]");
  const more = surface.querySelector("[data-search-more]");
  const inDialog = Boolean(surface.closest("dialog"));
  const initialMessage = status.textContent;
  let request = 0;
  let debounce;

  const search = async () => {
    const activeRequest = ++request;
    const query = input.value.trim();
    results.replaceChildren();
    more.hidden = true;
    if (!normalize(query)) {
      status.textContent = initialMessage;
      return;
    }
    status.textContent = message("searching");
    try {
      const entries = await loadIndex(surface.dataset.index);
      if (request !== activeRequest) return;
      const matches = rankSearch(entries, query);
      const visible = inDialog ? matches.slice(0, 6) : matches;
      const hasMore = visible.length < matches.length;
      status.textContent = !matches.length ? message("no_results")
        : hasMore ? message("showing_results", {limit: visible.length, count: matches.length})
        : message("results", {count: matches.length});
      if (hasMore) {
        const target = new URL(form.action);
        target.searchParams.set("q", query);
        more.href = target;
        more.hidden = false;
      }
      for (const { entry } of visible) {
        const row = document.createElement("li");
        const link = document.createElement("a");
        const summary = document.createElement("span");
        link.href = entry.url;
        if (entry.lang) link.lang = entry.lang;
        link.textContent = entry.title;
        summary.textContent = entry.summary;
        link.append(summary);
        row.append(link);
        results.append(row);
      }
    } catch {
      if (request === activeRequest) status.textContent = message("search_unavailable");
    }
  };

  const queueSearch = () => {
    ++request;
    clearTimeout(debounce);
    debounce = setTimeout(search, 160);
  };
  input.addEventListener("compositionstart", () => {
    composingSearchInputs.add(input);
    ++request;
    clearTimeout(debounce);
  });
  input.addEventListener("compositionend", () => {
    composingSearchInputs.delete(input);
    queueSearch();
  });
  input.addEventListener("input", (event) => {
    if (!event.isComposing && !composingSearchInputs.has(input)) queueSearch();
  });
  form.addEventListener("submit", (event) => {
    event.preventDefault();
    if (composingSearchInputs.has(input)) return;
    clearTimeout(debounce);
    if (!inDialog) {
      const url = new URL(location.href);
      const query = input.value.trim();
      if (query) url.searchParams.set("q", query);
      else url.searchParams.delete("q");
      history.replaceState(history.state, "", url);
    }
    search();
  });
  if (!inDialog) {
    input.value = new URLSearchParams(location.search).get("q") ?? "";
    if (input.value) search();
  }
}

const revealScenario = () => {
  const target = document.getElementById(location.hash.slice(1));
  if (target?.matches(".scenario-details")) target.open = true;
};
window.addEventListener("hashchange", revealScenario);
revealScenario();

const checklist = document.querySelector("[data-checklist]");
if (checklist) {
  const items = [...checklist.querySelectorAll("input[type=checkbox]")];
  const progress = document.querySelector("[data-checklist-progress]");
  const count = document.querySelector("[data-checklist-count]");
  const reset = document.querySelector("[data-checklist-reset]");
  const storageNote = document.querySelector("[data-checklist-storage]");
  const key = `share-onboarding:${root.dataset.siteBase ?? ""}/new-to-nyc/`;

  try {
    const saved = JSON.parse(localStorage.getItem(key) ?? "[]");
    for (const item of items) item.checked = Array.isArray(saved) && saved.includes(item.id);
  } catch {
    storageNote.textContent = message("restore_failed");
  }

  const update = (save = false) => {
    const completed = items.filter((item) => item.checked).map((item) => item.id);
    progress.max = items.length;
    progress.value = completed.length;
    count.textContent = message("checklist_count", {count: completed.length, total: items.length});
    reset.disabled = !completed.length;
    if (save) {
      try {
        localStorage.setItem(key, JSON.stringify(completed));
        storageNote.textContent = message("saved");
      } catch {
        storageNote.textContent = message("save_failed");
      }
    }
  };

  checklist.addEventListener("change", () => update(true));
  reset.hidden = false;
  reset.addEventListener("click", () => {
    for (const item of items) item.checked = false;
    items[0]?.focus();
    update(true);
  });
  update();
}
