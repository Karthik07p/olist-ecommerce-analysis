# Olist E-Commerce Sales and Customer Analysis

I used SQL, Python, and Power BI to explore sales, repeat buying, delivery delays, and payment behavior in a Brazilian marketplace.

## Findings

- Late deliveries averaged **2.27/5** from 6,381 reviews. On-time deliveries averaged **4.29/5** from 89,443 reviews, a gap of 2.02 points. This comparison describes an association.
- **6.77%** of 96,470 delivered orders with both dates arrived after the promised date. Alagoas had the highest observed rate at **21.41%** across 397 eligible deliveries.
- **2,801 of 93,358** customers with a delivered order placed two or more during the observed period, a repeat purchase rate of **3.00%**.
- Delivered orders generated **R$13.22 million** in item sales. The ten largest categories accounted for **62.43%**, led by health and beauty at **9.33%**.
- Delivered orders with seven or more instalments averaged **R$334.28** paid, compared with **R$120.21** for orders with one instalment. Orders with multiple payment methods have a separate `Mixed` label in the payment-type comparison.

## Business questions

1. How did delivered orders, item sales, and average order value change month to month?
2. How often did customers come back?
3. Which categories contributed the most to item sales?
4. Where were late deliveries most common, and how did late and on-time reviews compare?
5. How did amount paid and review scores vary by payment method and instalment count?

## Data and definitions

The [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) contains 99,441 orders from September 2016 through October 2018. I loaded eight source tables. The geolocation file was unnecessary because the customer table already supplies state.

Item sales sum item prices on delivered orders and exclude freight. Amount paid sums all payment records for an order. I kept the most recently answered review per order, used the recurring customer ID for repeat purchases, and grouped items and payments before joining them to orders. A delivery is late when its calendar date is after its estimated delivery date. The monthly trend uses January 2017 through August 2018 to leave out the sparse endpoints.

## Reproduce the analysis

1. Download the Kaggle archive and extract the CSVs to `data/raw/`.
2. From the repository directory, run `python -m pip install -r requirements.txt`, then `jupyter notebook`.
3. Open [the notebook](notebooks/olist_analysis.ipynb) and run all cells. It profiles the data, writes three cleaned CSVs to `data/clean/`, runs the [SQL queries](sql/business_questions.sql), and saves the charts to `images/`. The SQL runs locally with SQLite by default. To use MySQL 8, create an empty `olist` database and set `OLIST_MYSQL_URL` to your SQLAlchemy connection URL before launching Jupyter.

## Power BI model

Open [the Power BI report](dashboard/olist_dashboard.pbix) in Desktop. It has the imported data saved in the file, so you can explore it immediately. To refresh on another computer, regenerate the cleaned CSVs and update the three CSV paths in Power Query. The MySQL connector is another option for future refreshes.

`orders_clean` and `products_clean` each have a one-to-many relationship to `items_clean`. When year or state changes, the selected orders filter their line items, and the category chart reranks categories by their sales in that selection. The cards use DAX measures recalculated under the current filters. Average order value uses `DIVIDE` to handle an empty order count, and late delivery rate averages the 0/1 late indicator over rows with both dates.

![Power BI report showing sales, orders, delivery timing, category rankings, and repeat purchases](dashboard/dashboard.png)
