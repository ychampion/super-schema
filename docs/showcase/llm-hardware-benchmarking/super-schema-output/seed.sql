PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;

INSERT INTO organizations (
    organization_id,
    slug,
    name,
    organization_type,
    headquarters_region,
    website_url,
    billing_tier
) VALUES
    ('org_001', 'ychampion-labs', 'YChampion Labs', 'internal', 'US', 'https://github.com/ychampion', 'enterprise'),
    ('org_002', 'openweights', 'OpenWeights Collective', 'vendor', 'US', 'https://example.com/openweights', 'growth'),
    ('org_003', 'inference-guild', 'Inference Guild', 'research-lab', 'EU', 'https://example.com/inference-guild', 'growth');

INSERT INTO users (
    user_id,
    organization_id,
    email,
    full_name,
    role_label,
    avatar_url,
    last_active_at
) VALUES
    ('user_001', 'org_001', 'yash@ychampion.ai', 'Yash Champion', 'Platform Lead', 'https://i.pravatar.cc/80?img=1', '2026-03-25T14:10:00Z'),
    ('user_002', 'org_001', 'maya@ychampion.ai', 'Maya Ortiz', 'Benchmark PM', 'https://i.pravatar.cc/80?img=2', '2026-03-25T15:35:00Z'),
    ('user_003', 'org_001', 'kevin@ychampion.ai', 'Kevin Liu', 'Infra Engineer', 'https://i.pravatar.cc/80?img=3', '2026-03-25T15:05:00Z'),
    ('user_004', 'org_001', 'anika@ychampion.ai', 'Anika Rao', 'Applied Scientist', 'https://i.pravatar.cc/80?img=4', '2026-03-25T13:22:00Z'),
    ('user_005', 'org_002', 'sara@openweights.dev', 'Sara Kim', 'Partner Architect', 'https://i.pravatar.cc/80?img=5', '2026-03-25T12:48:00Z'),
    ('user_006', 'org_002', 'owen@openweights.dev', 'Owen Clarke', 'Solutions Engineer', 'https://i.pravatar.cc/80?img=6', '2026-03-25T10:14:00Z'),
    ('user_007', 'org_003', 'lena@inferenceguild.org', 'Lena Weiss', 'Research Lead', 'https://i.pravatar.cc/80?img=7', '2026-03-25T11:50:00Z'),
    ('user_008', 'org_003', 'pranav@inferenceguild.org', 'Pranav Menon', 'Evaluator', 'https://i.pravatar.cc/80?img=8', '2026-03-25T09:40:00Z');

INSERT INTO workspaces (
    workspace_id,
    organization_id,
    owner_user_id,
    slug,
    name,
    default_currency,
    visibility
) VALUES
    ('ws_001', 'org_001', 'user_001', 'frontier-lab', 'Frontier Lab', 'USD', 'organization'),
    ('ws_002', 'org_001', 'user_002', 'cloud-cost-lab', 'Cloud Cost Lab', 'USD', 'team'),
    ('ws_003', 'org_003', 'user_007', 'red-team-qa', 'Red Team QA', 'EUR', 'team');

INSERT INTO workspace_members (
    workspace_member_id,
    workspace_id,
    user_id,
    membership_role,
    joined_at,
    notification_pref
) VALUES
    ('wm_001', 'ws_001', 'user_001', 'owner', '2026-03-01T09:00:00Z', 'all'),
    ('wm_002', 'ws_001', 'user_002', 'editor', '2026-03-02T09:00:00Z', 'important-only'),
    ('wm_003', 'ws_001', 'user_003', 'analyst', '2026-03-03T09:00:00Z', 'important-only'),
    ('wm_004', 'ws_001', 'user_004', 'analyst', '2026-03-04T09:00:00Z', 'all'),
    ('wm_005', 'ws_002', 'user_002', 'owner', '2026-03-01T09:00:00Z', 'all'),
    ('wm_006', 'ws_002', 'user_003', 'editor', '2026-03-02T09:00:00Z', 'important-only'),
    ('wm_007', 'ws_002', 'user_005', 'viewer', '2026-03-04T09:00:00Z', 'digest'),
    ('wm_008', 'ws_003', 'user_007', 'owner', '2026-03-01T09:00:00Z', 'all'),
    ('wm_009', 'ws_003', 'user_008', 'editor', '2026-03-04T09:00:00Z', 'all');

INSERT INTO dashboards (
    dashboard_id,
    workspace_id,
    created_by_user_id,
    name,
    layout_mode,
    audience_label,
    refresh_interval_minutes
) VALUES
    ('dash_001', 'ws_001', 'user_001', 'Fleet Command', 'scoreboard', 'operators', 5),
    ('dash_002', 'ws_002', 'user_002', 'Cost and Throughput Radar', 'executive', 'finance', 15),
    ('dash_003', 'ws_003', 'user_007', 'Evaluation Quality Lab', 'research', 'research', 10);

INSERT INTO saved_views (
    saved_view_id,
    workspace_id,
    owner_user_id,
    name,
    entity_scope,
    filter_json,
    sort_json,
    is_default
) VALUES
    ('view_001', 'ws_001', 'user_001', 'Frontier winners', 'runs', '{"status":["completed"],"tag":["breakthrough"]}', '{"field":"avg_quality_score","direction":"desc"}', 1),
    ('view_002', 'ws_001', 'user_003', 'Latency regressions', 'runs', '{"status":["completed"],"alert":"critical"}', '{"field":"latency_p95_ms","direction":"desc"}', 0),
    ('view_003', 'ws_002', 'user_002', 'Budget burners', 'runs', '{"costBand":["high"]}', '{"field":"total_cost_usd","direction":"desc"}', 1),
    ('view_004', 'ws_002', 'user_005', 'Multi-region spread', 'hardware', '{"regions":["us-east-1","eu-west-1"]}', '{"field":"accelerator_count","direction":"desc"}', 0),
    ('view_005', 'ws_003', 'user_007', 'Hallucination watch', 'scores', '{"metric":["hallucination-rate"]}', '{"field":"normalized_score","direction":"asc"}', 1),
    ('view_006', 'ws_003', 'user_008', 'Long context stress', 'runs', '{"suite":["long-context"]}', '{"field":"request_count","direction":"desc"}', 0);

INSERT INTO dashboard_widgets (
    dashboard_widget_id,
    dashboard_id,
    saved_view_id,
    widget_type,
    title,
    metric_source,
    position_x,
    position_y,
    width_units,
    height_units,
    config_json
) VALUES
    ('widget_001', 'dash_001', 'view_001', 'kpi', 'Top score', 'v_run_scorecards.avg_quality_score', 0, 0, 4, 2, '{"format":"score"}'),
    ('widget_002', 'dash_001', 'view_002', 'line', 'Latency drift', 'run_measurements.latency_p95', 4, 0, 8, 3, '{"color":"#0f766e"}'),
    ('widget_003', 'dash_001', NULL, 'table', 'Live runs', 'inference_runs', 0, 2, 12, 4, '{"columns":["model","hardware","status"]}'),
    ('widget_004', 'dash_002', 'view_003', 'bar', 'Spend by workspace', 'v_workspace_daily_rollups.total_cost_usd', 0, 0, 6, 3, '{"stacked":true}'),
    ('widget_005', 'dash_002', 'view_004', 'heatmap', 'Region pressure', 'hardware_configs.region_id', 6, 0, 6, 3, '{"legend":"accelerators"}'),
    ('widget_006', 'dash_002', NULL, 'table', 'Costliest runs', 'v_run_scorecards', 0, 3, 12, 4, '{"sort":"desc"}'),
    ('widget_007', 'dash_003', 'view_005', 'kpi', 'Hallucination floor', 'run_quality_scores.normalized_score', 0, 0, 4, 2, '{"goal":"lower"}'),
    ('widget_008', 'dash_003', 'view_006', 'scatter', 'Context vs quality', 'v_model_hardware_leaderboard', 4, 0, 8, 3, '{"x":"tokens","y":"quality"}'),
    ('widget_009', 'dash_003', NULL, 'table', 'Reviewer queue', 'audit_log', 0, 3, 12, 4, '{"columns":["actor","entity","action"]}');

INSERT INTO alerts (
    alert_id,
    workspace_id,
    dashboard_id,
    metric_scope,
    condition_operator,
    threshold_value,
    severity,
    delivery_channel,
    is_enabled,
    triggered_at
) VALUES
    ('alert_001', 'ws_001', 'dash_001', 'latency_p95_ms', '>', '90', 'critical', 'slack', 1, '2026-03-25T10:40:00Z'),
    ('alert_002', 'ws_001', 'dash_001', 'avg_quality_score', '<', '0.78', 'warning', 'in-app', 1, '2026-03-24T18:12:00Z'),
    ('alert_003', 'ws_002', 'dash_002', 'total_cost_usd', '>', '1200', 'warning', 'email', 1, '2026-03-25T09:30:00Z'),
    ('alert_004', 'ws_003', 'dash_003', 'hallucination_rate', '>', '0.12', 'critical', 'webhook', 1, '2026-03-25T08:22:00Z');

INSERT INTO audit_log (
    audit_log_id,
    workspace_id,
    actor_user_id,
    entity_type,
    entity_id,
    action_name,
    action_payload,
    ip_address,
    created_at
) VALUES
    ('audit_001', 'ws_001', 'user_001', 'dashboard', 'dash_001', 'dashboard.updated', '{"field":"layout_mode","from":"table","to":"scoreboard"}', '10.0.0.2', '2026-03-20T09:30:00Z'),
    ('audit_002', 'ws_001', 'user_003', 'runtime_profile', 'profile_002', 'runtime.updated', '{"field":"batch_size","from":16,"to":24}', '10.0.0.3', '2026-03-21T11:12:00Z'),
    ('audit_003', 'ws_002', 'user_002', 'alert', 'alert_003', 'alert.created', '{"severity":"warning"}', '10.0.0.4', '2026-03-22T14:00:00Z'),
    ('audit_004', 'ws_003', 'user_007', 'saved_view', 'view_005', 'view.created', '{"scope":"scores"}', '10.0.0.7', '2026-03-23T10:10:00Z'),
    ('audit_005', 'ws_001', 'user_004', 'tag', 'tag_001', 'tag.applied', '{"run":"run_014"}', '10.0.0.8', '2026-03-24T07:15:00Z'),
    ('audit_006', 'ws_002', 'user_005', 'workspace_member', 'wm_007', 'membership.added', '{"role":"viewer"}', '10.0.0.9', '2026-03-24T08:35:00Z'),
    ('audit_007', 'ws_003', 'user_008', 'benchmark_case', 'case_010', 'case.updated', '{"field":"target_latency_ms","to":65}', '10.0.1.1', '2026-03-24T16:42:00Z'),
    ('audit_008', 'ws_001', 'user_001', 'hardware_config', 'hw_003', 'hardware.created', '{"sku":"sku_002"}', '10.0.1.2', '2026-03-25T07:55:00Z');

INSERT INTO regions (
    region_id,
    cloud_name,
    region_code,
    display_name,
    carbon_intensity_gco2,
    avg_energy_cost_usd_kwh
) VALUES
    ('region_001', 'AWS', 'us-east-1', 'US East (N. Virginia)', 402, 0.12),
    ('region_002', 'AWS', 'us-west-2', 'US West (Oregon)', 182, 0.09),
    ('region_003', 'Azure', 'eu-west-1', 'EU West (Ireland)', 245, 0.16),
    ('region_004', 'GCP', 'asia-south1', 'Asia South (Mumbai)', 611, 0.11);

INSERT INTO accelerator_vendors (
    accelerator_vendor_id,
    slug,
    display_name,
    vendor_type,
    headquarters_region,
    support_tier
) VALUES
    ('vendor_001', 'nvidia', 'NVIDIA', 'chipmaker', 'US', 'strategic'),
    ('vendor_002', 'amd', 'AMD', 'chipmaker', 'US', 'strategic'),
    ('vendor_003', 'google-cloud', 'Google Cloud', 'cloud', 'US', 'partner'),
    ('vendor_004', 'coreweave', 'CoreWeave', 'system-integrator', 'US', 'partner');

INSERT INTO accelerator_skus (
    accelerator_sku_id,
    accelerator_vendor_id,
    slug,
    display_name,
    generation_label,
    memory_gb,
    interconnect_label,
    tdp_watts,
    list_price_usd
) VALUES
    ('sku_001', 'vendor_001', 'h100-sxm', 'H100 SXM', 'H100', 80, 'NVLink 4', 700, 34000),
    ('sku_002', 'vendor_001', 'h200-sxm', 'H200 SXM', 'H200', 141, 'NVLink 4', 700, 39000),
    ('sku_003', 'vendor_001', 'b200', 'B200', 'Blackwell B200', 192, 'NVLink 5', 1000, 45000),
    ('sku_004', 'vendor_001', 'l40s', 'L40S', 'L40S', 48, 'PCIe Gen4', 350, 7800),
    ('sku_005', 'vendor_002', 'mi300x', 'MI300X', 'MI300X', 192, 'Infinity Fabric', 750, 32000),
    ('sku_006', 'vendor_003', 'tpu-v5e', 'TPU v5e', 'TPU v5e', 96, 'TPU Interconnect', 450, 12000),
    ('sku_007', 'vendor_003', 'tpu-v6e', 'TPU v6e', 'TPU v6e', 128, 'TPU Interconnect', 500, 18000),
    ('sku_008', 'vendor_004', 'gb200-nvl72', 'GB200 NVL72', 'GB200', 185, 'NVLink 5', 1100, 62000);

INSERT INTO model_families (
    model_family_id,
    organization_id,
    slug,
    display_name,
    provider_name,
    architecture_type,
    parameter_bucket,
    context_window_tokens,
    release_date
) VALUES
    ('family_001', 'org_001', 'champion-ultra', 'Champion Ultra', 'YChampion', 'dense-transformer', '70b', 200000, '2026-02-11'),
    ('family_002', 'org_002', 'openweights-chat', 'OpenWeights Chat', 'OpenWeights', 'mixture-of-experts', '120b', 131072, '2025-11-02'),
    ('family_003', 'org_002', 'openweights-code', 'OpenWeights Code', 'OpenWeights', 'dense-transformer', '34b', 65536, '2025-12-09'),
    ('family_004', 'org_003', 'guild-reasoning', 'Guild Reasoning', 'Inference Guild', 'dense-transformer', '14b', 64000, '2026-01-17'),
    ('family_005', 'org_001', 'champion-vision', 'Champion Vision', 'YChampion', 'vision-language', '32b', 32768, '2026-01-08'),
    ('family_006', 'org_003', 'guild-long-context', 'Guild Long Context', 'Inference Guild', 'hybrid-transformer', '48b', 1000000, '2026-02-21');

INSERT INTO model_variants (
    model_variant_id,
    model_family_id,
    benchmark_label,
    parameter_count_billions,
    quantization_mode,
    serving_precision,
    tokenizer_family,
    input_price_per_mtok,
    output_price_per_mtok,
    max_batch_size
) VALUES
    ('variant_001', 'family_001', 'Champion Ultra FP16', 70, 'none', 'fp16', 'sentencepiece', 3.2, 12.8, 32),
    ('variant_002', 'family_001', 'Champion Ultra INT8', 70, 'int8', 'int8', 'sentencepiece', 2.3, 8.6, 48),
    ('variant_003', 'family_002', 'OpenWeights Chat BF16', 120, 'none', 'bf16', 'sentencepiece', 2.7, 10.2, 24),
    ('variant_004', 'family_002', 'OpenWeights Chat AWQ', 120, 'awq', 'int4', 'sentencepiece', 1.8, 7.1, 40),
    ('variant_005', 'family_003', 'OpenWeights Code FP8', 34, 'fp8', 'fp8', 'tiktoken', 1.9, 6.4, 64),
    ('variant_006', 'family_003', 'OpenWeights Code INT4', 34, 'gptq', 'int4', 'tiktoken', 1.2, 4.8, 72),
    ('variant_007', 'family_004', 'Guild Reasoning BF16', 14, 'none', 'bf16', 'wordpiece', 1.1, 3.9, 96),
    ('variant_008', 'family_004', 'Guild Reasoning INT8', 14, 'int8', 'int8', 'wordpiece', 0.9, 3.1, 112),
    ('variant_009', 'family_005', 'Champion Vision FP16', 32, 'none', 'fp16', 'multimodal-bpe', 2.4, 8.9, 24),
    ('variant_010', 'family_005', 'Champion Vision INT8', 32, 'int8', 'int8', 'multimodal-bpe', 1.6, 6.2, 36),
    ('variant_011', 'family_006', 'Guild Long Context BF16', 48, 'none', 'bf16', 'sentencepiece', 2.1, 7.7, 20),
    ('variant_012', 'family_006', 'Guild Long Context INT4', 48, 'awq', 'int4', 'sentencepiece', 1.4, 5.1, 36);

INSERT INTO datasets (
    dataset_id,
    slug,
    display_name,
    domain_focus,
    license_label,
    modality,
    sample_count,
    language_profile,
    freshness_date
) VALUES
    ('dataset_001', 'arena-hard-pro', 'Arena Hard Pro', 'chat-quality', 'CC-BY-4.0', 'text', 8200, 'multilingual', '2026-03-01'),
    ('dataset_002', 'humaneval-plus', 'HumanEval Plus', 'code-generation', 'MIT', 'text', 2700, 'english', '2026-02-11'),
    ('dataset_003', 'rag-truth-extended', 'RAG Truth Extended', 'grounding', 'Apache-2.0', 'text', 5100, 'english', '2026-02-24'),
    ('dataset_004', 'longbench-pro', 'LongBench Pro', 'long-context', 'CC-BY-SA-4.0', 'text', 6100, 'english + chinese', '2026-03-05'),
    ('dataset_005', 'docs-qa-enterprise', 'Docs QA Enterprise', 'retrieval', 'Commercial', 'text', 9500, 'multilingual', '2026-03-08'),
    ('dataset_006', 'vision-prompt-pack', 'Vision Prompt Pack', 'vision-language', 'CC-BY-4.0', 'multimodal', 3200, 'multilingual', '2026-02-16');

INSERT INTO benchmark_suites (
    benchmark_suite_id,
    organization_id,
    slug,
    display_name,
    category,
    scoring_unit,
    cadence_label,
    owner_org
) VALUES
    ('suite_001', 'org_001', 'chat-quality', 'Chat Quality', 'assistant', 'normalized_score', 'daily', 'YChampion Labs'),
    ('suite_002', 'org_002', 'code-speed', 'Code Speed', 'coding', 'pass_rate', 'daily', 'OpenWeights Collective'),
    ('suite_003', 'org_003', 'rag-grounding', 'RAG Grounding', 'retrieval', 'grounding_score', 'hourly', 'Inference Guild'),
    ('suite_004', 'org_003', 'long-context', 'Long Context', 'memory', 'recall_score', 'daily', 'Inference Guild');

INSERT INTO benchmark_cases (
    benchmark_case_id,
    benchmark_suite_id,
    dataset_id,
    slug,
    title,
    task_type,
    target_latency_ms,
    target_quality_score,
    prompt_template
) VALUES
    ('case_001', 'suite_001', 'dataset_001', 'chat-helpfulness', 'Chat Helpfulness', 'chat', 90, 0.86, 'Answer the user clearly and safely.'),
    ('case_002', 'suite_001', 'dataset_001', 'chat-citation', 'Chat Citation Fidelity', 'chat', 95, 0.84, 'Cite grounded evidence in each answer.'),
    ('case_003', 'suite_001', 'dataset_006', 'multimodal-vision-assist', 'Multimodal Vision Assist', 'multimodal', 120, 0.82, 'Answer using the attached image and prompt.'),
    ('case_004', 'suite_002', 'dataset_002', 'code-pass-rate', 'Code Pass Rate', 'code', 110, 0.88, 'Return only compilable code.'),
    ('case_005', 'suite_002', 'dataset_002', 'code-refactor', 'Code Refactor Stability', 'code', 105, 0.83, 'Refactor without changing behavior.'),
    ('case_006', 'suite_002', 'dataset_002', 'code-debug', 'Code Debug Turnaround', 'code', 100, 0.8, 'Fix the bug and explain the root cause.'),
    ('case_007', 'suite_003', 'dataset_003', 'rag-grounded-answer', 'Grounded Answer Accuracy', 'retrieval', 85, 0.87, 'Answer using only retrieved passages.'),
    ('case_008', 'suite_003', 'dataset_005', 'docs-enterprise-search', 'Enterprise Docs Search', 'retrieval', 92, 0.85, 'Use document snippets to answer precisely.'),
    ('case_009', 'suite_003', 'dataset_003', 'hallucination-guard', 'Hallucination Guard', 'retrieval', 80, 0.89, 'Return uncertainty when evidence is weak.'),
    ('case_010', 'suite_004', 'dataset_004', 'long-context-needle', 'Needle in Haystack', 'long-context', 130, 0.84, 'Recover a key fact from a long transcript.'),
    ('case_011', 'suite_004', 'dataset_004', 'million-token-summary', 'Million Token Summary', 'long-context', 150, 0.81, 'Summarize a million-token context window.'),
    ('case_012', 'suite_004', 'dataset_005', 'agentic-rag-memory', 'Agentic Memory Relay', 'long-context', 140, 0.83, 'Carry facts across chained retrieval steps.');

INSERT INTO quality_metrics (
    quality_metric_id,
    benchmark_suite_id,
    slug,
    display_name,
    score_direction,
    lower_bound,
    upper_bound,
    aggregation_method
) VALUES
    ('metric_001', 'suite_001', 'helpfulness', 'Helpfulness', 'higher-is-better', 0, 1, 'mean'),
    ('metric_002', 'suite_001', 'factuality', 'Factuality', 'higher-is-better', 0, 1, 'mean'),
    ('metric_003', 'suite_002', 'code-pass-rate', 'Code Pass Rate', 'higher-is-better', 0, 1, 'mean'),
    ('metric_004', 'suite_002', 'latency-efficiency', 'Latency Efficiency', 'higher-is-better', 0, 1, 'mean'),
    ('metric_005', 'suite_003', 'grounding-precision', 'Grounding Precision', 'higher-is-better', 0, 1, 'mean'),
    ('metric_006', 'suite_003', 'hallucination-rate', 'Hallucination Rate', 'lower-is-better', 0, 1, 'mean'),
    ('metric_007', 'suite_004', 'context-recall', 'Context Recall', 'higher-is-better', 0, 1, 'mean'),
    ('metric_008', 'suite_004', 'cost-efficiency', 'Cost Efficiency', 'higher-is-better', 0, 1, 'mean');

INSERT INTO software_stacks (
    software_stack_id,
    workspace_id,
    slug,
    display_name,
    framework_name,
    framework_version,
    driver_version,
    cuda_version,
    container_image
) VALUES
    ('stack_001', 'ws_001', 'vllm-0-6-hopper', 'vLLM 0.6 Hopper', 'vLLM', '0.6.2', '550.54', '12.4', 'ghcr.io/ychampion/vllm:0.6-hopper'),
    ('stack_002', 'ws_001', 'trtllm-blackwell', 'TensorRT-LLM Blackwell', 'TensorRT-LLM', '1.0.0', '555.20', '12.5', 'ghcr.io/ychampion/trtllm:blackwell'),
    ('stack_003', 'ws_002', 'sglang-cost-lab', 'SGLang Cost Lab', 'SGLang', '0.4.0', '550.54', '12.3', 'ghcr.io/ychampion/sglang:cost-lab'),
    ('stack_004', 'ws_002', 'tgi-3-enterprise', 'TGI 3 Enterprise', 'Text Generation Inference', '3.1.0', '550.40', '12.2', 'ghcr.io/ychampion/tgi:3-enterprise'),
    ('stack_005', 'ws_003', 'guild-eval-pt', 'Guild Eval PT', 'PyTorch Serve', '2.5.0', '550.54', '12.4', 'ghcr.io/inference-guild/eval-pt:2.5'),
    ('stack_006', 'ws_003', 'guild-vlm-stack', 'Guild VLM Stack', 'vLLM', '0.6.1', '550.54', '12.4', 'ghcr.io/inference-guild/vlm:0.6.1');

INSERT INTO runtime_profiles (
    runtime_profile_id,
    workspace_id,
    software_stack_id,
    slug,
    display_name,
    batch_size,
    concurrency_level,
    sequence_length_tokens,
    kv_cache_policy,
    speculative_decoding
) VALUES
    ('profile_001', 'ws_001', 'stack_001', 'quality-max', 'Quality Max', 16, 8, 32768, 'paged', 'disabled'),
    ('profile_002', 'ws_001', 'stack_001', 'balanced-hopper', 'Balanced Hopper', 24, 16, 65536, 'paged', 'small-draft'),
    ('profile_003', 'ws_001', 'stack_002', 'throughput-blackwell', 'Throughput Blackwell', 32, 24, 65536, 'aggressive', 'medium-draft'),
    ('profile_004', 'ws_002', 'stack_003', 'budget-awq', 'Budget AWQ', 48, 32, 16384, 'compact', 'disabled'),
    ('profile_005', 'ws_002', 'stack_004', 'steady-enterprise', 'Steady Enterprise', 20, 12, 32768, 'paged', 'disabled'),
    ('profile_006', 'ws_003', 'stack_005', 'eval-precision', 'Eval Precision', 12, 6, 65536, 'strict', 'disabled'),
    ('profile_007', 'ws_003', 'stack_006', 'vision-balanced', 'Vision Balanced', 18, 10, 32768, 'paged', 'small-draft'),
    ('profile_008', 'ws_003', 'stack_005', 'million-token', 'Million Token', 6, 4, 1000000, 'segment-aware', 'disabled');

INSERT INTO hardware_configs (
    hardware_config_id,
    workspace_id,
    region_id,
    base_accelerator_sku_id,
    slug,
    display_name,
    topology_label,
    accelerator_count,
    host_cpu_model,
    host_memory_gb,
    storage_profile,
    network_profile
) VALUES
    ('hw_001', 'ws_001', 'region_001', 'sku_001', 'frontier-h100x8', 'Frontier H100 x8', '1 node / 8 GPU', 8, 'AMD EPYC 9754', 1024, 'NVMe RAID', '400Gb InfiniBand'),
    ('hw_002', 'ws_001', 'region_002', 'sku_002', 'frontier-h200x8', 'Frontier H200 x8', '1 node / 8 GPU', 8, 'AMD EPYC 9754', 1536, 'NVMe RAID', '400Gb InfiniBand'),
    ('hw_003', 'ws_001', 'region_001', 'sku_003', 'frontier-b200x8', 'Frontier B200 x8', '1 node / 8 GPU', 8, 'Intel Xeon 6980P', 2048, 'NVMe RAID', '800Gb InfiniBand'),
    ('hw_004', 'ws_002', 'region_001', 'sku_004', 'budget-l40sx4', 'Budget L40S x4', '1 node / 4 GPU', 4, 'AMD EPYC 9354', 512, 'NVMe + S3 cache', '100Gb Ethernet'),
    ('hw_005', 'ws_002', 'region_003', 'sku_005', 'mi300x-lab', 'MI300X Lab', '1 node / 8 GPU', 8, 'AMD EPYC 9754', 1024, 'NVMe RAID', '400Gb Ethernet'),
    ('hw_006', 'ws_002', 'region_002', 'sku_006', 'tpu-v5e-pod', 'TPU v5e Pod', '2 slices / 16 TPU', 16, 'Google managed host', 768, 'Managed SSD', 'TPU fabric'),
    ('hw_007', 'ws_003', 'region_003', 'sku_007', 'tpu-v6e-lab', 'TPU v6e Lab', '2 slices / 8 TPU', 8, 'Google managed host', 1024, 'Managed SSD', 'TPU fabric'),
    ('hw_008', 'ws_003', 'region_004', 'sku_005', 'mi300x-redteam', 'MI300X Red Team', '1 node / 8 GPU', 8, 'AMD EPYC 9654', 1024, 'NVMe RAID', '200Gb Ethernet'),
    ('hw_009', 'ws_003', 'region_001', 'sku_008', 'gb200-nvl72', 'GB200 NVL72 Rack', '1 rack / 72 GPU', 72, 'NVIDIA Grace', 4096, 'Tiered NVMe', 'NVLink Fabric'),
    ('hw_010', 'ws_001', 'region_002', 'sku_001', 'h100x16-cluster', 'H100 Cluster x16', '2 node / 16 GPU', 16, 'AMD EPYC 9754', 2048, 'NVMe RAID', '400Gb InfiniBand');

INSERT INTO experiment_batches (
    experiment_batch_id,
    workspace_id,
    created_by_user_id,
    benchmark_suite_id,
    name,
    objective_summary,
    execution_mode,
    schedule_state,
    started_at,
    completed_at
) VALUES
    ('batch_001', 'ws_001', 'user_001', 'suite_001', 'Frontier chat sweep', 'Find the highest quality chat deployment under 100ms p95.', 'continuous', 'completed', '2026-03-20T06:00:00Z', '2026-03-20T11:30:00Z'),
    ('batch_002', 'ws_001', 'user_003', 'suite_002', 'Code latency sprint', 'Reduce code-generation latency without dropping pass rate.', 'manual', 'completed', '2026-03-20T12:00:00Z', '2026-03-20T15:10:00Z'),
    ('batch_003', 'ws_001', 'user_004', 'suite_003', 'Grounding launch check', 'Validate grounded answer quality for launch candidates.', 'scheduled', 'completed', '2026-03-21T07:00:00Z', '2026-03-21T10:20:00Z'),
    ('batch_004', 'ws_001', 'user_004', 'suite_004', 'Million token review', 'Stress long-context candidates across retrieval heavy tasks.', 'manual', 'completed', '2026-03-21T12:00:00Z', '2026-03-21T17:10:00Z'),
    ('batch_005', 'ws_002', 'user_002', 'suite_001', 'Cost-friendly chat pack', 'Find the lowest cost chat variant that stays above 0.82 quality.', 'scheduled', 'completed', '2026-03-22T06:00:00Z', '2026-03-22T10:00:00Z'),
    ('batch_006', 'ws_002', 'user_003', 'suite_002', 'Budget code compare', 'Benchmark code models on lower-cost hardware.', 'scheduled', 'completed', '2026-03-22T11:00:00Z', '2026-03-22T15:00:00Z'),
    ('batch_007', 'ws_002', 'user_005', 'suite_003', 'Enterprise grounding', 'Compare grounding quality across enterprise document tasks.', 'continuous', 'running', '2026-03-23T07:30:00Z', NULL),
    ('batch_008', 'ws_002', 'user_002', 'suite_004', 'Context spend guard', 'Measure context recall before budget overruns appear.', 'manual', 'running', '2026-03-23T16:00:00Z', NULL),
    ('batch_009', 'ws_003', 'user_007', 'suite_001', 'Adversarial chat review', 'Probe safety drift and instruction following in red-team prompts.', 'manual', 'completed', '2026-03-24T05:20:00Z', '2026-03-24T09:40:00Z'),
    ('batch_010', 'ws_003', 'user_008', 'suite_002', 'Debugger relay', 'Rank code-debug performance across compact models.', 'scheduled', 'completed', '2026-03-24T11:00:00Z', '2026-03-24T13:25:00Z'),
    ('batch_011', 'ws_003', 'user_007', 'suite_003', 'Grounding regression watch', 'Watch hallucination regressions on factual RAG tasks.', 'continuous', 'running', '2026-03-25T06:00:00Z', NULL),
    ('batch_012', 'ws_003', 'user_008', 'suite_004', 'Memory relay gauntlet', 'Test long-context memory retention across chained prompts.', 'manual', 'queued', NULL, NULL);

INSERT INTO tags (
    tag_id,
    workspace_id,
    slug,
    display_name,
    color_hex,
    tag_group
) VALUES
    ('tag_001', 'ws_001', 'breakthrough', 'Breakthrough', '#0f766e', 'performance'),
    ('tag_002', 'ws_001', 'latency-regression', 'Latency Regression', '#dc2626', 'performance'),
    ('tag_003', 'ws_002', 'budget-safe', 'Budget Safe', '#2563eb', 'cost'),
    ('tag_004', 'ws_002', 'enterprise-ready', 'Enterprise Ready', '#7c3aed', 'release'),
    ('tag_005', 'ws_003', 'red-team', 'Red Team', '#ea580c', 'risk'),
    ('tag_006', 'ws_003', 'grounded', 'Grounded', '#16a34a', 'quality'),
    ('tag_007', 'ws_003', 'needs-review', 'Needs Review', '#ca8a04', 'workflow'),
    ('tag_008', 'ws_001', 'flagship', 'Flagship', '#111827', 'portfolio');

WITH RECURSIVE seq(n) AS (
    VALUES(1)
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 120
)
INSERT INTO inference_runs (
    inference_run_id,
    workspace_id,
    experiment_batch_id,
    model_variant_id,
    benchmark_case_id,
    hardware_config_id,
    runtime_profile_id,
    initiated_by_user_id,
    primary_region_id,
    run_status,
    started_at,
    finished_at,
    prompt_tokens,
    output_tokens,
    total_cost_usd,
    energy_kwh,
    carbon_grams,
    request_count,
    notes
)
SELECT
    printf('run_%03d', n),
    printf('ws_%03d', ((n - 1) % 3) + 1),
    printf('batch_%03d', ((n - 1) % 12) + 1),
    printf('variant_%03d', ((n - 1) % 12) + 1),
    printf('case_%03d', ((((n - 1) % 4) * 3) + (((n - 1) % 3) + 1))),
    printf('hw_%03d', ((n - 1) % 10) + 1),
    printf('profile_%03d', ((n - 1) % 8) + 1),
    printf('user_%03d', ((n - 1) % 8) + 1),
    printf('region_%03d', ((n - 1) % 4) + 1),
    CASE
        WHEN n % 31 = 0 THEN 'queued'
        WHEN n % 29 = 0 THEN 'failed'
        WHEN n % 17 = 0 THEN 'running'
        ELSE 'completed'
    END,
    datetime('2026-03-20T00:00:00Z', printf('+%d hours', n * 2)),
    CASE
        WHEN n % 31 = 0 THEN NULL
        WHEN n % 17 = 0 THEN NULL
        ELSE datetime('2026-03-20T00:00:00Z', printf('+%d hours', n * 2 + 1))
    END,
    90000 + (n * 1300),
    18000 + (n * 210),
    ROUND(95 + ((n * 17) % 240) + (((n - 1) % 10) * 18.5), 2),
    ROUND(4.5 + ((n * 11) % 35) / 5.0 + (((n - 1) % 8) * 0.6), 2),
    ROUND((4.5 + ((n * 11) % 35) / 5.0 + (((n - 1) % 8) * 0.6)) * (160 + ((n - 1) % 4) * 80), 2),
    140 + ((n * 9) % 130),
    CASE
        WHEN n % 29 = 0 THEN 'Hardware saturation caused a failed run.'
        WHEN n % 17 = 0 THEN 'Run still executing for live comparison.'
        ELSE 'Auto-generated showcase seed run.'
    END
FROM seq;

WITH RECURSIVE seq(n) AS (
    VALUES(1)
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 120
),
slots(slot_index) AS (
    VALUES(1), (2)
)
INSERT INTO run_accelerators (
    run_accelerator_id,
    inference_run_id,
    accelerator_sku_id,
    slot_index,
    utilization_percent,
    max_temperature_c,
    power_draw_watts
)
SELECT
    printf('run_acc_%03d_%d', n, slot_index),
    printf('run_%03d', n),
    printf('sku_%03d', ((n + slot_index - 1) % 8) + 1),
    slot_index,
    ROUND(58 + ((n * 3 + slot_index * 9) % 39), 2),
    ROUND(66 + ((n * 2 + slot_index * 5) % 18), 2),
    ROUND(310 + ((n * 13 + slot_index * 29) % 260), 2)
FROM seq
CROSS JOIN slots;

WITH RECURSIVE seq(n) AS (
    VALUES(1)
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 120
),
metrics(scope, metric_name, metric_unit, multiplier) AS (
    VALUES
        ('latency', 'latency_p95', 'ms', 1),
        ('throughput', 'tokens_per_second', 'tokens/s', 2),
        ('cost', 'cost_per_1k_tokens', 'usd', 3),
        ('energy', 'energy_per_request', 'wh', 4)
)
INSERT INTO run_measurements (
    run_measurement_id,
    inference_run_id,
    measurement_scope,
    metric_name,
    metric_unit,
    min_value,
    p50_value,
    p95_value,
    max_value,
    sample_size,
    captured_at
)
SELECT
    printf('measure_%03d_%s', n, replace(metric_name, '_', '')),
    printf('run_%03d', n),
    scope,
    metric_name,
    metric_unit,
    ROUND(CASE metric_name
        WHEN 'latency_p95' THEN 34 + (n % 22)
        WHEN 'tokens_per_second' THEN 820 + (n * 9 % 420)
        WHEN 'cost_per_1k_tokens' THEN 0.28 + ((n % 9) * 0.04)
        ELSE 0.11 + ((n % 6) * 0.02)
    END, 3),
    ROUND(CASE metric_name
        WHEN 'latency_p95' THEN 42 + (n % 28)
        WHEN 'tokens_per_second' THEN 980 + (n * 11 % 560)
        WHEN 'cost_per_1k_tokens' THEN 0.34 + ((n % 9) * 0.05)
        ELSE 0.16 + ((n % 6) * 0.03)
    END, 3),
    ROUND(CASE metric_name
        WHEN 'latency_p95' THEN 58 + (n % 35)
        WHEN 'tokens_per_second' THEN 1240 + (n * 13 % 690)
        WHEN 'cost_per_1k_tokens' THEN 0.42 + ((n % 9) * 0.06)
        ELSE 0.21 + ((n % 6) * 0.04)
    END, 3),
    ROUND(CASE metric_name
        WHEN 'latency_p95' THEN 71 + (n % 48)
        WHEN 'tokens_per_second' THEN 1520 + (n * 15 % 880)
        WHEN 'cost_per_1k_tokens' THEN 0.54 + ((n % 9) * 0.07)
        ELSE 0.29 + ((n % 6) * 0.05)
    END, 3),
    400 + ((n * multiplier) % 320),
    datetime('2026-03-20T00:00:00Z', printf('+%d hours', n * 2 + multiplier))
FROM seq
CROSS JOIN metrics;

WITH RECURSIVE seq(n) AS (
    VALUES(1)
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 120
),
slots(position) AS (
    VALUES(1), (2), (3)
)
INSERT INTO run_quality_scores (
    run_quality_score_id,
    inference_run_id,
    quality_metric_id,
    raw_score,
    normalized_score,
    verdict_label,
    confidence_percent
)
SELECT
    printf('score_%03d_%d', n, position),
    printf('run_%03d', n),
    CASE (((n - 1) % 4) + 1)
        WHEN 1 THEN CASE position WHEN 1 THEN 'metric_001' WHEN 2 THEN 'metric_002' ELSE 'metric_008' END
        WHEN 2 THEN CASE position WHEN 1 THEN 'metric_003' WHEN 2 THEN 'metric_004' ELSE 'metric_008' END
        WHEN 3 THEN CASE position WHEN 1 THEN 'metric_005' WHEN 2 THEN 'metric_006' ELSE 'metric_008' END
        ELSE CASE position WHEN 1 THEN 'metric_007' WHEN 2 THEN 'metric_004' ELSE 'metric_008' END
    END,
    ROUND(CASE
        WHEN (((n - 1) % 4) + 1) = 3 AND position = 2 THEN 0.04 + ((n % 8) * 0.01)
        ELSE 0.68 + ((n * (position + 2)) % 28) / 100.0
    END, 3),
    ROUND(CASE
        WHEN (((n - 1) % 4) + 1) = 3 AND position = 2 THEN 0.96 - ((n % 8) * 0.01)
        ELSE 0.72 + ((n * (position + 3)) % 24) / 100.0
    END, 3),
    CASE
        WHEN (((n - 1) % 4) + 1) = 3 AND position = 2 AND (n % 5 = 0) THEN 'fail'
        WHEN (((n + position) % 7) = 0) THEN 'caution'
        ELSE 'green'
    END,
    ROUND(86 + ((n * position) % 12), 1)
FROM seq
CROSS JOIN slots;

WITH RECURSIVE seq(n) AS (
    VALUES(1)
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 120
),
artifact_types(position, artifact_type, format_label) AS (
    VALUES
        (1, 'report', 'html'),
        (2, 'trace', 'json')
)
INSERT INTO artifacts (
    artifact_id,
    inference_run_id,
    artifact_type,
    storage_uri,
    checksum_sha256,
    byte_size,
    format_label,
    retention_until
)
SELECT
    printf('artifact_%03d_%d', n, position),
    printf('run_%03d', n),
    artifact_type,
    printf('s3://super-schema-showcase/runs/run_%03d/%s.%s', n, artifact_type, format_label),
    lower(substr(hex('super-schema-artifact-' || n || '-' || position || '-seed'), 1, 64)),
    64000 + (n * 512) + (position * 2048),
    format_label,
    date('2026-06-30', printf('+%d day', n % 45))
FROM seq
CROSS JOIN artifact_types;

WITH RECURSIVE seq(n) AS (
    VALUES(1)
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 120
)
INSERT INTO run_tags (
    run_tag_id,
    inference_run_id,
    tag_id,
    tagged_by_user_id,
    created_at
)
SELECT
    printf('run_tag_%03d', n),
    printf('run_%03d', n),
    printf('tag_%03d', ((n - 1) % 8) + 1),
    printf('user_%03d', ((n - 1) % 8) + 1),
    datetime('2026-03-20T00:00:00Z', printf('+%d hours', n * 2 + 2))
FROM seq;

COMMIT;
