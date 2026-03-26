const STORAGE_KEY = "super-schema-llm-benchmarking-ui";
const THEME_KEY = "super-schema-theme-v2";

const initialState = {
  runs: [
    {
      id: "run_001",
      model: "Champion Ultra FP16",
      hardware: "Frontier H100 x8",
      suite: "Chat Quality",
      status: "completed",
      cost: 242,
      quality: 0.91,
      throughput: 1680,
      region: "us-east-1",
    },
    {
      id: "run_002",
      model: "OpenWeights Chat AWQ",
      hardware: "Budget L40S x4",
      suite: "Chat Quality",
      status: "completed",
      cost: 118,
      quality: 0.84,
      throughput: 2210,
      region: "us-east-1",
    },
    {
      id: "run_003",
      model: "OpenWeights Code FP8",
      hardware: "Frontier H200 x8",
      suite: "Code Speed",
      status: "running",
      cost: 318,
      quality: 0.89,
      throughput: 2480,
      region: "us-west-2",
    },
    {
      id: "run_004",
      model: "Guild Long Context BF16",
      hardware: "GB200 NVL72 Rack",
      suite: "Long Context",
      status: "completed",
      cost: 584,
      quality: 0.87,
      throughput: 1420,
      region: "us-east-1",
    },
    {
      id: "run_005",
      model: "Guild Reasoning INT8",
      hardware: "MI300X Red Team",
      suite: "RAG Grounding",
      status: "failed",
      cost: 204,
      quality: 0.68,
      throughput: 1320,
      region: "asia-south1",
    },
    {
      id: "run_006",
      model: "Champion Vision FP16",
      hardware: "TPU v6e Lab",
      suite: "Chat Quality",
      status: "queued",
      cost: 128,
      quality: 0.8,
      throughput: 1740,
      region: "eu-west-1",
    },
    {
      id: "run_007",
      model: "Champion Ultra INT8",
      hardware: "Frontier B200 x8",
      suite: "Code Speed",
      status: "completed",
      cost: 392,
      quality: 0.92,
      throughput: 2890,
      region: "us-east-1",
    },
    {
      id: "run_008",
      model: "Guild Long Context INT4",
      hardware: "TPU v5e Pod",
      suite: "Long Context",
      status: "completed",
      cost: 156,
      quality: 0.82,
      throughput: 1280,
      region: "us-west-2",
    },
  ],
  models: [
    {
      id: "variant_001",
      label: "Champion Ultra FP16",
      family: "Champion Ultra",
      provider: "YChampion",
      precision: "fp16",
      context: "200k",
      topScore: 0.91,
    },
    {
      id: "variant_002",
      label: "Champion Ultra INT8",
      family: "Champion Ultra",
      provider: "YChampion",
      precision: "int8",
      context: "200k",
      topScore: 0.92,
    },
    {
      id: "variant_003",
      label: "OpenWeights Chat BF16",
      family: "OpenWeights Chat",
      provider: "OpenWeights",
      precision: "bf16",
      context: "131k",
      topScore: 0.87,
    },
    {
      id: "variant_004",
      label: "OpenWeights Chat AWQ",
      family: "OpenWeights Chat",
      provider: "OpenWeights",
      precision: "awq",
      context: "131k",
      topScore: 0.84,
    },
    {
      id: "variant_005",
      label: "OpenWeights Code FP8",
      family: "OpenWeights Code",
      provider: "OpenWeights",
      precision: "fp8",
      context: "65k",
      topScore: 0.89,
    },
    {
      id: "variant_011",
      label: "Guild Long Context BF16",
      family: "Guild Long Context",
      provider: "Inference Guild",
      precision: "bf16",
      context: "1M",
      topScore: 0.87,
    },
  ],
  hardware: [
    {
      id: "hw_001",
      name: "Frontier H100 x8",
      sku: "H100 SXM",
      region: "us-east-1",
      accelCount: 8,
      tps: 1680,
    },
    {
      id: "hw_002",
      name: "Frontier H200 x8",
      sku: "H200 SXM",
      region: "us-west-2",
      accelCount: 8,
      tps: 2260,
    },
    {
      id: "hw_003",
      name: "Frontier B200 x8",
      sku: "B200",
      region: "us-east-1",
      accelCount: 8,
      tps: 2890,
    },
    {
      id: "hw_004",
      name: "Budget L40S x4",
      sku: "L40S",
      region: "us-east-1",
      accelCount: 4,
      tps: 2210,
    },
    {
      id: "hw_006",
      name: "TPU v5e Pod",
      sku: "TPU v5e",
      region: "us-west-2",
      accelCount: 16,
      tps: 1280,
    },
    {
      id: "hw_009",
      name: "GB200 NVL72 Rack",
      sku: "GB200",
      region: "us-east-1",
      accelCount: 72,
      tps: 3020,
    },
  ],
  benchmarks: [
    {
      id: "case_001",
      title: "Chat Helpfulness",
      suite: "Chat Quality",
      task: "chat",
      latencyTarget: 90,
      qualityTarget: 0.86,
    },
    {
      id: "case_002",
      title: "Chat Citation Fidelity",
      suite: "Chat Quality",
      task: "chat",
      latencyTarget: 95,
      qualityTarget: 0.84,
    },
    {
      id: "case_004",
      title: "Code Pass Rate",
      suite: "Code Speed",
      task: "code",
      latencyTarget: 110,
      qualityTarget: 0.88,
    },
    {
      id: "case_006",
      title: "Code Debug Turnaround",
      suite: "Code Speed",
      task: "code",
      latencyTarget: 100,
      qualityTarget: 0.8,
    },
    {
      id: "case_009",
      title: "Hallucination Guard",
      suite: "RAG Grounding",
      task: "retrieval",
      latencyTarget: 80,
      qualityTarget: 0.89,
    },
    {
      id: "case_010",
      title: "Needle in Haystack",
      suite: "Long Context",
      task: "long-context",
      latencyTarget: 130,
      qualityTarget: 0.84,
    },
  ],
  alerts: [
    {
      id: "alert_001",
      name: "Latency breach",
      scope: "latency_p95_ms",
      severity: "critical",
      channel: "slack",
      enabled: "yes",
    },
    {
      id: "alert_002",
      name: "Quality drift",
      scope: "avg_quality_score",
      severity: "warning",
      channel: "in-app",
      enabled: "yes",
    },
    {
      id: "alert_003",
      name: "Budget overrun",
      scope: "total_cost_usd",
      severity: "warning",
      channel: "email",
      enabled: "yes",
    },
    {
      id: "alert_004",
      name: "Hallucination spike",
      scope: "hallucination_rate",
      severity: "critical",
      channel: "webhook",
      enabled: "yes",
    },
  ],
  dashboards: [
    {
      id: "dash_001",
      name: "Fleet Command",
      audience: "operators",
      refresh: 5,
      layout: "scoreboard",
      owner: "Yash Champion",
    },
    {
      id: "dash_002",
      name: "Cost and Throughput Radar",
      audience: "finance",
      refresh: 15,
      layout: "executive",
      owner: "Maya Ortiz",
    },
    {
      id: "dash_003",
      name: "Evaluation Quality Lab",
      audience: "research",
      refresh: 10,
      layout: "research",
      owner: "Lena Weiss",
    },
  ],
};

const collectionConfig = {
  runs: {
    label: "Inference runs",
    quickFilters: ["all", "completed", "running", "failed", "queued"],
    fields: [
      { key: "id", label: "ID" },
      { key: "model", label: "Model" },
      { key: "hardware", label: "Hardware" },
      { key: "suite", label: "Suite" },
      { key: "status", label: "Status" },
      { key: "cost", label: "Cost" },
      { key: "quality", label: "Quality" },
      { key: "throughput", label: "Throughput" },
      { key: "region", label: "Region" },
    ],
  },
  models: {
    label: "Model variants",
    quickFilters: ["all", "YChampion", "OpenWeights", "Inference Guild"],
    fields: [
      { key: "id", label: "ID" },
      { key: "label", label: "Label" },
      { key: "family", label: "Family" },
      { key: "provider", label: "Provider" },
      { key: "precision", label: "Precision" },
      { key: "context", label: "Context" },
      { key: "topScore", label: "Top score" },
    ],
  },
  hardware: {
    label: "Hardware configs",
    quickFilters: ["all", "us-east-1", "us-west-2", "eu-west-1", "asia-south1"],
    fields: [
      { key: "id", label: "ID" },
      { key: "name", label: "Name" },
      { key: "sku", label: "SKU" },
      { key: "region", label: "Region" },
      { key: "accelCount", label: "Accelerators" },
      { key: "tps", label: "Tokens/s" },
    ],
  },
  benchmarks: {
    label: "Benchmark cases",
    quickFilters: [
      "all",
      "Chat Quality",
      "Code Speed",
      "RAG Grounding",
      "Long Context",
    ],
    fields: [
      { key: "id", label: "ID" },
      { key: "title", label: "Title" },
      { key: "suite", label: "Suite" },
      { key: "task", label: "Task" },
      { key: "latencyTarget", label: "Latency target" },
      { key: "qualityTarget", label: "Quality target" },
    ],
  },
  alerts: {
    label: "Alerts",
    quickFilters: ["all", "critical", "warning"],
    fields: [
      { key: "id", label: "ID" },
      { key: "name", label: "Name" },
      { key: "scope", label: "Scope" },
      { key: "severity", label: "Severity" },
      { key: "channel", label: "Channel" },
      { key: "enabled", label: "Enabled" },
    ],
  },
  dashboards: {
    label: "Dashboards",
    quickFilters: ["all", "operators", "finance", "research"],
    fields: [
      { key: "id", label: "ID" },
      { key: "name", label: "Name" },
      { key: "audience", label: "Audience" },
      { key: "refresh", label: "Refresh" },
      { key: "layout", label: "Layout" },
      { key: "owner", label: "Owner" },
    ],
  },
};

const api = {
  state: loadState(),
  list(collection) {
    return structuredClone(this.state[collection]);
  },
  upsert(collection, value) {
    const items = this.state[collection];
    const existingIndex = items.findIndex((item) => item.id === value.id);
    if (existingIndex === -1) items.unshift(value);
    else items.splice(existingIndex, 1, value);
    persistState(this.state);
  },
  remove(collection, id) {
    this.state[collection] = this.state[collection].filter(
      (item) => item.id !== id,
    );
    persistState(this.state);
  },
};

let activeCollection = "runs";
let activeFilter = "all";
let selectedRecord = null;
let editMode = "view";
let costChart;
let qualityChart;

const elements = {
  metricGrid: document.getElementById("metric-grid"),
  globalSearch: document.getElementById("global-search"),
  collectionSwitch: document.getElementById("collection-switch"),
  quickFilter: document.getElementById("quick-filter"),
  variationSwitch: document.getElementById("variation-switch"),
  variationFrame: document.getElementById("variation-frame"),
  tableHead: document.getElementById("table-head"),
  tableBody: document.getElementById("table-body"),
  tableTitle: document.getElementById("table-title"),
  tableCount: document.getElementById("table-count"),
  detailTitle: document.getElementById("detail-title"),
  detailDescription: document.getElementById("detail-description"),
  detailFields: document.getElementById("detail-fields"),
  editorForm: document.getElementById("editor-form"),
  editorFields: document.getElementById("editor-fields"),
  editorTitle: document.getElementById("editor-title"),
  newRecord: document.getElementById("new-record"),
  cancelEdit: document.getElementById("cancel-edit"),
  deleteRecord: document.getElementById("delete-record"),
  darkModeToggle: document.getElementById("dark-mode-toggle"),
};

initialize();

function initialize() {
  hydrateSelects();
  bindEvents();
  const savedTheme = localStorage.getItem(THEME_KEY);
  applyTheme(savedTheme ? savedTheme === "dark" : true);
  elements.variationSwitch.value = "../variations/v1/index.html";
  renderAll();
}

function loadState() {
  const saved = localStorage.getItem(STORAGE_KEY);
  return saved ? JSON.parse(saved) : structuredClone(initialState);
}

function persistState(state) {
  localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
}

function hydrateSelects() {
  Object.entries(collectionConfig).forEach(([key, config]) => {
    const option = document.createElement("option");
    option.value = key;
    option.textContent = config.label;
    elements.collectionSwitch.append(option);
  });
  elements.collectionSwitch.value = activeCollection;
  refreshQuickFilterOptions();
}

function bindEvents() {
  elements.collectionSwitch.addEventListener("change", (event) => {
    activeCollection = event.target.value;
    activeFilter = "all";
    selectedRecord = null;
    editMode = "view";
    refreshQuickFilterOptions();
    renderAll();
  });

  elements.quickFilter.addEventListener("change", (event) => {
    activeFilter = event.target.value;
    renderTable();
  });

  elements.globalSearch.addEventListener("input", () => renderTable());
  elements.variationSwitch.addEventListener("change", (event) => {
    elements.variationFrame.src =
      event.target.value || "../variations/v1/index.html";
  });
  elements.newRecord.addEventListener("click", () => {
    selectedRecord = buildEmptyRecord(activeCollection);
    editMode = "create";
    renderInspector();
  });
  elements.cancelEdit.addEventListener("click", () => {
    editMode = "view";
    renderInspector();
  });
  elements.darkModeToggle.addEventListener("click", () => {
    const nextDark = !document.body.classList.contains("dark");
    applyTheme(nextDark);
    renderCharts();
  });
  elements.editorForm.addEventListener("submit", handleSubmit);
  elements.deleteRecord.addEventListener("click", handleDelete);
}

function handleSubmit(event) {
  event.preventDefault();
  const formData = new FormData(event.currentTarget);
  const payload = Object.fromEntries(formData.entries());
  Object.keys(payload).forEach((key) => {
    if (
      !Number.isNaN(Number(payload[key])) &&
      payload[key] !== "" &&
      [
        "cost",
        "quality",
        "throughput",
        "topScore",
        "latencyTarget",
        "qualityTarget",
        "refresh",
        "accelCount",
        "tps",
      ].includes(key)
    ) {
      payload[key] = Number(payload[key]);
    }
  });
  api.upsert(activeCollection, payload);
  selectedRecord = payload;
  editMode = "view";
  renderAll();
}

function handleDelete() {
  if (!selectedRecord?.id) return;
  api.remove(activeCollection, selectedRecord.id);
  selectedRecord = null;
  editMode = "view";
  renderAll();
}

function applyTheme(isDark) {
  document.body.classList.toggle("dark", isDark);
  localStorage.setItem(THEME_KEY, isDark ? "dark" : "light");
  elements.darkModeToggle.textContent = isDark
    ? "Switch to light mode"
    : "Switch to dark mode";
}

function refreshQuickFilterOptions() {
  elements.quickFilter.innerHTML = "";
  collectionConfig[activeCollection].quickFilters.forEach((filterValue) => {
    const option = document.createElement("option");
    option.value = filterValue;
    option.textContent = filterValue === "all" ? "All records" : filterValue;
    elements.quickFilter.append(option);
  });
  elements.quickFilter.value = activeFilter;
}

function renderAll() {
  renderMetrics();
  renderTable();
  renderInspector();
  renderCharts();
}

function renderMetrics() {
  const runCount = api.state.runs.length;
  const completedRuns = api.state.runs.filter(
    (run) => run.status === "completed",
  ).length;
  const avgQuality = average(api.state.runs.map((run) => run.quality)).toFixed(
    2,
  );
  const avgCost = average(api.state.runs.map((run) => run.cost)).toFixed(0);
  const cards = [
    {
      label: "Runs in scope",
      value: runCount,
      body: "Live mock collection backed by the in-memory API.",
    },
    {
      label: "Completed",
      value: completedRuns,
      body: "Runs that already landed enough data for scorecard review.",
    },
    {
      label: "Average quality",
      value: avgQuality,
      body: "Normalized quality score across the active run set.",
    },
    {
      label: "Average cost",
      value: `$${avgCost}`,
      body: "Estimated cost per run across the current dataset.",
    },
  ];

  elements.metricGrid.innerHTML = cards
    .map(
      (card) => `
        <article class="metric-card">
          <small>${card.label}</small>
          <strong>${card.value}</strong>
          <p>${card.body}</p>
        </article>
      `,
    )
    .join("");
}

function renderTable() {
  const config = collectionConfig[activeCollection];
  const rows = filterRows(api.list(activeCollection));
  elements.tableTitle.textContent = config.label;
  elements.tableCount.textContent = `${rows.length} rows`;
  elements.tableHead.innerHTML = config.fields
    .map((field) => `<th>${field.label}</th>`)
    .join("");
  elements.tableBody.innerHTML = rows
    .map((row) => {
      const cells = config.fields
        .map((field) => `<td>${formatCell(field.key, row[field.key])}</td>`)
        .join("");
      const selectedClass = selectedRecord?.id === row.id ? " is-selected" : "";
      return `<tr class="table-row${selectedClass}" data-id="${row.id}">${cells}</tr>`;
    })
    .join("");

  elements.tableBody.querySelectorAll("tr").forEach((rowEl) => {
    rowEl.addEventListener("click", () => {
      selectedRecord = api.state[activeCollection].find(
        (item) => item.id === rowEl.dataset.id,
      );
      editMode = "view";
      renderInspector();
    });
  });
}

function renderInspector() {
  if (!selectedRecord) {
    elements.detailTitle.textContent = "Select a record";
    elements.detailDescription.textContent =
      "Click any row to inspect, edit, or delete it.";
    elements.detailFields.innerHTML = "";
    elements.editorForm.classList.add("hidden");
    return;
  }

  elements.detailTitle.textContent =
    selectedRecord.name ||
    selectedRecord.label ||
    selectedRecord.title ||
    selectedRecord.id;
  elements.detailDescription.textContent = `${collectionConfig[activeCollection].label} record with editable fields mapped to the mock API.`;
  elements.detailFields.innerHTML = Object.entries(selectedRecord)
    .map(
      ([key, value]) => `
        <div class="detail-tile">
          <span>${key}</span>
          <strong>${value}</strong>
        </div>
      `,
    )
    .join("");

  renderEditor();
}

function renderEditor() {
  elements.editorForm.classList.remove("hidden");
  elements.editorTitle.textContent =
    editMode === "create"
      ? `Create ${collectionConfig[activeCollection].label.slice(0, -1)}`
      : "Edit record";
  elements.deleteRecord.classList.toggle("hidden", editMode === "create");
  elements.editorFields.innerHTML = collectionConfig[activeCollection].fields
    .map(
      (field) => `
        <label class="form-label">
          <span>${field.label}</span>
          <input class="form-input" name="${field.key}" value="${selectedRecord[field.key] ?? ""}" />
        </label>
      `,
    )
    .join("");
}

function renderCharts() {
  const chartText = document.body.classList.contains("dark")
    ? "#e5edf5"
    : "#1f2937";
  const gridColor = document.body.classList.contains("dark")
    ? "rgba(255,255,255,0.08)"
    : "rgba(17,24,39,0.08)";
  const costCtx = document.getElementById("cost-chart");
  const qualityCtx = document.getElementById("quality-chart");

  if (costChart) costChart.destroy();
  if (qualityChart) qualityChart.destroy();

  costChart = new Chart(costCtx, {
    type: "bar",
    data: {
      labels: api.state.runs.map((run) => run.model),
      datasets: [
        {
          label: "Cost (USD)",
          data: api.state.runs.map((run) => run.cost),
          backgroundColor: "rgba(15, 118, 110, 0.72)",
          borderRadius: 14,
        },
        {
          label: "Throughput (tokens/s ÷ 10)",
          data: api.state.runs.map((run) => run.throughput / 10),
          backgroundColor: "rgba(164, 81, 30, 0.55)",
          borderRadius: 14,
        },
      ],
    },
    options: {
      responsive: true,
      maintainAspectRatio: false,
      plugins: { legend: { labels: { color: chartText } } },
      scales: {
        x: { ticks: { color: chartText }, grid: { color: gridColor } },
        y: { ticks: { color: chartText }, grid: { color: gridColor } },
      },
    },
  });

  qualityChart = new Chart(qualityCtx, {
    type: "radar",
    data: {
      labels: [
        "Chat Quality",
        "Code Speed",
        "RAG Grounding",
        "Long Context",
        "Cost Efficiency",
      ],
      datasets: [
        {
          label: "Frontier lab",
          data: [0.91, 0.9, 0.86, 0.87, 0.74],
          borderColor: "rgba(15, 118, 110, 0.9)",
          backgroundColor: "rgba(15, 118, 110, 0.18)",
        },
        {
          label: "Budget lab",
          data: [0.84, 0.83, 0.81, 0.79, 0.89],
          borderColor: "rgba(164, 81, 30, 0.9)",
          backgroundColor: "rgba(164, 81, 30, 0.14)",
        },
      ],
    },
    options: {
      maintainAspectRatio: false,
      plugins: { legend: { labels: { color: chartText } } },
      scales: {
        r: {
          angleLines: { color: gridColor },
          grid: { color: gridColor },
          pointLabels: { color: chartText },
          ticks: { color: chartText, backdropColor: "transparent" },
        },
      },
    },
  });
}

function filterRows(rows) {
  const search = elements.globalSearch.value.trim().toLowerCase();
  return rows.filter((row) => {
    const matchesFilter =
      activeFilter === "all" ||
      Object.values(row).some(
        (value) => String(value).toLowerCase() === activeFilter.toLowerCase(),
      );
    const matchesSearch =
      !search ||
      Object.values(row).some((value) =>
        String(value).toLowerCase().includes(search),
      );
    return matchesFilter && matchesSearch;
  });
}

function buildEmptyRecord(collection) {
  const record = {};
  collectionConfig[collection].fields.forEach((field, index) => {
    record[field.key] =
      field.key === "id"
        ? `${collection.slice(0, 3)}_${Date.now().toString().slice(-5)}${index}`
        : "";
  });
  return record;
}

function formatCell(key, value) {
  if (key === "status" || key === "severity") {
    const className =
      value === "completed" || value === "yes" || value === "critical"
        ? value === "critical"
          ? "status-red"
          : "status-green"
        : value === "warning" || value === "queued"
          ? "status-amber"
          : value === "running"
            ? "status-blue"
            : "status-red";
    return `<span class="status-pill ${className}">${value}</span>`;
  }
  if (typeof value === "number" && key === "cost") return `$${value}`;
  if (typeof value === "number" && key.includes("quality"))
    return value.toFixed(2);
  return value;
}

function average(numbers) {
  return (
    numbers.reduce((sum, value) => sum + Number(value), 0) / numbers.length
  );
}
