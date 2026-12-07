# Restock Rhythm: What Brings Grocery App Customers Back?

I wanted to answer one simple question with real data: what makes people come back to a grocery app and buy the same things again?

I picked this because quick commerce is growing so fast in India, and I wanted a project about how real customers behave, not just another sales dashboard.

Apps like Blinkit, Zepto and Instamart live on repeat orders, so I looked at it the way a growth team at a grocery delivery app would. The data is the public Instacart 2017 dataset from the US. It's not Indian data, but the buying habits in it are very close to how quick commerce works here.

I did it end to end: Excel for the first look, SQL for loading and analysis, Python for checking and charts, and Tableau for the dashboard.

Interactive dashboard: [Restock Rhythm on Tableau Public](https://public.tableau.com/app/profile/dheeraj.singh4786/viz/Restock_Rhythm_Dashboard2/CustomerHabits)

![Dashboard page 1](images/dashboard_page1.png)

---

## The questions I asked

1. Which departments and aisles get reordered the most and the least?
2. On which days and at what hours do people order?
3. How long do people wait before ordering again?
4. Which products get reordered the most?
5. Which products do people add to the cart first?
6. Do people reorder more as they place more orders?

## What I found

- 59% of everything people bought was a reorder. So most of a basket is stuff they've bought before.
- Fresh, everyday things get re-bought the most: dairy & eggs (67%), beverages (65%) and produce (65%). Personal care (32%) and pantry (35%) are at the bottom. At aisle level, milk is the highest at 78% and spices are the lowest at just 15%, which makes sense since nobody buys cumin every week.
- About 65% of orders come in between 9 am and 4 pm. Day 0 and Day 1 are the busiest days, with around 600,000 orders each. The dataset doesn't say which weekday "Day 0" is, so I left it as Day 0 to Day 6 instead of guessing.
- Half of all repeat orders (50.4%) come back within 7 days. Another 23% come back within two weeks.
- Bananas are the most reordered product (415,166 times) and also the most common first item in the cart (115,521 orders). Milk, strawberries, spinach and avocados come after.
- The habit builds up order by order. On someone's 1st order nothing is a reorder. By the 5th order half the basket is repeat items, by the 10th it's 63%, and by the 50th it's 82%.

## What I would tell the business

- Keep the daily basics in stock all the time. Milk, eggs, fruit and veg are what bring people back.
- Send a "time to restock?" reminder around day 6 or 7, because that's when half of repeat orders happen anyway.
- Focus offers on getting new customers to their 5th order. That's roughly where half the basket becomes repeat items, so a discount on order 3 is probably worth more than one on order 20.
- Put bananas and milk at the top of the home screen and the "buy again" list, since they're usually the first thing people add.
- Most orders come in between 9 am and 4 pm, so that's when delivery staff are needed most.

## How I did it

| Step | Tool | What I did |
|---|---|---|
| 1. First look | Excel | Profiled a 100,000-order sample, wrote a data dictionary, and kept a log of every data problem and what I decided to do about it |
| 2. Load and clean | SQL (MySQL) | Loaded all 6 files (32 million+ order lines), ran 8 quality checks and built 3 clean views |
| 3. Analysis | SQL | One query per question, then exported the 7 result tables to CSV |
| 4. Check and charts | Python (pandas, Matplotlib, Seaborn) | Checked the SQL results again (row counts, missing values, totals) and made 7 charts |
| 5. Dashboard | Tableau | 2-page interactive dashboard with KPI cards, a Top N slider, hover details and page buttons |

### Problems I ran into

- 120 product names had backslashes and quotes inside them, so my first load quietly lost 333 rows. I only noticed because the row count didn't match. I fixed the load settings and cleaned the names in a view.
- Joining 33 million order lines to the products table kept timing out. Grouping the big table first and joining after that fixed it.
- 1,258 products have "missing" as their department and aisle. I kept them and showed them in grey rather than deleting them.
- The days of the week are just numbers 0 to 6 with no names, so I didn't guess.

Honestly, loading the data took me longer than the analysis. Getting 32 million rows into MySQL without losing any, and without the connection dropping, was the part I spent the most time on.

## Project folder

```
Instacart_Reorder_Analysis/
├── data/
│   └── processed/      7 result tables exported from SQL (CSV)
├── excel/              data profile, data dictionary, data problems log
├── sql/
│   ├── 01_load.sql
│   ├── 02_quality_checks.sql
│   ├── 03_clean_views.sql
│   └── 04_analysis.sql
├── notebooks/
│   └── analysis.ipynb  checks + charts
├── images/             charts and dashboard screenshot
└── tableau/
    └── Restock_Rhythm_Dashboard.twbx
```

The raw data isn't here because the files are too big for GitHub (around 700 MB).

## How to run it yourself

1. Download the Instacart dataset from Kaggle ([Kaggle: Instacart Market Basket Analysis](https://www.kaggle.com/c/instacart-market-basket-analysis)) and put the 6 CSV files in `data/raw/`.
2. In MySQL, run the files in `sql/` in order, 01 to 04. The load step needs `local_infile` turned on.
3. Export the 7 query results to `data/processed/`, or just use the ones already here.
4. Open `notebooks/analysis.ipynb` and run all cells.
5. Open `tableau/Restock_Rhythm_Dashboard.twbx` in Tableau Public.

## Limits of this data

- It's US data from 2017, so the exact numbers won't match Blinkit or Zepto. I'm more interested in the patterns.
- No prices and no real dates, so nothing on revenue or seasons.
- The gap between orders stops at 30 days, so "30+ days" could mean a month or six months.
- It's a sample of Instacart users, not every customer.

## What I'd do next

If I had more time, I'd group customers by how often they order (weekly, monthly, rare) and compare what each group buys. I'd also try to predict which products a customer will reorder next.

---

I'm Dheeraj, based in Noida, and I'm looking for Data Analyst roles. Feedback is welcome, and you can find me on [LinkedIn](https://www.linkedin.com/in/dheeraj-singh-03b0881ba).
