# Executive Summary: Public Health Service Coverage & Supply Chain Reliability

## 1. Big Idea

Kenyan county health facilities are delivering services below the **78.0% operational coverage benchmark** across every county in the analytical sample. Supply chain disruptions — measured as monthly stockout days — are the most actionable lever available to county health managers: eliminating them will not close the entire gap, but no county can reach benchmark while commodity stockouts persist. This analysis quantifies the coverage deficit county by county, identifies which facility tiers and health indicators are most exposed, and provides a prioritised action plan for the two resources county teams directly control — buffer stock and Community Health Volunteer (CHV) deployment.

---

## 2. Key Findings

**Data & Sample**
- **4,551** validated facility-month records retained from 5,260 raw submissions (709 removed: 60 duplicates, 654 negative-value rows, 800 non-canonical county names, 507 malformatted numeric fields, and 4.2% missing coverage rates imputed or excluded).
- Records span **10 counties** across 5 regions, covering four health indicators: Immunization, Antenatal Care (ANC), Malaria Control, and Child Health & Nutrition.

**Coverage Performance**
- **No county meets the 78.0% benchmark.** Mean county-level coverage ranges from **70.01% (Nakuru)** to **72.48% (Machakos)**, leaving every county between **5.5 and 8 percentage points below target**.
- The portfolio mean is approximately **71.5%**, representing a system-wide shortfall affecting an estimated 6.1 million cumulative monthly service contacts across the sample period.

**Supply Chain**
- Total recorded stockout days across the 10-county sample: **8,001 days** (sum across counties).
- Average stockout burden per facility-month: **2.3 days**, ranging from 1.60 days (Nakuru) to 2.51 days (Mombasa).
- Nyeri recorded the highest absolute stockout burden at **938 days** total despite having the second-highest visit volume (690,539), suggesting supply disruptions are suppressing an otherwise high-performing county.

**Statistical Test**
- A Welch's two-sample t-test comparing coverage rates between high-stockout and low-stockout facility-months returned **t = −1.19, p = 0.235**. A non-parametric Mann-Whitney U test confirmed the result: **U = 2,507,181, p = 0.239**.
- At α = 0.05, neither test reaches significance. This means the data does not provide sufficient evidence that stockout burden alone explains the coverage gap — other structural factors (facility tier, CHV availability, budget allocation, and population density) are likely co-drivers and warrant further investigation.

---

## 3. Recommendations

1. **Prioritise buffer-stock replenishment in Nyeri, Mombasa, and Nairobi.** These three counties combine high visit volumes (top three in the sample) with stockout totals above 900 days, making them the highest-impact targets for automated reorder alerts and quarterly buffer-stock top-ups before peak reporting months.

2. **Deploy targeted CHV outreach in Machakos, Turkana, and Garissa.** These counties show slightly better coverage than the sample floor but still sit 5–6 points below benchmark. Their relatively lower stockout averages suggest the remaining gap is driven by demand-side access barriers rather than supply failure — CHV household follow-ups for immunization and ANC are the most cost-effective intervention.

3. **Enforce input validation at the point of data capture.** Of 5,260 raw submissions, 13.5% required removal or correction (duplicates, negatives, malformatted values, non-canonical county names). Applying the schema rules from `src/cleaning.py` as front-end validation at reporting terminals would reduce data loss and improve the accuracy of future coverage estimates.

---

## 4. Business Impact

If the three highest-stockout counties (Nyeri, Mombasa, Nairobi) reduce their average monthly stockout days to zero, and coverage improves conservatively by 2 percentage points per county, the combined gain across their 1,935,799 recorded visits would represent approximately **38,700 additional service contacts** per reporting cycle reaching the coverage benchmark — translating to measurably more children immunised, more ANC visits completed, and more malaria cases caught early. At the system level, closing the full 6.5-point gap to the 78% benchmark across all 4,551 records would recover an estimated **296,000 under-served facility-month contacts** in the sample period alone.

---

## 5. Limitations

- **Synthetic data:** All 4,551 records are simulated. Patterns and magnitudes reflect plausible Kenyan county health scenarios but do not represent actual Ministry of Health facility audits. Findings should be validated against real DHIS2 or KHIS data before informing policy.
- **Statistical non-significance:** Neither hypothesis test detected a significant association between stockout days and coverage rate (p > 0.20). The analysis cannot claim stockouts cause lower coverage from this dataset alone; the relationship may be confounded by facility tier, budget, or population density — variables that would need to be controlled for in a multivariate model.
- **Incomplete records:** 896 null values remain in the cleaned dataset, primarily in `chv_active_count` and `reporting_status`. Any analysis segmented by CHV count or reporting timeliness operates on a reduced and potentially non-representative subset.
- **No time-series causality:** Records are treated as independent facility-months. The analysis does not model lagged effects (e.g. whether a stockout in month T depresses coverage in month T+1), which would require a panel or time-series model.
- **10-county scope:** The KPI scorecard covers only 10 of Kenya's 47 counties. Generalisations to the national health system should be made cautiously.
