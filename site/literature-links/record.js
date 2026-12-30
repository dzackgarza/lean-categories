const panel = document.createElement("section");
const sourceTree = document.getElementById("source-units").dataset.sourceTree;
panel.setAttribute("aria-live", "polite");
let fullFile;

async function readAnnotation(span) {
  const [start, end] = span.split("-").map(Number);
  if (!fullFile) {
    const response = await fetch("foundational.jsonl", {headers: {Range: "bytes=" + span}});
    if (response.status === 206) return response.json();
    if (response.status !== 200) throw Error("HTTP " + response.status);
    fullFile = response.blob();
  }
  return JSON.parse(await (await fullFile).slice(start, end + 1).text());
}

function anchor(text, href) {
  const link = document.createElement("a");
  link.href = href;
  link.textContent = text;
  return link;
}

function fields(value) {
  if (Array.isArray(value)) {
    const list = document.createElement("ul");
    for (const item of value) {
      const entry = document.createElement("li");
      entry.append(fields(item));
      list.append(entry);
    }
    return list;
  }
  if (value !== null && typeof value === "object") {
    const list = document.createElement("dl");
    for (const [key, item] of Object.entries(value)) {
      const label = document.createElement("dt");
      label.textContent = key;
      const description = document.createElement("dd");
      if (key === "path" && /^corpus\/[\w.-]+\.md$/.test(item)) {
        description.append(anchor(item, sourceTree + item + (value.line ? "#L" + value.line : "")));
      } else if (key === "provenanceRecord" && /^[\w.-]+\.md$/.test(item)) {
        description.append(anchor(item, sourceTree + "corpus/" + item));
      } else {
        description.append(fields(item));
      }
      list.append(label, description);
    }
    const loc = value.location;
    if (value.type === "lean" && /^https:\/\/github\.com\/[\w.-]+\/[\w.-]+$/.test(value.uri)
        && value.version && loc?.module) {
      const file = loc.module.split(".").map(encodeURIComponent).join("/") + ".lean";
      const line = loc.lines?.length ? "#L" + loc.lines[0] : "";
      const target = anchor(loc.declaration || loc.module,
        value.uri + "/blob/" + encodeURIComponent(value.version) + "/" + file + line);
      const heading = document.createElement("p");
      heading.append(target);
      const group = document.createElement("div");
      group.append(heading, list);
      return group;
    }
    return list;
  }
  if (typeof value === "string" && /^https?:\/\/\S+$/.test(value)) {
    return anchor(value, value);
  }
  return document.createTextNode(String(value));
}

async function showUnit() {
  const link = document.getElementById(location.hash.slice(1));
  if (!link?.dataset.spans) {
    panel.remove();
    return;
  }
  link.after(panel);
  panel.textContent = "Loading " + link.id + "…";
  try {
    const records = [];
    for (const span of link.dataset.spans.split(",")) {
      const record = await readAnnotation(span);
      if (record.id !== link.id) throw Error("The index and download disagree on the unit ID.");
      records.push(fields(record));
    }
    if (location.hash === "#" + link.id) panel.replaceChildren(...records);
  } catch (error) {
    if (location.hash === "#" + link.id) panel.textContent = "Could not load " + link.id + ". " + error.message;
  }
}

window.addEventListener("hashchange", showUnit);
showUnit();
