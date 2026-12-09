# Egypt Retail — Sales & Customer Support Analysis

End-to-end data analysis project: **SQL Server → Python (pandas) → Power BI**.
I cleaned messy e-commerce data, built a star-schema model, and made a 2-page dashboard that answers two questions:

1. **Where do sales come from, and where is money lost?**
2. **Why do customers contact support, and what makes them unhappy?**

> Dataset: simulated Egyptian e-commerce data (Jan 2024 – Dec 2025), used for practice.

📎 **LinkedIn post:** https://lnkd.in/p/eRVjRR3C
📄 **Full insights and recommendations (English + Arabic):** [docs/insights.md](docs/insights.md)

## Dashboard

**Sales overview**

![Sales overview](images/sales_page.png)

**Customer support**

![Customer support](images/support_page.png)

## Dataset

| Table | Rows | One row = |
|---|---|---|
| `customers` | 6,630 | one customer |
| `products` | 110 | one product |
| `orders` | 42,108 | one order |
| `order_items` | 75,907 | one product line inside an order |
| `support_tickets` | 7,985 | one support ticket |

## Workflow

1. **SQL Server:** import raw files, profile them, remove duplicates with `ROW_NUMBER()`, and build one view per grain:
   - `vw_sales` — one row per order line (75,156 rows)
   - `vw_support` — one row per ticket (7,906 rows)
2. **Python (pandas + SQLAlchemy):** pull the views, clean them, export CSV files.
3. **Power BI:** star schema, 22 DAX measures, 2 dashboard pages.

## Data cleaning

| Problem | What I did |
|---|---|
| 622 duplicate orders, 751 duplicate order lines, 79 duplicate tickets | Removed in SQL with `ROW_NUMBER()` (the duplicates were exact copies) |
| Dates in **4 different formats** (`2024-10-25`, `25/10/2024`, `25-Oct-2024`, `10-25-2024`) | Parsed each format separately. `dayfirst=True` gave about 22,800 wrong order dates in the sales data, so I did not use it |
| Same value written many ways (payment method: 20 spellings, issue type: 21, gender: 8, cities) | Standardized with `strip()` + mapping dictionaries |
| `unit_price_egp` stored as text (`"1,357 EGP"`) | Removed the comma and `EGP`, converted to float |
| Quantity `-1` and `0`, shipping fee `-35`, age `0` | `-1 → 1` and `-35 → 35` (looked like data-entry errors), `0 → NaN` |
| `delay_days` had impossible values (`-3`) | Recomputed from `delivery_date − order_date − promised_days` |
| 243 prices more than 5× the list price | Set to `NaN` (normal prices are 0.97–1.77× list price) |
| 47 tickets resolved before they were created | Recomputed `resolved_at` from `created_at + resolution_hours` |
| Open / Escalated tickets with resolution time and CSAT | Set to `NaN` (assumption: the ticket status is right, the dates are not) |
| Missing `discount_pct` | Filled from the coupon code (each coupon has one discount) |

### Known issues (not fixed)

- **Missing unit cost for 3 products** (`1013`, `1043`, `1080`). Profit counts a missing cost as 0, so profit and margin are slightly overstated: the margin is **38.8%** on rows where both price and cost are known, vs **40.33%** on the dashboard.
- **`signup_date` is after `order_date`** in about 20% of order lines (15,006 of 75,156). The dashboard does not use `signup_date`.
- **Missing quantity or price:** revenue is blank for 1,067 delivered order lines (1.7%).

## Data model

Star schema with 6 tables: `Customers`, `Products`, `Date` (dimensions), `Orders` (one row per order, the bridge), `sales_cleaned` and `support_cleaned` (facts).
All relationships are one-to-many. `Orders` connects sales and support, so one filter works on both pages.

**Key definitions:** Net Revenue = delivered orders only, after discount. Profit = Net Revenue − unit cost (missing cost counted as 0, see above).

## Key insights

- **Growth:** net revenue grew **+44.8%** (281.9M EGP in 2024 → 408.2M in 2025).
- **Concentration:** 3 categories (Mobiles & Tablets, Electronics & Laptops, Home Appliances) make **91.1%** of net revenue.
- **Margins:** Fashion (61%) and Beauty (58%) have the best margins but only 7.8% of revenue.
- **Lost revenue:** about **15% of order value** (120M EGP) is cancelled or returned.
- **Cash on Delivery** has the highest cancellation rate: it is 46% of orders but **73% of cancellations** (13.2% cancelled vs about 4% for other payment methods).
- **- **Late delivery:** - A 1-day delay does not raise ticket volume (about 9.2 tickets per 100 orders at 0 and 1 day), but CSAT already drops from 3.52 to 3.23. From 2 days it is **38–40 per 100 orders (4×)**, and CSAT keeps falling to 2.42 (5 days).5 days).
- **Support speed:** faster resolution is linked to higher CSAT (3.64 within 12 hours, 1.79 after 48 hours). Harder tickets probably take longer, so this is a link, not proof.

## Recommendations

1. Alert and escalate orders that will be 2+ days late. Give far governorates (Aswan, Red Sea, Sohag) longer promised days.
2. Test confirming COD orders before shipping, and a small discount for digital payment.
3. Set a 24-hour target for solving tickets.
4. Grow high-margin categories (Fashion, Beauty) and reduce Fashion returns.

## Tools

SQL Server (T-SQL, CTEs, window functions) · Python (pandas, NumPy, SQLAlchemy) · Power BI (DAX, Power Query, data modeling)

## Repository structure

```
├── Data/           # CSV files
├── images/         # dashboard screenshots (sales_page.png, support_page.png)
├── python/         # cleaning scripts (sales and support)
├── sql/            # profiling and views
├── docs/           # insights.md
└── README.md
```

---

<div dir="rtl">

## نبذة بالعربي

مشروع تحليل بيانات كامل على بيانات متجر إلكتروني مصري (داتا تجريبية، يناير 2024 – ديسمبر 2025): **SQL Server ← Python ← Power BI**.

- نضّفت الداتا (تكرار، تواريخ بـ 4 صيغ مختلفة، قيم غلط، نصوص مكتوبة بأكتر من شكل).
- بنيت موديل Star Schema و22 Measure بـ DAX، وداشبورد من صفحتين: **المبيعات** و**خدمة العملاء**.
- المبيعات زادت **44.8%**، و3 فئات بس بتجيب **91%** من الإيراد.
- الدفع عند الاستلام عنده أعلى نسبة إلغاء: **73%** من الإلغاءات.
- التأخير يوم واحد مش بيزوّد التذاكر (حوالي 9.2 تذكرة لكل 100 أوردر عند 0 ويوم)، لكن الـ CSAT بينزل من 3.52 لـ 3.23. من يومين بتبقى **38–40 لكل 100 أوردر (4 أضعاف)**، والـ CSAT بيفضل ينزل لحد 2.42 (5 أيام).- **ملاحظة:** الربح والهامش مبالغ فيهم شوية لأن تكلفة 3 منتجات ناقصة وبتتحسب بصفر (الهامش 38.8% على الصفوف اللي فيها السعر والتكلفة معروفين، مقابل 40.33% على الداشبورد).


</div>
