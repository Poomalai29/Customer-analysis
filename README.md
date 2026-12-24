# Customer Data Analysis Project

## 1. Project Overview

This project analyses customer shopping transactions to identify purchasing patterns, customer behaviour, product category performance, payment preferences, and shopping mall activity.

The objective is to transform raw transaction data into meaningful business insights using **MySQL, Python, and Power BI**.

## 2. Project Objectives

- Analyse overall business performance and revenue.
- Understand shopping behaviour across gender and age groups.
- Identify the most popular product categories.
- Analyse customer payment preferences.
- Compare shopping activity across different malls.
- Build an interactive Power BI dashboard to communicate insights.

## 3. Dataset Overview

The dataset contains **99,457 transaction records** and 10 columns.

| Column | Description |
|---|---|
| invoice_no | Invoice / transaction identifier |
| customer_id | Customer identifier |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantity | Number of items purchased |
| price | Unit price |
| payment_method | Payment method |
| invoice_date | Transaction date |
| shopping_mall | Shopping mall |

**Currency:** Turkish Lira (TL)

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data inspection, cleaning and SQL analysis |
| Python | Data preparation and Exploratory Data Analysis |
| Pandas | Data manipulation and analysis |
| Power BI | Interactive dashboard and visualisation |

## 5. Project Workflow

### Step 1: Data Inspection & Cleaning – MySQL

- Inspected database and table structure.
- Checked for missing values.
- Checked for duplicate customer identifiers.
- Identified blank and unwanted spaces in text columns.
- Reviewed data types and numerical ranges.
- Examined distinct values in categorical columns.

### Step 2: Data Preparation – Python

- Loaded and inspected the dataset using Pandas.
- Converted invoice dates into datetime format.
- Created a revenue column.
- Grouped customers into age categories.

**Revenue calculation:**

```python
df['revenue'] = df['price'] * df['quantity']
```

**Age group creation:**

```python
df['age_group'] = pd.cut(
    df['age'],
    bins=[17, 25, 35, 45, 55, 69],
    labels=['18-25', '26-35', '36-45', '46-55', '56-69']
)
```

### Step 3: Exploratory Data Analysis – Python

Analysed:

- Gender-wise shopping distribution.
- Age group distribution.
- Revenue by gender and age group.
- Product category performance.
- Payment method distribution.
- Shopping mall activity.
- Relationships between customer attributes and shopping behaviour.

### Step 4: Dashboard Development – Power BI

Created a two-page interactive dashboard.

**Page 1: Customer Shopping & Business Performance Overview**

- Total Transactions
- Total Revenue
- Total Products Sold
- Average Order Value
- Average Customer Age
- Revenue by Gender
- Revenue by Age Group
- Revenue by Shopping Mall
- Interactive slicers

**Page 2: Product Performance & Customer Payment Insights**

- Transactions by Product Category
- Revenue by Product Category
- Customer Payment Preferences
- Category, Payment Method and Gender slicers

## 6. Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Transactions | 99,457 |
| Total Revenue | Approximately TL 251.5 Million |
| Total Products Sold | 298,712 |
| Average Order Value | Approximately TL 2.53K |
| Average Customer Age | 43.43 Years |

## 7. Key Business Insights

1. **Gender Analysis:** Female customers account for a larger share of transactions and revenue in the dataset.
2. **Age Analysis:** Customers aged 56–69 have the highest transaction count and revenue among the analysed age groups.
3. **Product Analysis:** Clothing is the most frequently purchased product category, with 34,487 transactions.
4. **Payment Analysis:** Cash is the most commonly used payment method, followed by Credit Card and Debit Card.
5. **Shopping Mall Analysis:** Mall of Istanbul records the highest transaction count, followed closely by Kanyon.

## 8. Business Recommendations

- Monitor inventory and product availability in the Clothing category.
- Explore targeted campaigns for different age groups.
- Continue supporting multiple payment methods.
- Study high-transaction shopping malls to identify successful operational practices.
- Analyse profit margins along with revenue before making product or location investment decisions.

## 9. Project Outcome

This project demonstrates an end-to-end data analytics workflow, from data inspection and preparation to exploratory analysis and interactive dashboard development.

It showcases practical skills in SQL, Python, data cleaning, EDA, data visualisation, and business insight generation.

## 10. Future Scope

- Customer segmentation using clustering techniques.
- Customer retention and repeat-purchase analysis.
- Monthly and seasonal sales trend analysis.
- Profitability analysis using product cost data.
- Statistical testing to investigate relationships between customer attributes and shopping behaviour.

---

**Project Type:** Data Analytics  
**Domain:** Retail / Customer Behaviour Analysis  
**Tools:** MySQL | Python | Pandas | Power BI