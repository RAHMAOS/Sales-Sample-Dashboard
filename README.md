# 🛒 Sales Dashboard | SQL Server + Power BI

From one flat sales file to a normalized database, an analytical SQL view, and an interactive Power BI dashboard on **50 orders, 17 customers and 20 products** (Aug 2024 – Aug 2025).

![Dashboard preview](images/dashboard-overview.png)

> The data is dummy data, so treat the findings as a demonstration of the method, not as real business results.

---

## 🧭 Project Workflow

1. **Normalized the data.** The flat file (91 rows, 11 columns, customer and product details repeated on every line) was split into `Customers`, `Products`, `Orders` and `OrderDetails`. I rejoined the tables and matched the original rows exactly to confirm nothing was lost.
2. **Designed the data model.** ERD with primary and foreign keys in SQL Server.
3. **Wrote an analytical SQL view.** One row per customer: total orders, total spend, average order value, whether they bought electronics, and first order date. It uses a CTE, because conditions that live at the order level (like how many different products an order has) can't be answered if you group by customer too early.
4. **Built a star schema in Power BI.** The database is normalized, but Power BI works best with a simple star, so orders and order details were merged into one `Fact-Sales` table with `Customers`, `Products` and `Dates` dimensions.
5. **Designed the dashboard** with a custom dark theme, a baked-in background, a navigation bar and region filters.

## 📊 Key Insights

| Finding | Number |
|---|---|
| Total revenue | **$94,905** across **50 orders** |
| Average order value | **$1,898** (the median order is only about **$1,055**, so a few big orders pull the average up) |
| Electronics | **58.5%** of revenue |
| Clothing | most units sold (**99**) but only **6.5%** of revenue (average price per unit $62 vs $631 for electronics) |
| Top product | Sofa **$15.2K**, ahead of TV ($14K) and Laptop ($9.6K) |
| Regions | West + East ≈ **80%** of revenue |
| North | weakest average order value, about **$900** vs about **$2,500** in East |
| Customer concentration | top 3 customers = **39%** of revenue, top 5 = **56%** |

**What I'd do next:** grow North's basket size, and protect and expand the top accounts.

## 🧱 Dashboard Features

- **KPIs:** Total Revenue, Total Orders, Units Sold, Average Order Value
- **Charts:** Revenue trend (Year → Month drill), revenue by category, revenue by region, top products, top customers
- **Filters:** region buttons, category, customer, order date
- **Navigation:** Home (animated welcome page) and Overview

![Welcome page](images/welcome.gif)

## 🗂️ Data Model (Power BI)

```
Products  (ProductID, ProductName, Category)      1 ──< Fact-Sales
Customers (CustomerID, CustomerName, Region)      1 ──< Fact-Sales
Dates     (Date, Year, Month, Month Number)       1 ──< Fact-Sales[OrderDate]
Fact-Sales (OrderDetailID, OrderID, ProductID, CustomerID, OrderDate, Quantity, UnitPrice)
```

## 🧮 DAX Measures

```DAX
Total Revenue = SUMX('Fact-Sales', 'Fact-Sales'[Quantity] * 'Fact-Sales'[UnitPrice])
Total Orders = DISTINCTCOUNT('Fact-Sales'[OrderID])
Units Sold = SUM('Fact-Sales'[Quantity])
Avg Order Value = DIVIDE([Total Revenue], [Total Orders])
Active Customers = DISTINCTCOUNT('Fact-Sales'[CustomerID])

Dates =
ADDCOLUMNS(
    CALENDAR(DATE(2024,8,1), DATE(2025,8,31)),
    "Year", YEAR([Date]),
    "Month Number", YEAR([Date]) * 100 + MONTH([Date]),
    "Month", FORMAT([Date], "MMM yy")
)
```

## 🗄️ SQL

- [`sql/01-create-tables.sql`](sql/01-create-tables.sql): normalized tables and keys
- [`sql/02-customer-summary-view.sql`](sql/02-customer-summary-view.sql): the analytical view (with CTE)
- [`docs/erd.png`](docs/erd.png): entity-relationship diagram

## 🎨 Design

- Theme: [`theme/sales-neon-night-theme.json`](theme/sales-neon-night-theme.json)
- Background (1920 × 1080): [`design/background-1920x1080.png`](design/background-1920x1080.png)

## 🚀 How to Open

1. Install [Power BI Desktop](https://powerbi.microsoft.com/desktop/) (Windows only).
2. Download `Sales-Dashboard.pbix` and open it. If asked for the data source, point it to `data/SalesDummyData.xlsx`.
3. To use the theme: **View → Themes → Browse for themes**.

## 📁 Repository Structure

```
├── Sales-Dashboard.pbix
├── README.md
├── data/SalesDummyData.xlsx

│   ├── 01-create-tables.sql
│   └── 02-customer-summary-view.sql
├── theme/sales-neon-night-theme.json
├── design/
│   ├── background-1920x1080.png
│   └── welcome.gif
├── images/
│   ├── dashboard-overview.png

└── erd.png
```

## 🛠️ Tools

SQL Server · Power BI Desktop · DAX · Power Query · Python (Pillow, for the background and GIF)

## 👤 Author

**Rahma Osama** — [LinkedIn](https://www.linkedin.com/in/your-profile) · [GitHub](https://github.com/your-username)
