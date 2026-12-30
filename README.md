# E-commerce Delivery Performance Analysis

Analysis of delivered orders from Brazil to compare delivery times, delays and review scores.

**Tools:** Python, Pandas, SQLite SQL, Matplotlib

See [delivery_analysis.ipynb](delivery_analysis.ipynb) and [delivery_queries.sql](delivery_queries.sql).

## Data

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). The dataset is used for non-commercial learning. Dataset-derived outputs in this folder are shared under CC BY-NC-SA 4.0.

Download the original dataset from Kaggle, then extract these three files into a folder named `data` beside the notebook:

- `olist_orders_dataset.csv`
- `olist_customers_dataset.csv`
- `olist_order_reviews_dataset.csv`

The raw data is not committed. The notebook selects only the columns needed and does not include customer review text. Install the packages with `pip install -r requirements.txt`, start Jupyter with `jupyter notebook`, open the notebook and run all cells.

## Findings

- 96,470 delivered orders with usable dates, average delivery time 12.56 days.
- 6.77% arrived after the estimated delivery date.
- Average review score: 4.29/5 for on-time orders; 2.27/5 for late orders.
- Maranhão (MA) had the highest late rate among states with at least 500 orders (17.43%).

Delivery days are elapsed days from purchase to delivery; late means arrival after the estimated calendar date. Undelivered orders are excluded. Review scores are averaged per order before joining so multiple reviews don't inflate the order count.
