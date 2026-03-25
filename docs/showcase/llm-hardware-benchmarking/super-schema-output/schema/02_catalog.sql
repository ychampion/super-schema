PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS regions (
    -- region_id: Stable identifier for a cloud or colo region.
    region_id TEXT PRIMARY KEY,
    -- cloud_name: Infrastructure provider or colocation label.
    cloud_name TEXT NOT NULL,
    -- region_code: Compact region code used by APIs and filters.
    region_code TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable region label.
    display_name TEXT NOT NULL,
    -- carbon_intensity_gco2: Estimated grams of CO2 per kWh in the region.
    carbon_intensity_gco2 REAL NOT NULL,
    -- avg_energy_cost_usd_kwh: Estimated energy cost for sustainability rollups.
    avg_energy_cost_usd_kwh REAL NOT NULL,
    -- created_at: Timestamp when the region record was first added.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the region record was last refreshed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS accelerator_vendors (
    -- accelerator_vendor_id: Stable identifier for an accelerator manufacturer or cloud vendor.
    accelerator_vendor_id TEXT PRIMARY KEY,
    -- slug: URL-safe handle for the vendor.
    slug TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable vendor name.
    display_name TEXT NOT NULL,
    -- vendor_type: Category of vendor relationship.
    vendor_type TEXT NOT NULL CHECK (vendor_type IN ('chipmaker', 'cloud', 'system-integrator')),
    -- headquarters_region: Home geography used in procurement reporting.
    headquarters_region TEXT NOT NULL,
    -- support_tier: Internal support posture for the vendor.
    support_tier TEXT NOT NULL DEFAULT 'strategic',
    -- created_at: Timestamp when the vendor was registered.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the vendor record last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS accelerator_skus (
    -- accelerator_sku_id: Stable identifier for a purchasable accelerator SKU.
    accelerator_sku_id TEXT PRIMARY KEY,
    -- accelerator_vendor_id: Vendor that manufactures or sells the SKU.
    accelerator_vendor_id TEXT NOT NULL REFERENCES accelerator_vendors(accelerator_vendor_id),
    -- slug: URL-safe handle for the SKU.
    slug TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable accelerator model label.
    display_name TEXT NOT NULL,
    -- generation_label: Commercial generation name such as H100 or MI300X.
    generation_label TEXT NOT NULL,
    -- memory_gb: On-device memory capacity in gigabytes.
    memory_gb INTEGER NOT NULL,
    -- interconnect_label: Interconnect family or topology name.
    interconnect_label TEXT NOT NULL,
    -- tdp_watts: Thermal design power for rough energy planning.
    tdp_watts INTEGER NOT NULL,
    -- list_price_usd: Approximate list price or reserved hourly equivalent.
    list_price_usd REAL NOT NULL,
    -- created_at: Timestamp when the SKU was added to the catalog.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the SKU metadata last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for retired accelerator SKUs.
    deleted_at TEXT,
    -- version: Monotonic version counter for catalog refreshes.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS model_families (
    -- model_family_id: Stable identifier for a model family spanning multiple variants.
    model_family_id TEXT PRIMARY KEY,
    -- organization_id: Publisher or owner of the model family.
    organization_id TEXT NOT NULL REFERENCES organizations(organization_id),
    -- slug: URL-safe handle for the family page.
    slug TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable family name shown in scorecards.
    display_name TEXT NOT NULL,
    -- provider_name: Public provider or vendor label.
    provider_name TEXT NOT NULL,
    -- architecture_type: High-level architecture class for filtering and comparison.
    architecture_type TEXT NOT NULL,
    -- parameter_bucket: Compact size grouping for quick comparisons.
    parameter_bucket TEXT NOT NULL,
    -- context_window_tokens: Default maximum context window in tokens.
    context_window_tokens INTEGER NOT NULL,
    -- release_date: Public release date of the model family.
    release_date TEXT,
    -- created_at: Timestamp when the family was added to the registry.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the family metadata last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for deprecated families.
    deleted_at TEXT,
    -- version: Monotonic version counter for family metadata.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS model_variants (
    -- model_variant_id: Stable identifier for a deployable variant of a model family.
    model_variant_id TEXT PRIMARY KEY,
    -- model_family_id: Parent model family for the variant.
    model_family_id TEXT NOT NULL REFERENCES model_families(model_family_id),
    -- benchmark_label: Short label used in leaderboards and charts.
    benchmark_label TEXT NOT NULL,
    -- parameter_count_billions: Approximate model parameter count in billions.
    parameter_count_billions REAL NOT NULL,
    -- quantization_mode: Quantization or weight precision strategy.
    quantization_mode TEXT NOT NULL,
    -- serving_precision: Runtime precision setting expected during serving.
    serving_precision TEXT NOT NULL,
    -- tokenizer_family: Tokenizer family used to interpret prompts.
    tokenizer_family TEXT NOT NULL,
    -- input_price_per_mtok: Estimated input token price for cost normalization.
    input_price_per_mtok REAL NOT NULL,
    -- output_price_per_mtok: Estimated output token price for cost normalization.
    output_price_per_mtok REAL NOT NULL,
    -- max_batch_size: Recommended maximum batch size before quality degrades.
    max_batch_size INTEGER NOT NULL,
    -- created_at: Timestamp when the variant was registered.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the variant metadata last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for retired variants.
    deleted_at TEXT,
    -- version: Monotonic version counter for variant metadata.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS datasets (
    -- dataset_id: Stable identifier for an evaluation dataset.
    dataset_id TEXT PRIMARY KEY,
    -- slug: URL-safe handle for the dataset.
    slug TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable dataset label.
    display_name TEXT NOT NULL,
    -- domain_focus: Benchmark focus area such as coding or retrieval.
    domain_focus TEXT NOT NULL,
    -- license_label: Dataset license relevant to legal review.
    license_label TEXT NOT NULL,
    -- modality: Input modality supported by the dataset.
    modality TEXT NOT NULL,
    -- sample_count: Approximate number of benchmarkable samples.
    sample_count INTEGER NOT NULL,
    -- language_profile: Language or locale coverage summary.
    language_profile TEXT NOT NULL,
    -- freshness_date: Date when the dataset contents were last refreshed.
    freshness_date TEXT,
    -- created_at: Timestamp when the dataset was added to the catalog.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the dataset metadata last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS benchmark_suites (
    -- benchmark_suite_id: Stable identifier for a benchmark suite.
    benchmark_suite_id TEXT PRIMARY KEY,
    -- organization_id: Owner or curator of the benchmark suite.
    organization_id TEXT NOT NULL REFERENCES organizations(organization_id),
    -- slug: URL-safe handle for the suite.
    slug TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable benchmark suite name.
    display_name TEXT NOT NULL,
    -- category: High-level benchmark category used in navigation.
    category TEXT NOT NULL,
    -- scoring_unit: Unit used by the suite for headline scoring.
    scoring_unit TEXT NOT NULL,
    -- cadence_label: Expected cadence for refreshing the suite.
    cadence_label TEXT NOT NULL,
    -- owner_org: Public owner string shown in documentation.
    owner_org TEXT NOT NULL,
    -- created_at: Timestamp when the suite was added to the platform.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the suite definition last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for retired benchmark suites.
    deleted_at TEXT,
    -- version: Monotonic version counter for suite definitions.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS benchmark_cases (
    -- benchmark_case_id: Stable identifier for a single benchmark case inside a suite.
    benchmark_case_id TEXT PRIMARY KEY,
    -- benchmark_suite_id: Parent benchmark suite for the case.
    benchmark_suite_id TEXT NOT NULL REFERENCES benchmark_suites(benchmark_suite_id),
    -- dataset_id: Dataset used to ground the benchmark case.
    dataset_id TEXT NOT NULL REFERENCES datasets(dataset_id),
    -- slug: URL-safe handle for the case.
    slug TEXT NOT NULL UNIQUE,
    -- title: Human-readable case name.
    title TEXT NOT NULL,
    -- task_type: Task family executed by the benchmark case.
    task_type TEXT NOT NULL,
    -- target_latency_ms: Recommended latency target for green scoring.
    target_latency_ms REAL NOT NULL,
    -- target_quality_score: Recommended quality target for green scoring.
    target_quality_score REAL NOT NULL,
    -- prompt_template: Canonical prompt skeleton used by the evaluator.
    prompt_template TEXT NOT NULL,
    -- created_at: Timestamp when the case was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the case definition last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for deprecated cases.
    deleted_at TEXT,
    -- version: Monotonic version counter for case changes.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS quality_metrics (
    -- quality_metric_id: Stable identifier for a normalized quality metric.
    quality_metric_id TEXT PRIMARY KEY,
    -- benchmark_suite_id: Benchmark suite that defines the metric.
    benchmark_suite_id TEXT NOT NULL REFERENCES benchmark_suites(benchmark_suite_id),
    -- slug: URL-safe metric key.
    slug TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable metric label.
    display_name TEXT NOT NULL,
    -- score_direction: Indicates whether higher or lower scores are better.
    score_direction TEXT NOT NULL CHECK (score_direction IN ('higher-is-better', 'lower-is-better')),
    -- lower_bound: Lower numeric bound for normalization.
    lower_bound REAL NOT NULL,
    -- upper_bound: Upper numeric bound for normalization.
    upper_bound REAL NOT NULL,
    -- aggregation_method: Rollup method used in scorecards.
    aggregation_method TEXT NOT NULL,
    -- created_at: Timestamp when the metric definition was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the metric definition last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS software_stacks (
    -- software_stack_id: Stable identifier for a pinned inference software stack.
    software_stack_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that owns the stack preset.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- slug: URL-safe handle for the stack.
    slug TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable name for the software stack.
    display_name TEXT NOT NULL,
    -- framework_name: Inference framework or serving layer.
    framework_name TEXT NOT NULL,
    -- framework_version: Pinned version of the inference framework.
    framework_version TEXT NOT NULL,
    -- driver_version: Runtime driver version required by the stack.
    driver_version TEXT NOT NULL,
    -- cuda_version: CUDA or runtime acceleration version used by the stack.
    cuda_version TEXT NOT NULL,
    -- container_image: Base container image digest or tag.
    container_image TEXT NOT NULL,
    -- created_at: Timestamp when the software stack was registered.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the stack metadata last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for retired stack presets.
    deleted_at TEXT,
    -- version: Monotonic version counter for stack updates.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS runtime_profiles (
    -- runtime_profile_id: Stable identifier for a serving runtime preset.
    runtime_profile_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that owns the profile.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- software_stack_id: Software stack required by this runtime profile.
    software_stack_id TEXT NOT NULL REFERENCES software_stacks(software_stack_id),
    -- slug: URL-safe handle for the runtime profile.
    slug TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable runtime preset label.
    display_name TEXT NOT NULL,
    -- batch_size: Target batch size used during inference.
    batch_size INTEGER NOT NULL,
    -- concurrency_level: Maximum simultaneous requests allowed in the preset.
    concurrency_level INTEGER NOT NULL,
    -- sequence_length_tokens: Maximum request length expected by the preset.
    sequence_length_tokens INTEGER NOT NULL,
    -- kv_cache_policy: Key-value cache strategy used by the preset.
    kv_cache_policy TEXT NOT NULL,
    -- speculative_decoding: Toggle or strategy label for speculative decoding.
    speculative_decoding TEXT NOT NULL,
    -- created_at: Timestamp when the runtime profile was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the profile last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for deprecated profiles.
    deleted_at TEXT,
    -- version: Monotonic version counter for runtime changes.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS hardware_configs (
    -- hardware_config_id: Stable identifier for a repeatable hardware topology.
    hardware_config_id TEXT PRIMARY KEY,
    -- workspace_id: Workspace that owns the hardware preset.
    workspace_id TEXT NOT NULL REFERENCES workspaces(workspace_id),
    -- region_id: Region where the topology is typically deployed.
    region_id TEXT NOT NULL REFERENCES regions(region_id),
    -- base_accelerator_sku_id: Primary accelerator SKU expected in the topology.
    base_accelerator_sku_id TEXT NOT NULL REFERENCES accelerator_skus(accelerator_sku_id),
    -- slug: URL-safe handle for the hardware configuration.
    slug TEXT NOT NULL UNIQUE,
    -- display_name: Human-readable topology label.
    display_name TEXT NOT NULL,
    -- topology_label: Text summary of node and rack topology.
    topology_label TEXT NOT NULL,
    -- accelerator_count: Total accelerator count in the topology.
    accelerator_count INTEGER NOT NULL,
    -- host_cpu_model: CPU platform paired with the accelerators.
    host_cpu_model TEXT NOT NULL,
    -- host_memory_gb: System RAM available to the host platform.
    host_memory_gb INTEGER NOT NULL,
    -- storage_profile: Storage tier and local scratch characteristics.
    storage_profile TEXT NOT NULL,
    -- network_profile: Network shape or bandwidth tier for the topology.
    network_profile TEXT NOT NULL,
    -- created_at: Timestamp when the hardware config was created.
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- updated_at: Timestamp when the hardware config last changed.
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- deleted_at: Soft delete marker for deprecated topologies.
    deleted_at TEXT,
    -- version: Monotonic version counter for topology edits.
    version INTEGER NOT NULL DEFAULT 1
);

CREATE INDEX IF NOT EXISTS idx_accelerator_skus_vendor ON accelerator_skus(accelerator_vendor_id);
CREATE INDEX IF NOT EXISTS idx_model_variants_family ON model_variants(model_family_id);
CREATE INDEX IF NOT EXISTS idx_benchmark_cases_suite ON benchmark_cases(benchmark_suite_id);
CREATE INDEX IF NOT EXISTS idx_benchmark_cases_dataset ON benchmark_cases(dataset_id);
CREATE INDEX IF NOT EXISTS idx_quality_metrics_suite ON quality_metrics(benchmark_suite_id);
CREATE INDEX IF NOT EXISTS idx_software_stacks_workspace ON software_stacks(workspace_id);
CREATE INDEX IF NOT EXISTS idx_runtime_profiles_workspace ON runtime_profiles(workspace_id);
CREATE INDEX IF NOT EXISTS idx_runtime_profiles_stack ON runtime_profiles(software_stack_id);
CREATE INDEX IF NOT EXISTS idx_hardware_configs_workspace ON hardware_configs(workspace_id);
CREATE INDEX IF NOT EXISTS idx_hardware_configs_region ON hardware_configs(region_id);
