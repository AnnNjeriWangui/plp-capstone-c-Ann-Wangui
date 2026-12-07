# Dataset Documentation (`data/`)

## 1. Data Source, Licence & Access Details

* **Dataset Name:** Public Health Service Coverage & Supply Chain Reliability Dataset (`raw_health_metrics.csv` & `counties.csv`)

* **Data Source:** Synthetic public health facility dataset generated for the Power Learn Project (PLP) Data Analytics Capstone (`plp-capstone-c-Ann-Wangui`), modeled on Kenyan county health service delivery and commodity supply indicators.

* **Licence:** Creative Commons Attribution 4.0 International (**CC BY 4.0**) / Open Educational Use — free to share, adapt, and reproduce for educational and analytical purposes with attribution.

* **Date Accessed / Generated:** December 2026

* **Dataset Size & Storage:**

  * `raw_health_metrics.csv`: 5,200 facility-month records (< 1 MB; committed directly to `data/`).

  * `counties.csv`: County and regional lookup metadata (< 10 KB; committed directly to `data/`).

  * `capstone_health.db`: Cleaned SQLite relational database (< 2 MB; generated locally via `src/cleaning.py` or `notebooks/01_cleaning.ipynb`).

---

## 2. Data Files & Reproduction / Generator Instructions

| File | Description | How to Obtain / Reproduce |
| :--- | :--- | :--- |
| `data/raw_health_metrics.csv` | Raw 5,200-row facility-month dataset containing service visits, coverage rates, stockout days, budget allocations, and CHV counts. | Included directly in the repository (`< 50 MB`). |
| `data/counties.csv` | Reference lookup table mapping Kenyan counties to regions and baseline population estimates. | Included directly in the repository (`< 50 MB`). |
| `data/capstone_health.db` | Cleaned, deduplicated, and schema-validated SQLite database (`health_metrics` and `counties` tables). | Generated automatically by running `python src/cleaning.py` or executing `notebooks/01_cleaning.ipynb`. |

### Reproducing the Cleaned Database

```bash
# From the repository root (plp-capstone-c-Ann-Wangui)
python src/cleaning.py
```

---

## 3. Ethics and Privacy Statement

### Personal or Sensitive Fields Assessed

* **Direct Personal Identifiers:** None present. The dataset contains **zero** patient names, national ID numbers, phone numbers, home addresses, dates of birth, or individual clinician/CHV names.

* **Quasi-Identifiers & Operational Fields:** `facility_code` (facility identifier), `county`, `region`, `facility_level`, `report_date`, `monthly_visits`, `coverage_rate`, `stockout_days`, `budget_allocated_kes`, and `chv_active_count`.

### De-Identification, Pseudonymisation & Data Minimisation

* **Synthetic Generation:** All 5,200 facility-month records are synthetically simulated and do not represent real patient visits or confidential Ministry of Health facility audits.

* **Pseudonymised Facility Codes:** Facility records use non-identifying synthetic codes (`facility_code`) rather than real clinic names or GPS coordinates.

* **Facility-Month Aggregation:** All health service metrics (`monthly_visits`, `coverage_rate`, `stockout_days`) are recorded as monthly facility-level totals and rates rather than individual patient encounters.

### How Published Outputs Avoid Identifying Individuals

* **Aggregated Reporting Only:** All charts, SQL summaries, Excel workbooks (`reports/stakeholder_summary.xlsx`), presentation slides (`reports/slides.pdf`), and Looker Studio visuals aggregate records at the **county**, **region**, **facility tier**, or **health indicator** level.

* **No Individual Re-Identification Risk:** Because records contain no individual-level attributes and all published deliverables present group-level KPIs and trends, no patient, Community Health Volunteer, or healthcare worker can be singled out or re-identified from the repository or dashboard.
