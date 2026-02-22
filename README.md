# IBM HR Analytics — Employee Attrition Analysis

![Dashboard Preview](images/page1_executive_overview.png)

## Project Overview

This end-to-end data analytics project analyzes employee attrition patterns using the IBM HR Analytics Dataset. The goal is to identify **why employees leave** and **who is most at risk** — enabling HR teams to take proactive retention actions.

This project demonstrates a complete professional data analytics workflow:

```
Raw Data → Python/Pandas (Clean) → MySQL (Analyze) → Power BI (Visualize) → Insights
```

---

## Tools & Technologies

| Tool | Purpose |
|------|---------|
| Python / Pandas | Data cleaning and exploratory analysis |
| Jupyter Notebook | Interactive development environment |
| MySQL | Data storage and SQL business queries |
| Power BI | Interactive dashboard and visualization |
| Matplotlib / Seaborn | Correlation heatmap |
| GitHub | Version control and portfolio documentation |

---

## Dataset

- **Source:** [IBM HR Analytics Employee Attrition Dataset — Kaggle](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
- **Size:** 1,470 employees, 35 columns
- **Created by:** IBM Data Scientists (fictional but realistic)

---

## Project Structure

```
ibm-hr-analytics/
│
├── data/
│   ├── WA_Fn-UseC_-HR-Employee-Attrition.csv   ← original dataset
│   └── hr_cleaned.csv                           ← cleaned dataset
│
├── notebooks/
│   └── hr_data_cleaning.ipynb                   ← cleaning + EDA notebook
│
├── sql/
│   ├── hr_business_questions.sql                ← all 10 business queries
│   └── results/
│       ├── q01_overall_attrition_rate.csv
│       ├── q02_attrition_by_department.csv
│       ├── q03_overtime_vs_attrition.csv
│       ├── q04_attrition_by_job_level.csv
│       ├── q05_monthly_income_left_vs_stayed.csv
│       ├── q06_attrition_by_age_group.csv
│       ├── q07_stock_options_vs_attrition.csv
│       ├── q08_attrition_by_job_role.csv
│       ├── q09_job_satisfaction_vs_attrition.csv
│       └── q10_average_tenure_left_vs_stayed.csv
│
├── powerbi/
│   ├── hr_analytics_dashboard.pbix             ← Power BI file
│   └── hr_analytics_dashboard.pdf              ← exported PDF
│
├── images/
│   ├── heatmap.png
│   ├── page1_executive_overview.png
│   ├── page2_attrition_risk.png
│   ├── page3_compensation.png
│   └── page4_satisfaction_tenure.png
│
└── README.md
```

---

## Phase 1 — Data Cleaning (Python / Pandas)

**File:** `notebooks/hr_data_cleaning.ipynb`

### Key Steps:
- Loaded raw dataset: 1,470 rows, 35 columns
- Verified zero null values and zero duplicate rows
- Dropped 3 constant/useless columns:
  - `Over18` — all rows = 'Y', zero analytical value
  - `StandardHours` — all rows = 80, no variation
  - `EmployeeCount` — always 1 per row (database artifact)
- Final cleaned dataset: 1,470 rows, 32 columns
- Generated correlation heatmap to identify key attrition drivers before SQL analysis

### Correlation Heatmap Findings:
![Heatmap](images/heatmap.png)

Key columns correlated with attrition:
| Column | Correlation | Meaning |
|--------|------------|---------|
| OverTime | +0.25 | Overtime employees far more likely to leave |
| StockOptionLevel | -0.14 | More stock options = better retention |
| JobLevel | -0.17 | Higher job level = better retention |
| MonthlyIncome | -0.16 | Higher salary = better retention |
| Age | -0.16 | Older employees tend to stay |

---

## Phase 2 — SQL Business Analysis (MySQL)

**File:** `sql/hr_business_questions.sql`

Database: `hr_analytics` | Table: `hr_employee`

### 10 Business Questions & Key Results:

**Q1 — Overall Attrition Rate (Baseline)**
| Total Employees | Employees Left | Attrition Rate |
|----------------|---------------|----------------|
| 1,470 | 237 | **16.12%** |

---

**Q2 — Attrition by Department**
| Department | Total | Left | Rate |
|-----------|-------|------|------|
| Sales | 446 | 92 | **20.63%** |
| Human Resources | 63 | 12 | 19.05% |
| Research & Development | 961 | 133 | **13.84%** (best retention) |

---

**Q3 — Overtime vs Attrition** *(Strongest signal)*
| OverTime | Total | Left | Rate |
|---------|-------|------|------|
| Yes | 416 | 127 | **30.53%** |
| No | 1,054 | 110 | **10.44%** |

> Employees doing overtime leave at **3x the rate** of those who don't.

---

**Q4 — Attrition by Job Level**
| Job Level | Total | Left | Rate |
|----------|-------|------|------|
| 1 (Junior) | 543 | 143 | **26.34%** |
| 2 | 534 | 52 | 9.74% |
| 3 | 218 | 32 | 14.68% |
| 4 | 106 | 5 | 4.72% |
| 5 (Senior) | 69 | 5 | 7.25% |

---

**Q5 — Monthly Income: Left vs Stayed**
| Attrition | Avg Monthly Income | Min | Max |
|----------|-------------------|-----|-----|
| No (Stayed) | **$6,832** | $1,051 | $19,999 |
| Yes (Left) | **$4,787** | $1,009 | $19,859 |

> Employees who left earned **$2,045/month less** on average — a 30% income gap.

---

**Q6 — Attrition by Age Group**
| Age Group | Total | Left | Rate |
|----------|-------|------|------|
| Under 25 | 97 | 38 | **39.18%** |
| 25-34 | 554 | 112 | 20.22% |
| 35-44 | 505 | 51 | 10.10% |
| 45-54 | 245 | 25 | 10.20% |
| 55+ | 69 | 11 | 15.94% |

---

**Q7 — Stock Options vs Attrition**
| Stock Option Level | Total | Left | Rate |
|-------------------|-------|------|------|
| 0 (None) | 631 | 154 | **24.41%** |
| 1 | 596 | 56 | 9.40% |
| 2 | 158 | 12 | **7.59%** (best) |
| 3 | 85 | 15 | 17.65% |

---

**Q8 — Attrition by Job Role**
| Job Role | Rate |
|---------|------|
| Sales Representative | **39.76%** |
| Laboratory Technician | 23.94% |
| Human Resources | 23.08% |
| Research Director | **2.50%** (best) |

---

**Q9 — Job Satisfaction vs Attrition**
| Satisfaction | Label | Rate |
|-------------|-------|------|
| 1 | Low | **22.84%** |
| 2 | Medium | 16.43% |
| 3 | High | 16.52% |
| 4 | Very High | **11.33%** |

---

**Q10 — Average Tenure: Left vs Stayed**
| Attrition | Avg Years at Company | Avg Total Working Years | Avg Years in Role |
|----------|---------------------|------------------------|-------------------|
| Yes (Left) | 5.13 | 8.24 | 2.90 |
| No (Stayed) | 7.37 | 11.86 | 4.48 |

---

## Phase 3 — Power BI Dashboard

**File:** `powerbi/hr_analytics_dashboard.pbix`

### 4-Page Interactive Dashboard:

**Page 1 — Executive Overview**
![Executive Overview](images/page1_executive_overview.png)
- KPI Cards: Total Employees, Employees Left, Attrition Rate, Avg Monthly Income
- Attrition Rate by Department (bar chart)
- Department slicer for interactive filtering

**Page 2 — Attrition Risk**
![Attrition Risk](images/page2_attrition_risk.png)
- Attrition Rate by Job Role
- Attrition Rate by Age Group
- Attrition Rate by Job Level
- Overtime Impact on Attrition (donut chart)

**Page 3 — Compensation**
![Compensation](images/page3_compensation.png)
- Average Monthly Income: Left vs Stayed
- Average Income by Job Level
- Stock Options vs Attrition Rate
- Average Income by Department

**Page 4 — Satisfaction & Tenure**
![Satisfaction & Tenure](images/page4_satisfaction_tenure.png)
- Job Satisfaction vs Attrition Rate
- Work Life Balance vs Attrition
- Average Tenure: Left vs Stayed
- Years in Role vs Attrition

---

## Key Business Findings

### 🔴 Top 3 Attrition Risk Factors:

**1. Overtime is the #1 driver**
Employees working overtime leave at 30.53% vs 10.44% for those who don't — nearly 3x the rate. Reducing mandatory overtime could have an immediate and significant impact on retention.

**2. Compensation gap is significant**
Employees who left earned $2,045/month less on average than those who stayed. Junior employees at Job Level 1 earning around $3K/month face a 26.34% attrition rate — the highest of any level.

**3. Young and junior employees are the highest risk group**
Employees under 25 leave at 39.18% and Job Level 1 employees at 26.34%. Sales Representatives have the highest role-specific attrition at 39.76%.

---

## Recommendations

1. **Reduce overtime** — Implement policies to cap overtime hours, especially in Sales and HR departments where attrition is already above average.
2. **Review entry-level compensation** — Job Level 1 employees earning ~$3K/month are leaving at 26.34%. A salary review for junior roles could significantly reduce attrition.
3. **Expand stock option programs** — Employees with no stock options leave at 24.41% vs 7.59% for Level 2 holders. Broader stock option eligibility is a cost-effective retention tool.
4. **Focus retention efforts on Sales team** — Sales Representatives (39.76%) and Sales Executives (17.48%) need targeted retention programs including career development paths and incentive structures.
5. **Improve onboarding for young employees** — Under-25 attrition at 39.18% suggests early career employees need stronger mentoring, growth opportunities, and engagement programs.

---

## Author

**Vidhya Rasu**
Data Analyst | AI-Augmented Analytics
🔗 [LinkedIn](https://www.linkedin.com/in/vidhya-rasu-mba-74a9b31a5)

---

## License
Educational use only. Dataset remains property of IBM / Kaggle source.