import numpy as np
import pandas as pd

def clean_health_metrics(df: pd.DataFrame) -> tuple[pd.DataFrame, list[dict]]:
    """Clean aggregated health metrics and return (clean_df, cleaning_log)."""
    log: list[dict] = []
    out = df.copy()

    before_dups = len(out)
    out = out.drop_duplicates().reset_index(drop=True)
    log.append({
        "step": "remove_duplicates",
        "rows_removed": before_dups - len(out),
        "remaining_rows": len(out),
    })

    out["report_date"] = (
        pd.to_datetime(out["report_date"], format="mixed", errors="coerce")
        .dt.to_period("M")
        .dt.to_timestamp()
        .dt.strftime("%Y-%m-%d")
    )

    out["county"] = out["county"].astype(str).str.strip().str.title()
    out["facility_level"] = out["facility_level"].astype(str).str.strip().str.title()

    for col in ["monthly_visits", "coverage_rate", "stockout_days", "budget_allocated_kes", "chv_active_count"]:
        out[col] = pd.to_numeric(
            out[col]
            .astype(str)
            .str.replace("KES", "", regex=False)
            .str.replace("%", "", regex=False)
            .str.replace(",", "", regex=False)
            .str.strip(),
            errors="coerce",
        )

    out = out[(out["monthly_visits"].fillna(0) >= 0) & (out["stockout_days"].fillna(0) >= 0)].reset_index(drop=True)

    for col in ["coverage_rate", "budget_allocated_kes", "chv_active_count"]:
        missing = int(out[col].isna().sum())
        out[col] = out[col].fillna(out.groupby("health_indicator")[col].transform("median"))
        log.append({
            "step": f"impute_{col}",
            "rows_imputed": missing,
            "remaining_rows": len(out),
        })

    out["facility_code"] = out["facility_code"].fillna("FAC-UNSPECIFIED")
    return out, log
