# EnsembleLab — Disease Prediction & Ensemble Benchmark Platform

**EnsembleLab** is an academic Machine Learning benchmarking, explainability, and clinical decision-support research application comparing **Bagging**, **Boosting**, **Stacking**, and **Simple Baseline** classifiers across medical disease datasets under one fair, leakage-free experimental protocol.

Inspired by **Mahajan, Uddin, Hajati, Moni, & Gide (2024)** (*Health and Technology*, doi:10.1007/s12553-024-00835-w).

> **Research Use Only:** EnsembleLab is built for academic research and education. It does not provide clinical diagnoses — *"Decision support only. The doctor decides."*

---

## Key Features

- **Dynamic Dataset Upload (`+ Upload Dataset`)**: Upload any `.csv`, `.tsv`, UCI headerless `.data`, Weka `.arff`, or `.zip` archive directly from the dashboard. Datasets are never hardcoded; the parser automatically detects delimiters, headers, missing tokens (`?`, `NA`, blanks), zero-coded clinical measurements, duplicate rows, and potential ID/data-leakage columns.
- **Fair, Leakage-Free Protocol**: Duplicate removal before splitting, stratified train/test partitioning with fixed random seed, and strict inside-fold `Pipeline` preprocessing (median/mode imputation, standardization, one-hot encoding) + optional `GridSearchCV` / `RandomizedSearchCV` on training data only.
- **16 Classifiers Across 4 Families**:
  - **Baselines (2):** Logistic Regression, Decision Tree
  - **Bagging (5):** Classical Bagging, Random Forest, Extra Trees, Dagging (disjoint partitions), Random Subspace
  - **Boosting (6):** Classical Boosting (GBDT), AdaBoost, CatBoost (or regularized HistGB fallback), XGBoost, LightGBM, LogitBoost
  - **Stacking (3):** Classical Stacking, Two-Level Stacking, Multi-Level Stacking (3-tier)
- **6 Evaluation Metrics + Statistical Proof**: Accuracy, Precision, Recall, F1-score, ROC-AUC, AUPRC, Repeated Stratified K-Fold CV (`mean ± std`), Relative Performance Index (**RPI**), metric win counts, **Friedman test** ($\chi^2$, $p$-value), and pairwise **Wilcoxon signed-rank tests** with Holm-Bonferroni correction.
- **Real SHAP Explainability & 3-Family Patient Predictor**: Global feature importance, native TreeSHAP / Interventional Shapley beeswarm summary plots, side-by-side model feature comparison, and single-patient risk consensus across Bagging, Boosting, and Stacking with local SHAP Red/Teal feature waterfall bars.
- **Experiments History & Publication-Ready A4 Research Report**: Persistent experiment tracking, multi-run comparison, CSV/JSON/SVG/PNG/300-DPI exports, and live print-to-PDF A4 academic report generation.

---

## Quick Start

### 1. Prerequisites
Python 3.10+ with packages listed in `requirements.txt`:
```bash
pip install -r requirements.txt
```

### 2. Launch the Application
On Windows, double-click **`run.bat`** or run:
```bash
python app.py
```
Then open your browser at: **http://127.0.0.1:8000**

---

## Project Structure

```text
├── app.py                     # Tornado web server & REST API endpoints
├── requirements.txt           # Python dependencies
├── run.bat                    # One-click Windows launcher
├── backend/
│   ├── config.py              # Unified protocol config, 16 algorithms & 6 metrics
│   ├── storage.py             # JSON + joblib local persistence (datasets & experiments)
│   ├── data_engine.py         # Universal parser (.csv/.data/.arff/.zip) & quality audit
│   ├── ml_engine.py           # Leakage-free Pipelines, Repeated CV, GridSearchCV, 16 models
│   ├── stats_engine.py        # Friedman test, pairwise Wilcoxon, RPI score & win counts
│   └── explain_engine.py      # Feature importance, TreeSHAP/Shapley & patient predictor
└── frontend/
    ├── index.html             # EnsembleLab SPA shell (deep navy sidebar + top bar)
    ├── css/styles.css         # Design system + print-ready A4 PDF stylesheet
    └── js/
        ├── api.js             # REST API client, workspace state & SVG/PNG exporters
        ├── charts.js          # Interactive vector SVG charts (bars, donut, ROC/PR, SHAP)
        ├── views_dashboard.js # Overview, Datasets, Upload Modal & Settings Modal
        ├── views_training.js  # Model Training & Model Comparison + Friedman stats
        ├── views_analytics.js # Performance Analytics, Global SHAP & Patient Predictor
        ├── views_history.js   # Experiments History & A4 Research Report
        └── app.js             # Router, workspace search & live training poller
```

---

## Team
**Abdou Touiti · Ibrahim Zerzeri · Souleima Rebai · Med Habibi · Adem ben Chiboub · Rayen El Ayech**
