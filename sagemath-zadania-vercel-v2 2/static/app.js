const state = { catalog: null, document: null };

const $ = (selector) => document.querySelector(selector);
const form = $("#generator-form");
const documentSelect = $("#document-id");
const topic = $("#document-topic");
const taskList = $("#task-list");
const taskSection = $("#task-section");
const examPoolNote = $("#exam-pool-note");
const tasksCountField = $("#tasks-count-field");
const tasksCount = $("#tasks-per-variant");
const titleInput = $("#document-title");
const toggleAllButton = $("#toggle-all");
const generateButton = $("#generate-button");
const statusBox = $("#status");

function setStatus(message, type = "") {
  statusBox.textContent = message;
  statusBox.className = `status ${type}`.trim();
}

function optionGroup(label, docs) {
  const group = document.createElement("optgroup");
  group.label = label;
  docs.forEach((doc) => {
    const option = document.createElement("option");
    option.value = doc.id;
    option.textContent = `${doc.title} — ${doc.topic}`;
    group.append(option);
  });
  return group;
}

function renderDocuments() {
  const homeworks = state.catalog.documents.filter((doc) => doc.kind === "homework");
  const exams = state.catalog.documents.filter((doc) => doc.kind === "exam");
  documentSelect.replaceChildren(
    optionGroup("Prace domowe", homeworks),
    optionGroup("Kolokwia", exams),
  );
  updateDocument();
}

function taskCheckbox(task, index) {
  const label = document.createElement("label");
  label.className = "task-item";
  const input = document.createElement("input");
  input.type = "checkbox";
  input.name = "task";
  input.value = task.id;
  input.checked = true;
  input.dataset.instance = String(task.instance ?? index + 1);
  const number = document.createElement("span");
  number.className = "task-number";
  number.textContent = String(index + 1).padStart(2, "0");
  const text = document.createElement("span");
  text.className = "task-label";
  text.textContent = task.label;
  label.append(input, number, text);
  return label;
}

function updateDocument() {
  state.document = state.catalog.documents.find((doc) => doc.id === documentSelect.value);
  if (!state.document) return;
  topic.textContent = state.document.topic;
  titleInput.value = state.document.default_title;
  taskList.replaceChildren();

  if (state.document.kind === "homework") {
    tasksCountField.hidden = true;
    taskList.hidden = false;
    examPoolNote.hidden = true;
    toggleAllButton.hidden = false;
    state.document.tasks.forEach((task, index) => taskList.append(taskCheckbox(task, index)));
  } else {
    tasksCountField.hidden = false;
    tasksCount.value = state.document.default_task_count;
    taskList.hidden = true;
    toggleAllButton.hidden = true;
    examPoolNote.hidden = false;
    examPoolNote.textContent = `SageMath wylosuje ${state.document.default_task_count} różnych zadań z puli ${state.document.pool_tasks.length} typów.`;
  }
  setStatus("");
}

function selectedTaskIds() {
  return [...document.querySelectorAll('input[name="task"]:checked')].map((input) => input.value);
}

function setLoading(loading) {
  generateButton.disabled = loading;
  generateButton.classList.toggle("loading", loading);
  documentSelect.disabled = loading;
}

async function submitForm(event) {
  event.preventDefault();
  if (!state.document) return;

  const payload = {
    document_id: state.document.id,
    variants: Number($("#variants").value),
    include_answers: $("#include-answers").checked,
    show_student_fields: $("#student-fields").checked,
    course_name: $("#course-name").value.trim() || "Matematyka 1",
    document_title: titleInput.value.trim() || state.document.default_title,
    teacher_name: $("#teacher-name").value.trim(),
    group_name: $("#group-name").value.trim(),
  };

  const seedValue = $("#seed").value.trim();
  if (seedValue) payload.seed = Number(seedValue);

  if (state.document.kind === "homework") {
    payload.task_ids = selectedTaskIds();
    if (!payload.task_ids.length) {
      setStatus("Wybierz co najmniej jedno zadanie.", "error");
      return;
    }
  } else {
    payload.tasks_per_variant = Number(tasksCount.value);
  }

  setLoading(true);
  setStatus("SageMath losuje zadania i składa dokument LaTeX…", "working");

  try {
    const response = await fetch("/api/generate", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(payload),
    });

    if (!response.ok) {
      let message = `Błąd ${response.status}`;
      try {
        const data = await response.json();
        message = typeof data.detail === "string" ? data.detail : (data.detail?.message || message);
      } catch (_) { /* odpowiedź bez JSON */ }
      throw new Error(message);
    }

    const blob = await response.blob();
    const disposition = response.headers.get("content-disposition") || "";
    const match = disposition.match(/filename\*?=(?:UTF-8'')?"?([^";]+)"?/i);
    const filename = match ? decodeURIComponent(match[1]) : "zestaw.pdf";
    const seed = response.headers.get("x-generator-seed");
    const url = URL.createObjectURL(blob);
    const link = document.createElement("a");
    link.href = url;
    link.download = filename;
    document.body.append(link);
    link.click();
    link.remove();
    window.setTimeout(() => URL.revokeObjectURL(url), 1000);
    setStatus(`PDF gotowy. Seed zestawu: ${seed ?? "—"}.`, "success");
    if (seed) $("#seed").value = seed;
  } catch (error) {
    setStatus(error.message || "Nie udało się wygenerować PDF.", "error");
  } finally {
    setLoading(false);
    documentSelect.disabled = false;
  }
}

toggleAllButton.addEventListener("click", () => {
  const boxes = [...document.querySelectorAll('input[name="task"]')];
  const shouldCheck = boxes.some((box) => !box.checked);
  boxes.forEach((box) => { box.checked = shouldCheck; });
  toggleAllButton.textContent = shouldCheck ? "Odznacz wszystkie" : "Zaznacz wszystkie";
});

documentSelect.addEventListener("change", updateDocument);
form.addEventListener("submit", submitForm);

fetch("/api/catalog")
  .then((response) => {
    if (!response.ok) throw new Error("Nie udało się pobrać katalogu zadań.");
    return response.json();
  })
  .then((catalog) => {
    state.catalog = catalog;
    $("#course-name").value = catalog.course_default || "Matematyka 1";
    renderDocuments();
  })
  .catch((error) => setStatus(error.message, "error"));
