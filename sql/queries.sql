-- 1. JOIN: County-level visits, average coverage rate, and stockout days vs. ANC4 target
SELECT
    m.county,
    c.region,
    c.population_est,
    c.target_anc4_pct,
    ROUND(AVG(m.coverage_rate), 2) AS avg_coverage_pct,
    SUM(m.monthly_visits) AS total_visits,
    SUM(m.stockout_days) AS total_stockout_days
FROM health_metrics m
LEFT JOIN counties c ON m.county = c.county
GROUP BY m.county, c.region, c.population_est, c.target_anc4_pct
ORDER BY total_stockout_days DESC;

-- 2. GROUP BY with HAVING: Counties with high cumulative stockout days and sub-80% mean coverage
SELECT
    county,
    health_indicator,
    COUNT(*) AS facility_reports,
    SUM(stockout_days) AS cumulative_stockout_days,
    ROUND(AVG(coverage_rate), 2) AS mean_coverage_pct
FROM health_metrics
GROUP BY county, health_indicator
HAVING SUM(stockout_days) >= 120 AND AVG(coverage_rate) < 80.0
ORDER BY cumulative_stockout_days DESC;

-- 3. Window function: Monthly visit trend and month-over-month change per county
SELECT
    county,
    report_date,
    monthly_visits,
    LAG(monthly_visits) OVER (PARTITION BY county ORDER BY report_date) AS prev_month_visits,
    monthly_visits - LAG(monthly_visits) OVER (PARTITION BY county ORDER BY report_date) AS mom_visit_delta,
    RANK() OVER (PARTITION BY report_date ORDER BY monthly_visits DESC) AS monthly_visit_rank
FROM health_metrics;

-- 4. Budget efficiency per 100 visits by facility level
SELECT
    facility_level,
    ROUND(SUM(budget_allocated_kes) * 100.0 / NULLIF(SUM(monthly_visits), 0), 2) AS kes_per_100_visits,
    ROUND(AVG(coverage_rate), 2) AS avg_coverage_pct
FROM health_metrics
GROUP BY facility_level
ORDER BY kes_per_100_visits DESC;

-- 5. On-time reporting rate by county
SELECT
    county,
    COUNT(*) AS total_records,
    ROUND(100.0 * SUM(CASE WHEN reporting_status = 'On Time' THEN 1 ELSE 0 END) / COUNT(*), 2) AS on_time_pct
FROM health_metrics
GROUP BY county
ORDER BY on_time_pct ASC;
