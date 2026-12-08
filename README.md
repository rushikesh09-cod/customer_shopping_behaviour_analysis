# 🛍️ Customer Shopping Behavior Analysis

## 📌 Overview
A data analysis project showcasing end-to-end customer shopping behavior insights using **Python, SQL, and Power BI**. This project explores demographic trends, purchasing patterns, discount sensitivity, and customer segmentation to uncover actionable recommendations for boosting retail sales and customer retention.

---

## 📂 Dataset
* **Source:** `[Insert Dataset Source, e.g., Kaggle Retail Customer Shopping Dataset]`
* **Size:** `[e.g., 3,900 rows and 18 columns]`
* **Key Features:** 
  * **Demographics:** Age, Gender, Location, Subscription Status
  * **Purchase Details:** Item Purchased, Category, Purchase Amount (USD), Size, Color, Season
  * **Behavioral Metrics:** Review Rating, Shipping Type, Discount Applied, Promo Code Used, Previous Purchases, Frequency of Purchases

---

## 🛠️ Tools & Technologies
* **Programming & Data Analysis:** Python (Pandas, NumPy, Matplotlib, Seaborn)
* **Database & Querying:** SQL (PostgreSQL / MySQL / SQL Server) *(keep the one you used)*
* **Data Visualization:** Power BI
* **Reporting & Presentation:** Written Analytical Report & Gamma (AI Presentation Deck)
* **Development Environment:** Jupyter Notebook / VS Code

---

## 🚀 Project Steps
1. **Data Loading & Exploration (EDA):** Imported the raw dataset into Python and inspected data types, summary statistics, missing values, and distributions.
2. **Data Cleaning & Feature Engineering:** Handled null values, removed duplicates, standardized column names, and created derived columns (such as age groups and purchase frequency tiers).
3. **Database Integration & SQL Analysis:** Loaded the cleaned dataset into a relational database and executed SQL queries (using `GROUP BY`, `CTEs`, `CASE` statements, and Window Functions) to answer core business questions.
4. **Interactive Dashboarding:** Connected the database to Power BI to build a dynamic, multi-page dashboard tracking KPIs, revenue trends, and customer segments.
5. **Reporting & Presentation:** Summarized findings into a detailed analytical report and built an executive-ready presentation deck using **Gamma**.

---

## 📊 Dashboard
The interactive **Power BI dashboard** highlights key business metrics and allows stakeholders to filter data by category, season, gender, and subscription status.

* **Key Visuals:** Total Revenue & Average Order Value KPIs, Revenue by Category & Season, Customer Demographics Breakdown, and Discount vs. Non-Discount Spend.
* *(Tip: Upload a screenshot of your Power BI dashboard to your repo and link it here using `![Dashboard Preview](images/dashboard.png)`)*

---

## 💡 Key Results & Insights
* **Top Revenue Drivers:** `[e.g., The Clothing and Accessories categories generate over 65% of total retail revenue.]`
* **Demographic Trends:** `[e.g., Customers aged 25–44 represent the most active purchasing segment across all seasons.]`
* **Discount Sensitivity:** `[e.g., While discounts drive higher transaction volume, non-discounted orders yield a higher average order value.]`
* **Subscription Impact:** `[e.g., Subscribed customers demonstrate higher repeat purchase frequency compared to non-subscribers.]`

---

## ⚙️ How to Run
1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd customer-shopping-behavior-analysis
   ```
2. **Install Python dependencies:**
   ```bash
   pip install pandas numpy matplotlib seaborn sqlalchemy psycopg2
   ```
3. **Run the Jupyter Notebook:**
   * Open `notebooks/eda_and_cleaning.ipynb` to view the data cleaning steps and exploratory visualizations.
4. **Execute SQL Queries:**
   * Import the cleaned CSV into PostgreSQL/MySQL/SQL Server and run the scripts inside the `sql/` folder.
5. **View the Dashboard & Presentation:**
   * Open `dashboard/customer_behavior.pbix` in Power BI Desktop.
   * View the final report in `docs/analysis_report.pdf` and the presentation deck via `[Insert Gamma Presentation Link]`.
