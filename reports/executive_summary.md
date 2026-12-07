# Executive Summary: Public Health Service Coverage & Supply Chain Reliability

## 1. Problem Statement
Consistent primary healthcare delivery depends on both steady facility utilization and uninterrupted availability of essential medical commodities. Using 5,200 facility-month reporting records across Kenyan counties (`data/raw_health_metrics.csv`), this analysis evaluates where service coverage falls below the **78.0% operational benchmark** and quantifies how commodity stockout days affect coverage rates.

## 2. Methodology
1. **Data Cleaning & Warehousing (`01_cleaning.ipynb`, `src/cleaning.py`):** Removed duplicate entries, normalized mixed reporting dates to `YYYY-MM-DD`, standardized county naming, stripped formatting tokens (`KES`, `%`, commas), filtered invalid negative counts, and loaded clean tables into SQLite (`data/capstone_health.db`).
2. **Exploratory & Segmentation Analysis (`02_eda.ipynb`):** Examined distributions across `monthly_visits`, `coverage_rate`, and `stockout_days`; compared service volumes by `health_indicator` and `facility_level`; and segmented counties into four operational risk tiers using the 78% coverage benchmark and median stockout burden.
3. **SQL & Statistical Validation (`03_analysis.ipynb`, `sql/queries.sql`):** Computed county and indicator KPIs in SQLite and compared `coverage_rate` across low-stockout vs. high-stockout groups using Welch's two-sample t-test and the Mann-Whitney U test.

## 3. Headline KPIs & Findings
*(Update bracketed figures with exact outputs from Cell 2 & Cell 4 of `03_analysis.ipynb`)*
- **Clean Analytical Sample:** `[N]` validated facility-month records across `[K]` counties.
- **Total Service Volume:** `[Total Visits]` cumulative monthly visits.
- **Portfolio Coverage Rate:** Mean of `[Mean Coverage %]` (Median: `[Median Coverage %]`) against the `78.0%` benchmark.
- **Supply Chain Disruption:** `[Total Stockout Days]` total stockout days (Mean: `[Mean Stockout Days]` days per report).
- **Hypothesis Test Result:** Records above median stockout days recorded `[High-Stockout Mean %]` mean coverage vs. `[Low-Stockout Mean %]` in lower-stockout records (`Welch's t = [t-stat], p = [p-value]`; `Mann-Whitney U p = [p-value]`).

## 4. Actionable Recommendations
1. **Target Buffer Stock to "High Priority" Counties:** Prioritize automated reorder alerts and quarterly buffer-stock top-ups for counties in the *High Priority (Low Coverage & High Stockouts)* segment before peak reporting months.
2. **Deploy CHV Outreach in "Coverage Gap" Counties:** In counties with low coverage despite lower stockouts, expand active Community Health Volunteer (CHV) household follow-ups for lagging indicators.
3. **Enforce Automated Input Validation at Reporting Capture:** Apply the schema rules from `src/cleaning.py` (standard date formats, numeric range checks, standardized county lookup lists) at data entry to prevent duplicate or malformed submissions.
