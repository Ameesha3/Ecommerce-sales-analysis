# E-Commerce Sales Analytics | Python, MySQL & Power BI

An end-to-end data analytics project focused on data quality, sales performance, product and regional analysis, customer behavior, and operational insights using Python, MySQL, and Power BI.

---

## 1. Project Overview

This project analyzes an e-commerce sales dataset containing 5,000 records to understand revenue performance, product category contribution, regional sales patterns, customer purchasing behavior, payment preferences, discount patterns, and delivery performance.

The project follows an end-to-end analytics workflow:

1. **Python:** Data profiling, quality checks, validation, cleaning, and documentation.
2. **MySQL:** Business-focused SQL queries, KPI calculations, and sales analysis.
3. **Power BI:** Interactive dashboard development and business performance reporting.

**Business objective:** Convert raw sales records into meaningful insights that can support sales monitoring, product planning, regional performance evaluation, and operational analysis.

## 2. Business Problems

The analysis addresses the following questions:

- What is the overall sales performance?
- How does revenue vary across months?
- Which product categories generate the highest revenue?
- Which regions contribute the most revenue?
- How do product categories perform across different regions?
- Which categories have the highest average discounts?
- Which payment methods are used most frequently?
- Who are the highest revenue-generating customers?
- How do repeat and one-time customer patterns differ?
- How does delivery performance vary across regions?
- How do customer ratings vary with delivery duration?
- How does average customer rating vary across regions?

## 3. Dataset Overview

| Metric | Value |
|---|---:|
| Total records | 5,000 |
| Total customers | 989 |
| Total revenue | $5,109,775.74 |
| Total orders | Approximately 5,000 |
| Units sold | Approximately 20,000 |
| Average order value | Approximately $1.02K |
| Average delivery time | Approximately 6 days |

*Note: The order count and average order value should be interpreted using distinct `order_id` values. Confirm the order-level grain before treating every row as a separate order.*

### Dataset columns

| Column | Description |
|---|---|
| `order_id` | Order identifier |
| `order_date` | Date of the order |
| `customer_id` | Customer identifier |
| `product_category` | Product category |
| `region` | Sales region |
| `quantity` | Units purchased |
| `unit_price` | Price per unit |
| `discount` | Discount applied |
| `payment_method` | Payment method |
| `delivery_days` | Delivery duration |
| `customer_rating` | Customer rating |
| `revenue` | Revenue generated |

## 4. Tools & Technologies

| Tool / Technology | Application |
|---|---|
| Python | Data profiling, cleaning, validation, and exploratory analysis |
| Pandas | Data manipulation and cleaning |
| NumPy | Numerical analysis |
| MySQL | SQL-based business analysis |
| Power BI | Interactive dashboards and reporting |
| DAX | Measures and KPI calculations |
| Excel / CSV | Data storage and exchange |
| GitHub | Version control and project documentation |

## 5. Project Workflow

### Phase 1: Data Profiling & Cleaning — Python

The initial data preparation focused on understanding the dataset and checking its quality before business analysis.

**Tasks performed:**

- Dataset inspection and profiling
- Missing-value analysis
- Duplicate record checks
- Data type validation
- Numeric and categorical summaries
- Outlier detection using the IQR method
- Invalid record and business-rule checks
- Revenue consistency validation
- Data cleaning documentation
- Exporting the processed dataset for SQL analysis

**Data quality observations:**

- 67 revenue outliers were identified using the IQR method. They were retained rather than automatically removed.
- 3,207 records had dates later than the original analysis reference date of November 28, 2026.
- The inspected dataset contained one record per calendar date.

**Data quality consideration:** The dataset's provenance has not been independently verified. Its date distribution is unusual. The analysis should therefore be interpreted as an analysis of the supplied dataset, not as verified performance data from a real e-commerce business.

### Phase 2: Business Analysis — MySQL

SQL was used to answer business questions and analyze sales performance.

**Analysis areas:**

- Overall sales KPIs
- Monthly revenue distribution
- Revenue by product category
- Revenue by region
- Category performance across regions
- Customer revenue contribution
- Customer purchasing patterns
- Discount analysis
- Payment method distribution
- Delivery performance
- Customer rating analysis

**SQL techniques used:**

- Aggregations: `SUM()`, `COUNT()`, `AVG()`
- Grouping and filtering: `GROUP BY`, `HAVING`, `WHERE`
- Conditional logic: `CASE WHEN`
- Common Table Expressions (CTEs)
- Window functions and ranking
- Revenue contribution calculations
- Customer-level analysis

### Phase 3: Dashboard Development — Power BI

An interactive three-page dashboard was developed to present the analysis.

#### Page 1 — Overview

**Purpose:** Monitor overall sales performance through key metrics and high-level comparisons.

**KPIs:**
- Total Customers
- Average Order Value
- Total Revenue
- Average Delivery Days
- Total Orders
- Units Sold

**Visualizations:**
- Monthly Revenue Distribution
- Revenue by Product Category
- Orders by Payment Method
- Revenue by Region

**Slicers:**
- Region
- Product Category
- Customer Rating
- Payment Method

![Overview Dashboard](screenshots/overview.png)

#### Page 2 — Product & Region Analysis

**Purpose:** Compare product category performance, regional revenue, and discount patterns.

**Visualizations:**
- Units Sold by Product Category
- Product Category Revenue by Region
- Average Discount by Product Category
- Product Category and Region Matrix

**Slicers:**
- Region
- Product Category

![Product and Region Dashboard](screenshots/product_region_analysis.png)

#### Page 3 — Customers & Operations Analysis

**Purpose:** Explore customer contribution, customer ratings, and delivery performance.

**Visualizations:**
- Top 10 Customers by Revenue
- Repeat vs One-time Customers by Region
- Order Count by Customer Rating
- Average Delivery Days by Region
- Average Rating by Delivery Days
- Average Rating by Region

**Slicers:**
- Region
- Product Category
- Delivery Days
- Year

![Customer and Operations Dashboard](screenshots/customers_operations_analysis.png)

*Dashboard note: The customer classification and rating visuals should be checked against their underlying Power BI measures and SQL results before using them for numerical business conclusions.*

---

# 6. Business Questions & Findings

## Business Question 1: What is the overall sales performance?

**Result:**

- Total revenue: **$5,109,775.74**
- Total customers: **989**
- Total orders: **Approximately 5,000**
- Units sold: **Approximately 20,000**
- Average order value: **Approximately $1.02K**
- Average delivery time: **Approximately 6 days**

**Insight:**

The dataset records approximately $5.11 million in revenue across 989 customers, with an average delivery duration of around six days.

**Business Implication:**

These KPIs provide a starting point for monitoring sales activity, customer volume, order value, and delivery performance.

**Limitation:**

The figures describe the supplied dataset. They do not establish business growth or profitability because there is no verified comparison period or cost information.

## Business Question 2: How does revenue vary across months?

**Result:**

| Month | Revenue |
|---|---:|
| January | $426K |
| February | $414K |
| March | $425K |
| April | $399K |
| May | $480K |
| June | $443K |
| July | $441K |
| August | $461K |
| September | $402K |
| October | $408K |
| November | $411K |
| December | $401K |

- Highest displayed month: **May — approximately $480K**
- Lowest displayed month: **April — approximately $399K**

**Insight:**

May has the highest displayed revenue among the month categories, while April has the lowest.

**Business Implication:**

The business could investigate product demand, customer purchasing patterns, and promotional activity around higher- and lower-revenue months.

**Limitation:**

The current chart groups records by month name rather than chronological Year-Month. It does not establish month-over-month growth or seasonality across years.

## Business Question 3: Which product categories generate the highest revenue?

**Result:**

| Product Category | Revenue | Contribution |
|---|---:|---:|
| Electronics | $1,829,899.22 | 35.81% |
| Clothing | $1,531,931.72 | 29.98% |
| Home | $982,083.92 | 19.22% |
| Beauty | $765,860.88 | 14.99% |
| **Total** | **$5,109,775.74** | **100%** |

- Highest revenue category: **Electronics**
- Category revenue: **$1,829,899.22**
- Contribution to total revenue: **35.81%**

**Insight:**

Electronics contributes the largest share of total revenue, accounting for approximately 35.81% of sales. Clothing is the second-largest category, contributing approximately 29.98%.

**Business Implication:**

The business could prioritize inventory planning and marketing analysis for Electronics and Clothing while monitoring their contribution to overall revenue.

**Limitation:**

This analysis identifies revenue contribution but does not establish profitability because product costs and operating expenses are not available in the dataset.

## Business Question 4: Which region generates the highest revenue?

**Result:**

| Region | Revenue | Contribution |
|---|---:|---:|
| West | $1,345,582.16 | 26.33% |
| North | $1,281,508.45 | 25.08% |
| South | $1,246,640.90 | 24.40% |
| East | $1,236,044.23 | 24.19% |
| **Total** | **$5,109,775.74** | **100%** |

- Highest revenue region: **West**
- Regional revenue: **$1,345,582.16**
- Contribution to total revenue: **26.33%**

**Insight:**

The West region generates the highest revenue. However, revenue contributions across all four regions are relatively close.

**Business Implication:**

The business could examine the West region's product mix and customer behavior to understand its higher revenue contribution and identify opportunities in other regions.

**Limitation:**

Revenue alone does not measure regional profitability. Marketing expenditure, logistics costs, and regional operating expenses are unavailable.

## Business Question 5: How do product categories perform across regions?

**Result:**

The category-region matrix compares revenue across four product categories and four regions.

- Electronics is the highest revenue-generating category overall.
- Clothing is the second-highest revenue-generating category.
- Category revenue differs across the four regions.

**Insight:**

Product category performance varies by region. The highest-revenue category overall does not necessarily contribute equally in every region.

**Business Implication:**

The business could use regional category performance to support localized product promotions and inventory allocation.

**Limitation:**

Revenue differences do not explain why customers prefer particular products. Customer preferences, marketing activity, stock availability, and product costs are not available.

## Business Question 6: Which product category has the highest average discount?

**Result:**

| Product Category | Average Discount |
|---|---:|
| Clothing | 18.4% |
| Beauty | 18.1% |
| Home | 17.8% |
| Electronics | 17.7% |

- Highest average discount: **Clothing**
- Average discount: **18.4%**

**Insight:**

Clothing has the highest average discount, while Electronics has the lowest average discount among the four categories.

**Business Implication:**

The business could review discount policies across categories and compare discount levels with sales volume and revenue before changing promotional strategies.

**Limitation:**

This analysis compares average discounts only. It does not establish whether discounts increase sales or reduce profitability because transaction-level costs and a comparable no-discount baseline are unavailable.

## Business Question 7: Which payment method is used most frequently?

**Result:**

| Payment Method | Record Count | Share |
|---|---:|---:|
| Card | 2,270 | 45.4% |
| COD | 1,774 | 35.48% |
| Wallet | 956 | 19.12% |
| **Total** | **5,000** | **100%** |

- Most frequently used payment method: **Card**
- Card records: **2,270**
- Share of records: **45.4%**

**Insight:**

Card is the most frequently used payment method, followed by Cash on Delivery and Wallet.

**Business Implication:**

The business could monitor payment-method usage and ensure a smooth card payment experience while evaluating opportunities to improve payment convenience.

**Limitation:**

Record counts do not indicate payment success rates, transaction fees, failed payments, or the reasons behind customer payment choices.

## Business Question 8: Who are the highest revenue-generating customers?

**Result:**

- Analysis: Top 10 customers ranked by revenue.
- Ranking method: Top N filter based on Total Revenue.
- Number of customers displayed: 10.

**Insight:**

Customer-level revenue ranking helps identify customers who contribute the most to recorded sales.

**Business Implication:**

The business could investigate purchasing patterns among high-revenue customers and evaluate suitable retention strategies.

**Limitation:**

The ranking does not establish customer lifetime value or future purchase likelihood. Exact customer rankings and revenue values should be checked against a customer-level SQL aggregation before being reported.

## Business Question 9: How do repeat and one-time customer patterns differ?

**Result:**

The dashboard includes a visual intended to compare repeat and one-time customers by region.

**Insight:**

Purchase frequency can help distinguish customers who purchase repeatedly from those who purchase only once.

**Business Implication:**

Once the customer classification is validated, the business could compare repeat-purchase behavior across regions and investigate customer retention opportunities.

**Limitation:**

The current customer classification visual requires verification of its measures, legend, and regional grouping. No numerical repeat-customer conclusion is reported until that validation is complete.

## Business Question 10: How does average delivery time vary across regions?

**Result:**

| Region | Average Delivery Days |
|---|---:|
| South | 6.2 |
| North | 6.1 |
| East | 6.1 |
| West | 6.1 |

- Highest displayed average delivery time: **South — approximately 6.2 days**
- Other regions: **Approximately 6.1 days**

**Insight:**

Average delivery time is relatively similar across all four regions, with South showing a slightly higher displayed average.

**Business Implication:**

The business could monitor regional delivery operations and investigate whether the difference remains consistent over time.

**Limitation:**

Average delivery days alone does not identify the causes of delivery delays. Shipping distance, logistics partners, dispatch time, and promised delivery dates are unavailable.

## Business Question 11: How does average customer rating vary across delivery times?

**Result:**

The dashboard displays average ratings ranging approximately from **2.89 to 3.07** across delivery-day values.

**Insight:**

The displayed average ratings vary across delivery durations, but the differences are relatively small.

**Business Implication:**

The business could monitor customer ratings alongside delivery performance and investigate whether longer delivery times are associated with lower customer satisfaction.

**Limitation:**

This is descriptive analysis and does not establish that delivery time causes a change in customer rating. The underlying visual fields and aggregation should be validated before making a stronger conclusion.

## Business Question 12: How does average customer rating vary by region?

**Result:**

The dashboard displays an average rating of approximately **3.0** for North, East, South, and West.

**Insight:**

The displayed regional averages are similar at the current rounding precision.

**Business Implication:**

The business could monitor customer feedback across all regions and investigate specific complaints rather than assuming one region has significantly better customer satisfaction.

**Limitation:**

Rounded averages can hide differences in the underlying rating distribution. The rating measures and visual aggregation should be validated before drawing stronger conclusions.

---

## 7. Key Business Findings

1. Electronics is the largest revenue-generating category, contributing approximately **35.81%** of total revenue.
2. Clothing contributes approximately **29.98%** of revenue and has the highest average discount at **18.4%**.
3. West is the highest-revenue region, contributing approximately **26.33%** of total revenue.
4. Card is the most frequently used payment method, representing **45.4%** of records.
5. Average delivery time is approximately six days across the four regions.
6. May has the highest displayed revenue among month-name categories, but the current visual does not establish a chronological monthly trend.
7. Customer retention and rating-related conclusions require validation of their underlying measures and fields.

## 8. Business Recommendations

- **Category planning:** Monitor Electronics and Clothing because together they contribute approximately 65.79% of total revenue.
- **Discount monitoring:** Review Clothing's discount levels and compare them with revenue and units sold.
- **Regional analysis:** Investigate the West region's product mix and customer behavior to understand its higher revenue contribution.
- **Payment experience:** Monitor payment-method usage and maintain a reliable card payment experience.
- **Delivery monitoring:** Review delivery performance by region and investigate operational factors behind differences.
- **Customer retention:** Validate repeat-purchase classification before developing retention recommendations.
- **Time-series improvement:** Use a Year-Month field for chronological revenue analysis.

## 9. Project Limitations

- Dataset provenance has not been independently verified.
- The dataset contains an unusual date distribution, including future-dated records relative to the original analysis reference date.
- Product costs, operating expenses, and profit margins are unavailable.
- Revenue analysis cannot be interpreted as profitability analysis.
- The current month-name chart does not show a chronological monthly trend.
- Customer retention and rating-related visuals require further validation.
- The analysis is descriptive and does not establish causation.

## 10. Conclusion

This project demonstrates an end-to-end data analytics workflow using Python, MySQL, and Power BI.

Python was used to profile, validate, and prepare the dataset. MySQL was used to perform business-focused analysis, and Power BI was used to present sales, product, regional, customer, and operational metrics through an interactive dashboard.

The analysis identifies Electronics as the largest revenue contributor, West as the highest-revenue region, Clothing as the category with the highest average discount, and Card as the most frequently used payment method.

The project also highlights the importance of data quality, metric validation, and careful interpretation before converting dashboard results into business recommendations.

---

## 11. Repository Structure

Update the filenames below to match the actual files committed to GitHub.

```text
ecommerce-sales-analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│       └── ecommerce_cleaned.csv
│
├── notebooks/
│   └── data_analysis.ipynb
├── sql/
│   └── ecommerce_business_analysis.sql
│
├── powerbi/
│   └── ecommerce_sales_dashboard.pbix
│
├── screenshots/
│   ├── overview.png
│   ├── product_region_analysis.png
│   └── customers_operations_analysis.png
│
├── documentation/
│   └── data_cleaning_log.md
│
└── README.md
```

## 12. How to Use This Project

1. Clone or download this repository.
2. Review the Python profiling and data-cleaning documentation.
3. Load the processed CSV file into MySQL.
4. Execute the SQL business-analysis queries.
5. Open the Power BI `.pbix` file.
6. Refresh the dataset connection if required.
7. Explore the dashboard using the available slicers.


 ## Screeshots: https://github.com/Ameesha3/Ecommerce-sales-analysis/blob/main/Overview(Page1).png
 https://github.com/Ameesha3/Ecommerce-sales-analysis/blob/main/Product%20%26%20region%20Analaysis(Page2).png
 https://github.com/Ameesha3/Ecommerce-sales-analysis/blob/main/Customers%20%26%20Operation%20Analysis(Page3).png
## 13. Author

**Ameesha Srivastav**

- **GitHub:** https://github.com/Ameesha3
- **LinkedIn:** https://www.linkedin.com/in/ameeshasrivastav/

**Skills demonstrated:** Python | Pandas | NumPy | MySQL | SQL | Power BI | DAX | Data Cleaning | Data Profiling | Data Validation | Exploratory Data Analysis | Business Analysis | Data Visualization
