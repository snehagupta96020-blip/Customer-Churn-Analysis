# Customer Churn & Revenue Analysis

## Business Problem
A telecom company is losing customers. Which customers are leaving,
why are they leaving, and how much revenue is at risk?

## Dataset
Telco Customer Churn dataset (Kaggle): 7,043 customers and 21 columns.

## Tools Used
- Python (pandas, numpy, matplotlib) for cleaning and analysis
- SQL (SQLite) for business queries
- Power BI for the dashboard
- GitHub for version control

## Dashboard
![Dashboard](dashboard.png)

## Key Findings
1. **26.5% of customers left** (1,869 out of 7,043), about 1 in every 4.
2. **Churned customers cost about 139,131 per month**, about 1.67 million per year.
3. **Month-to-month contracts churn at 42.7%**, compared with 11.3% for one-year
   and 2.8% for two-year contracts.
4. **Month-to-month customers cause about 87% of all revenue lost.**
5. **New customers leave the most.** Churn falls steadily as customers stay longer.
6. **High Risk customers** (month-to-month and paying 70 or more per month) churn
   at **52.8%**, about double the company average.
7. **Fiber optic customers churn at 41.9%**, much higher than the 26.5% company average.
   This is worth investigating (price, service quality or competition).

## Charts

### Churn Rate by Contract Type
![Churn by contract](churn_by_contract.png)

**Takeaway:** Month-to-month customers churn at about 42.7%, roughly 15 times the rate of two-year customers.

### Churn Rate by Tenure Group
![Churn by tenure](churn_by_tenure.png)

**Takeaway:** The newest customers (0-12 months) churn the most, and churn falls steadily as customers stay longer.

### Monthly Revenue Lost by Risk Segment
![Revenue lost by risk](revenue_lost_by_risk.png)

**Takeaway:** High Risk customers are about 30% of the customer base but cause about 70% of the monthly revenue lost.

## Customer Risk Segments (My Own Addition)
I grouped every customer into a risk level using simple rules:

| Segment | Rule | Customers | Churn % | Monthly revenue lost |
|---|---|---|---|---|
| High Risk | Month-to-month and charges 70 or above | 2,104 | 52.8% | 96,997 |
| Medium Risk | Other month-to-month, or any customer with 12 months or less | 1,963 | 28.4% | 24,503 |
| Low Risk | Everyone else | 2,976 | 6.8% | 17,631 |

I checked that the segments work: churn goes down from High to Medium to Low.

## Recommendations
1. **Move month-to-month customers to longer contracts** with a small discount or a
   free service, because this group causes 87% of the revenue lost.
2. **Focus on the first 12 months.** Welcome calls and early offers can help,
   since new customers are the most likely to leave.
3. **Call High Risk customers first.** If the company wins back just 10% of the
   revenue lost from this group, it saves about 9,700 per month, about 116,000 per year.

## Project Files
| File | What it is |
|---|---|
| `telco_churn_raw.csv` | Original data |
| `telco_churn_cleaned.csv` | Cleaned data with new columns |
| `cleaning_01.ipynb` | Python cleaning and analysis notebook |
| `queries.sql` | SQL queries |
| `churn_dashboard.pbix` | Power BI dashboard file |
| `dashboard.png` | Dashboard screenshot |

## How to Run
1. Download the files.
2. Open `cleaning_01.ipynb` in Jupyter Notebook.
3. Run the cells from top to bottom.
4. Open `churn_dashboard.pbix` in Power BI Desktop.

