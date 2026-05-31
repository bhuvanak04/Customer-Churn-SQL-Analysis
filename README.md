# Customer Churn Analysis
**Tool:** SQL (SQLite) | **Dataset:** Telco Customer Churn (Kaggle, 7,043 records)

## Business Question
Which customers are most likely to churn, and what actions can the business take to retain them?

---

## Key Findings

**1. Overall Churn Rate: 26%**
- 1,869 out of 7,043 customers churned
- Retaining even 10% of churned customers could significantly impact revenue

**2. Contract Type is the Strongest Churn Predictor**
- Month-to-month customers: 43% churn rate (1,655 out of 3,875)
- One year contracts: 11% churn rate (166 out of 1,473)
- Two year contracts: 3% churn rate (48 out of 1,695)
- Month-to-month customers churn at 14x the rate of two-year customers

**3. Churned Customers Pay More**
- Average monthly charge for churned customers: $74.44
- Average monthly charge for retained customers: $61.27
- High-paying customers are leaving — a direct revenue risk

**4. New Customers Are the Highest Risk**
- 0-1 year tenure: 48% churn rate (999 out of 2,069)
- 1-2 years tenure: 30% churn rate (309 out of 1,047)
- 4+ years tenure: 10% churn rate (222 out of 2,303)
- The first year is the most critical window for retention

**5. Fiber Optic Customers Churn at Alarming Rates**
- Fiber optic churn rate: 42% (1,297 out of 3,096)
- DSL churn rate: 19% (459 out of 2,421)
- No internet service churn rate: 7% (113 out of 1,526)
- Despite paying more, fiber optic customers are the least satisfied

**6. Electronic Check Users Are the Biggest At-Risk Segment**
- Month-to-month + Electronic check: 994 churned customers at avg $77.78/month
- This single segment accounts for 53% of all churned customers
- Automatic payment methods correlate with lower churn

**7. Senior Citizens Churn at Nearly Double the Rate**
- Senior citizen churn rate: 42% (476 out of 1,142)
- Non-senior churn rate: 24% (1,393 out of 5,901)


## Business Recommendations
1. **Incentivize long-term contracts** — offer discounts to move month-to-month customers to annual plans, which could reduce churn by up to 40%
2. **Launch a 90-day onboarding program** — nearly half of all churn happens in year one; early engagement is critical
3. **Investigate fiber optic service quality** — a 42% churn rate suggests a product or pricing issue that needs urgent attention
4. **Target electronic check users** with auto-pay incentives to reduce friction and improve retention
5. **Create a senior citizen retention program** — tailored support and pricing for the 42% churn-rate segment

---

## Files
- `analysis.sql` — all SQL queries used in this analysis

## How to Run
1. Download the dataset from [Kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)
2. Import CSV into DB Browser for SQLite
3. Run queries from `analysis.sql`