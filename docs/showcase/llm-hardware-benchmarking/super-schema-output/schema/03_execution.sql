PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS experiment_batches (
    -- experiment_batch_id: Stable identifier for a coordinated benchmark campaign.
    experiment_batch_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that owns the batch.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- created_by_user_id: User who launched the batch.
    created_by_user_id TEXT NOT NULL REFERENCES users(user_id),
    -- benchmark_suite_id: Primary benchmark suite targeted by the batch.
    benchmark_suite_id TEXT NOT NULL REFERENCES benchmark_suites(benchmark_suite_id),
    -- name: Human-readable batch title.
    name TEXT NOT NULL,
    -- objective_summary: Short goal statement for the benchmark campaign.
    objective_summary TEXT NOT NULL,
    -- execution_mode: Launch mode used to orchestrate the batch.
    execution_mode TEXT NOT NULL CHECK (execution_mode IN ('manual', 'scheduled', 'continuous')),
    -- schedule_state: Current scheduling state shown in operator views.
    schedule_state TEXT NOT NULL CHECK (schedule_state IN ('draft', 'queued', 'running', 'completed', 'failed')),
    -- started_at: Timestamp when the batch actually started executing.
    started_at TEXT,
    -- completed_at: Timestamp when the batch fully completed.
    completed_at TEXT,
    -- created_at: Timestamp when the batch definition was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the batch was last updated.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for cancelled or archived batches.
    deleted_at TEXT,
    -- version: Monotonic version counter for batch changes.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS inference_runs (
    -- inference_run_id: Stable identifier for a single benchmarked run.
    inference_run_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that owns the run.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- experiment_batch_id: Parent batch grouping the run.
    experiment_batch_id TEXT NOT NULL REFERENCES experiment_batches(experiment_batch_id),
    -- model_variant_id: Model variant evaluated by the run.
    model_variant_id TEXT NOT NULL REFERENCES model_variants(model_variant_id),
    -- benchmark_case_id: Benchmark case executed during the run.
    benchmark_case_id TEXT NOT NULL REFERENCES benchmark_cases(benchmark_case_id),
    -- hardware_config_id: Hardware topology used to serve the run.
    hardware_config_id TEXT NOT NULL REFERENCES hardware_configs(hardware_config_id),
    -- runtime_profile_id: Runtime profile used to serve the run.
    runtime_profile_id TEXT NOT NULL REFERENCES runtime_profiles(runtime_profile_id),
    -- initiated_by_user_id: User or operator who initiated the run.
    initiated_by_user_id TEXT NOT NULL REFERENCES users(user_id),
    -- primary_region_id: Region where the run primarily executed.
    primary_region_id TEXT NOT NULL REFERENCES regions(region_id),
    -- run_status: Execution status shown in the operator UI.
    run_status TEXT NOT NULL CHECK (run_status IN ('queued', 'running', 'completed', 'failed', 'cancelled')),
    -- started_at: Timestamp when the run entered active execution.
    started_at TEXT,
    -- finished_at: Timestamp when the run ended.
    finished_at TEXT,
    -- prompt_tokens: Total input tokens consumed across requests.
    prompt_tokens INTEGER NOT NULL DEFAULT 0,
    -- output_tokens: Total output tokens generated across requests.
    output_tokens INTEGER NOT NULL DEFAULT 0,
    -- total_cost_usd: Total compute or provider cost attributed to the run.
    total_cost_usd REAL NOT NULL DEFAULT 0,
    -- energy_kwh: Estimated energy consumption for the run.
    energy_kwh REAL NOT NULL DEFAULT 0,
    -- carbon_grams: Estimated carbon emitted by the run.
    carbon_grams REAL NOT NULL DEFAULT 0,
    -- request_count: Total request count processed in the run.
    request_count INTEGER NOT NULL DEFAULT 0,
    -- notes: Freeform analyst notes for the run.
    notes TEXT,
    -- created_at: Timestamp when the run record was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the run record last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for removed runs.
    deleted_at TEXT,
    -- version: Monotonic version counter for run updates.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS run_accelerators (
    -- run_accelerator_id: Stable identifier for one accelerator allocation inside a run.
    run_accelerator_id TEXT PRIMARY KEY,
    -- inference_run_id: Run that consumed the accelerator slot.
    inference_run_id TEXT NOT NULL REFERENCES inference_runs(inference_run_id),
    -- accelerator_sku_id: Accelerator SKU assigned to the run slot.
    accelerator_sku_id TEXT NOT NULL REFERENCES accelerator_skus(accelerator_sku_id),
    -- slot_index: Deterministic slot number inside the run topology.
    slot_index INTEGER NOT NULL,
    -- utilization_percent: Average utilization for the accelerator slot.
    utilization_percent REAL NOT NULL,
    -- max_temperature_c: Peak observed temperature for the slot.
    max_temperature_c REAL NOT NULL,
    -- power_draw_watts: Average power draw during the run.
    power_draw_watts REAL NOT NULL,
    -- created_at: Timestamp when the slot record was written.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the slot telemetry was last updated.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (inference_run_id, slot_index)
);

CREATE TABLE IF NOT EXISTS run_measurements (
    -- run_measurement_id: Stable identifier for a run-level measurement.
    run_measurement_id TEXT PRIMARY KEY,
    -- inference_run_id: Run that emitted the measurement.
    inference_run_id TEXT NOT NULL REFERENCES inference_runs(inference_run_id),
    -- measurement_scope: Scope such as latency, throughput, cost, or energy.
    measurement_scope TEXT NOT NULL,
    -- metric_name: Specific metric name inside the scope.
    metric_name TEXT NOT NULL,
    -- metric_unit: Human-readable unit label for the metric.
    metric_unit TEXT NOT NULL,
    -- min_value: Minimum observed value across the sample window.
    min_value REAL NOT NULL,
    -- p50_value: Median observed value across the sample window.
    p50_value REAL NOT NULL,
    -- p95_value: P95 observed value across the sample window.
    p95_value REAL NOT NULL,
    -- max_value: Maximum observed value across the sample window.
    max_value REAL NOT NULL,
    -- sample_size: Number of observations backing the metric.
    sample_size INTEGER NOT NULL,
    -- captured_at: Timestamp when the measurement snapshot was captured.
    captured_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS run_quality_scores (
    -- run_quality_score_id: Stable identifier for a run-to-metric score row.
    run_quality_score_id TEXT PRIMARY KEY,
    -- inference_run_id: Run evaluated by the score row.
    inference_run_id TEXT NOT NULL REFERENCES inference_runs(inference_run_id),
    -- quality_metric_id: Quality metric used to judge the run.
    quality_metric_id TEXT NOT NULL REFERENCES quality_metrics(quality_metric_id),
    -- raw_score: Native metric value before normalization.
    raw_score REAL NOT NULL,
    -- normalized_score: Normalized score used in cross-suite comparisons.
    normalized_score REAL NOT NULL,
    -- verdict_label: Human-readable verdict such as green, caution, or fail.
    verdict_label TEXT NOT NULL,
    -- confidence_percent: Confidence percentage attached to the score.
    confidence_percent REAL NOT NULL,
    -- created_at: Timestamp when the score was generated.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the score row was last updated.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (inference_run_id, quality_metric_id)
);

CREATE TABLE IF NOT EXISTS artifacts (
    -- artifact_id: Stable identifier for an output artifact from the run.
    artifact_id TEXT PRIMARY KEY,
    -- inference_run_id: Run that produced the artifact.
    inference_run_id TEXT NOT NULL REFERENCES inference_runs(inference_run_id),
    -- artifact_type: Artifact category such as trace, report, or log bundle.
    artifact_type TEXT NOT NULL,
    -- storage_uri: URI pointing to the artifact contents.
    storage_uri TEXT NOT NULL,
    -- checksum_sha256: Integrity checksum for reproducibility.
    checksum_sha256 TEXT NOT NULL,
    -- byte_size: Size of the artifact in bytes.
    byte_size INTEGER NOT NULL,
    -- format_label: File format or serialization label.
    format_label TEXT NOT NULL,
    -- retention_until: Timestamp when the artifact may be pruned.
    retention_until TEXT,
    -- created_at: Timestamp when the artifact record was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the artifact metadata last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS tags (
    -- tag_id: Stable identifier for a reusable run tag.
    tag_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that owns the tag taxonomy.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- slug: URL-safe tag key.
    slug TEXT NOT NULL,
    -- display_name: Human-readable tag label.
    display_name TEXT NOT NULL,
    -- color_hex: Hex color shown in UI chips.
    color_hex TEXT NOT NULL,
    -- tag_group: Grouping label for tag navigation.
    tag_group TEXT NOT NULL,
    -- created_at: Timestamp when the tag was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the tag metadata last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (workspace_id, slug)
);

CREATE TABLE IF NOT EXISTS run_tags (
    -- run_tag_id: Stable identifier for a run-to-tag join row.
    run_tag_id TEXT PRIMARY KEY,
    -- inference_run_id: Run receiving the tag.
    inference_run_id TEXT NOT NULL REFERENCES inference_runs(inference_run_id),
    -- tag_id: Tag attached to the run.
    tag_id TEXT NOT NULL REFERENCES tags(tag_id),
    -- tagged_by_user_id: User who applied the tag.
    tagged_by_user_id TEXT NOT NULL REFERENCES users(user_id),
    -- created_at: Timestamp when the tag was attached.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (inference_run_id, tag_id)
);

CREATE INDEX IF NOT EXISTS idx_batches_workspace ON experiment_batches(workspace_id);
CREATE INDEX IF NOT EXISTS idx_runs_workspace ON inference_runs(workspace_id);
CREATE INDEX IF NOT EXISTS idx_runs_batch ON inference_runs(experiment_batch_id);
CREATE INDEX IF NOT EXISTS idx_runs_model ON inference_runs(model_variant_id);
CREATE INDEX IF NOT EXISTS idx_runs_case ON inference_runs(benchmark_case_id);
CREATE INDEX IF NOT EXISTS idx_runs_hardware ON inference_runs(hardware_config_id);
CREATE INDEX IF NOT EXISTS idx_run_measurements_run ON run_measurements(inference_run_id);
CREATE INDEX IF NOT EXISTS idx_run_quality_scores_run ON run_quality_scores(inference_run_id);
CREATE INDEX IF NOT EXISTS idx_artifacts_run ON artifacts(inference_run_id);
CREATE INDEX IF NOT EXISTS idx_run_tags_run ON run_tags(inference_run_id);
