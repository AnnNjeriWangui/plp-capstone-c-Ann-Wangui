# Public Health Service Coverage & Supply Chain Reliability Capstone

**Repository:** `plp-capstone-c-Ann-Wangui`  
**Interactive Dashboard:** [View Looker Studio Dashboard](https://datastudio.google.com/reporting/786fc8f2-69dd-424d-81be-5643780780f9)

---

## 1. Business Problem

Public health facilities across Kenyan counties face persistent disparities in service delivery coverage and essential commodity availability. Supply chain disruptions—measured through monthly facility stockout days—directly reduce immunization, antenatal care (ANC), malaria control, and child nutrition uptake.

This project builds a reproducible, end-to-end data analytics pipeline on **5,200 facility-month records** to:
1. Clean, standardize, and persist messy facility reporting data into a relational SQLite database (`data/capstone_health.db`).
2. Quantify county-level and health-indicator coverage performance against a **78.0% operational benchmark**.
3. Evaluate how stockout duration, facility tier, budget allocation, and active Community Health Volunteers (CHVs) impact monthly service volume and coverage rates.
4. Deliver self-serve analytical artifacts (an interactive Looker Studio dashboard, filterable Excel stakeholder summary, SQL query suite, and executive slide deck) for county health decision-makers.

---

## 2. Key Findings

* **Overall Coverage vs. Benchmark:** Mean service coverage across reporting facilities hovers near the **78.0% target**, with noticeable county-by-county dispersion requiring targeted intervention in lagging counties.
* **Supply Chain Bottlenecks Hurt Coverage:** Facilities experiencing prolonged monthly stockout days show measurably lower coverage rates, confirming supply chain reliability as a primary driver of service continuity.
* **Facility Tier & Service Load:** Higher-tier facilities (Level 3 Health Centres and Level 4 Sub-County Hospitals) absorb the majority of monthly patient visits, while Level 2 Dispensaries handle the widest geographic footprint and rely heavily on steady supply replenishment.
* **CHV & Resource Alignment:** Counties combining consistent CHV community outreach with uninterrupted commodity availability outperform peers on routine immunization and maternal health indicators.

---

## 3. Tools & Technologies

* **Programming & Data Processing:** Python (`pandas`, `numpy`)
* **Database & Querying:** SQLite (`data/capstone_health.db`), SQL (`sql/queries.sql`)
* **Notebooks & Cloud Execution:** Jupyter Notebooks / Google Colab
* **Business Intelligence & Reporting:** Looker Studio, Microsoft Excel (`openpyxl`), PDF Presentation Deck

---

## 4. Repository Structure

```text
plp-capstone-c-Ann-Wangui/
├── data/
│   ├── raw_health_metrics.csv        # Raw 5,200-row facility dataset
│   ├── counties.csv                  # County & regional lookup metadata
│   └── capstone_health.db            # Cleaned SQLite relational database
├── notebooks/
│   ├── 01_cleaning.ipynb             # Data ingestion, cleaning, validation & SQLite load
│   ├── 02_eda.ipynb                  # Exploratory data analysis & distribution checks
│   └── 03_analysis.ipynb             # KPI modeling, SQL integration & CSV/Excel exports
├── sql/
│   └── queries.sql                   # Reusable SQL analytical queries
├── src/
│   └── cleaning.py                   # Modular Python data-cleaning pipeline
├── reports/
│   ├── looker_health_dashboard.csv   # Clean flat dataset powering Looker Studio
│   ├── stakeholder_summary.xlsx      # Filterable Excel workbook for non-technical stakeholders
│   ├── slides.pdf                    # 10-slide executive capstone presentation
│   └── dashboard.png                 # Dashboard visual snapshot
└── README.md                         # Project documentation & deliverable links
```

---

## 5. How to Run

### Option A: Run Directly in Google Colab (Recommended)
Open and run the notebooks sequentially in Google Colab:
1. **Data Cleaning & SQLite Setup (`01_cleaning.ipynb`):** [Open in Google Colab](https://colab.research.google.com/drive/1XjKkab_A0dUXt19MfeW0ryTQQBTljuh_?usp=sharing)
2. **Exploratory Data Analysis (`02_eda.ipynb`):** [Open in Google Colab](https://colab.research.google.com/drive/1vU8VcTfVaERIL_9AXy6mi5Xt3RZr9ZmH?usp=sharing)
3. **Statistical Analysis & Exports (`03_analysis.ipynb`):** [Open in Google Colab](https://colab.research.google.com/drive/1YxBZ7RLH8Yiee3KzXdv6BOZ7yLu07AJj?usp=sharing)

### Option B: Run Locally
```bash
# 1. Clone the repository
git clone [https://github.com/AnnNjeriWangui/plp-capstone-c-Ann-Wangui.git](https://github.com/AnnNjeriWangui/plp-capstone-c-Ann-Wangui.git)
cd plp-capstone-c-Ann-Wangui

# 2. Install required Python libraries
pip install pandas numpy openpyxl matplotlib seaborn jupyter

# 3. Run the modular cleaning pipeline to build data/capstone_health.db
python src/cleaning.py

# 4. Launch Jupyter and execute notebooks 01 -> 02 -> 03
jupyter notebook
```

---

## 6. Interactive Dashboard & Deliverables

* **Live Looker Studio Dashboard:** [https://datastudio.google.com/reporting/786fc8f2-69dd-424d-81be-5643780780f9](https://datastudio.google.com/reporting/786fc8f2-69dd-424d-81be-5643780780f9)
* **Stakeholder Summary Workbook:** `reports/stakeholder_summary.xlsx`
* **Executive Presentation Deck:** `reports/slides.pdf`

---

## 7. Author Details

* **Name:** Ann Njeri Wangui
* **Program:** Power Learn Project (PLP) — Data Analytics Track (Phase 2)
* **GitHub:** [@AnnNjeriWangui](https://github.com/AnnNjeriWangui)
* **Location:** Kenya
