PRAGMA foreign_keys = ON;

CREATE VIEW IF NOT EXISTS v_run_scorecards AS
SELECT
    ir.inference_run_id AS inference_run_id,
    eb.name AS batch_name,
    w.name AS workspace_name,
    mv.benchmark_label AS model_variant,
    bc.title AS benchmark_case,
    hc.display_name AS hardware_config,
    rp.display_name AS runtime_profile,
    ir.run_status AS run_status,
    ir.total_cost_usd AS total_cost_usd,
    ir.energy_kwh AS energy_kwh,
    ir.carbon_grams AS carbon_grams,
    MAX(CASE WHEN rm.metric_name = 'latency_p95' THEN rm.p95_value END) AS latency_p95_ms,
    MAX(CASE WHEN rm.metric_name = 'tokens_per_second' THEN rm.p50_value END) AS tokens_per_second,
    AVG(rqs.normalized_score) AS avg_quality_score
FROM inference_runs ir
JOIN experiment_batches eb ON eb.experiment_batch_id = ir.experiment_batch_id
JOIN workspaces w ON w.workspace_id = ir.workspace_id
JOIN model_variants mv ON mv.model_variant_id = ir.model_variant_id
JOIN benchmark_cases bc ON bc.benchmark_case_id = ir.benchmark_case_id
JOIN hardware_configs hc ON hc.hardware_config_id = ir.hardware_config_id
JOIN runtime_profiles rp ON rp.runtime_profile_id = ir.runtime_profile_id
LEFT JOIN run_measurements rm ON rm.inference_run_id = ir.inference_run_id
LEFT JOIN run_quality_scores rqs ON rqs.inference_run_id = ir.inference_run_id
GROUP BY
    ir.inference_run_id,
    eb.name,
    w.name,
    mv.benchmark_label,
    bc.title,
    hc.display_name,
    rp.display_name,
    ir.run_status,
    ir.total_cost_usd,
    ir.energy_kwh,
    ir.carbon_grams;

CREATE VIEW IF NOT EXISTS v_model_hardware_leaderboard AS
SELECT
    mv.model_variant_id AS model_variant_id,
    mv.benchmark_label AS model_variant,
    hc.hardware_config_id AS hardware_config_id,
    hc.display_name AS hardware_config,
    COUNT(ir.inference_run_id) AS run_count,
    ROUND(AVG(ir.total_cost_usd), 2) AS avg_cost_usd,
    ROUND(AVG(CASE WHEN rm.metric_name = 'tokens_per_second' THEN rm.p50_value END), 2) AS avg_tokens_per_second,
    ROUND(AVG(rqs.normalized_score), 3) AS avg_quality_score
FROM inference_runs ir
JOIN model_variants mv ON mv.model_variant_id = ir.model_variant_id
JOIN hardware_configs hc ON hc.hardware_config_id = ir.hardware_config_id
LEFT JOIN run_measurements rm ON rm.inference_run_id = ir.inference_run_id
LEFT JOIN run_quality_scores rqs ON rqs.inference_run_id = ir.inference_run_id
GROUP BY mv.model_variant_id, mv.benchmark_label, hc.hardware_config_id, hc.display_name;

CREATE VIEW IF NOT EXISTS v_workspace_daily_rollups AS
SELECT
    ir.workspace_id AS workspace_id,
    DATE(COALESCE(ir.finished_at, ir.started_at, ir.created_at)) AS activity_day,
    COUNT(ir.inference_run_id) AS run_count,
    SUM(ir.request_count) AS request_count,
    ROUND(SUM(ir.total_cost_usd), 2) AS total_cost_usd,
    ROUND(SUM(ir.energy_kwh), 2) AS total_energy_kwh,
    ROUND(SUM(ir.carbon_grams), 2) AS total_carbon_grams
FROM inference_runs ir
GROUP BY ir.workspace_id, DATE(COALESCE(ir.finished_at, ir.started_at, ir.created_at));
