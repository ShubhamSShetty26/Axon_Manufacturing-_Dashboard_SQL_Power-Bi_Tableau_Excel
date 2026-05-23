# 🏭 Manufacturing Production Analysis Dashboard

> An end-to-end manufacturing analytics dashboard analysing **10,679 work orders** across **4 departments**, **4 global buyers**, **86 machines**, and **10 operations** to uncover production efficiency, rejection trends, wastage patterns, and delivery performance — all from a single year of real factory data.

---

## 📌 Table of Contents

1. [Project Title](#1-project-title)
2. [Brief Summary](#2-brief-summary)
3. [Overview](#3-overview)
4. [Problem Statement](#4-problem-statement)
5. [Dataset](#5-dataset)
6. [Tools and Technologies](#6-tools-and-technologies)
7. [Methods](#7-methods)
8. [Key Insights](#8-key-insights)
9. [Dashboard / Output](#9-dashboard--output)
10. [How to Run This Project](#10-how-to-run-this-project)
11. [Results and Conclusion](#11-results-and-conclusion)

---

## 1. Project Title

### 🏭 Manufacturing Production Analysis — Interactive Performance Dashboard (2015)

---

## 2. Brief Summary

Built a fully interactive **Manufacturing Production Dashboard** that analyses 10,679 work orders from a garment and textile manufacturing facility — tracking production quantity, rejection rates, wastage percentages, delivery performance, and departmental efficiency across buyers, departments, machines, and operations throughout the year 2015.

---

## 3. Overview

This project takes raw manufacturing production data structured in a **Star Schema** across 9 tables and transforms it into a comprehensive, visual, and interactive dashboard. The data covers every aspect of a manufacturing operation — from buyer orders and machine costs to employee-level production records and operation-wise wastage.

```
Raw Star Schema Data  →  KPI Calculation  →  Visual Analysis  →  Interactive Dashboard
```

The dashboard answers **5 core operational questions:**

| # | Business Question |
|---|---|
| 1 | 📦 How much is being manufactured and how much is being rejected? |
| 2 | 🚚 Is the factory delivering orders on time, early, or late? |
| 3 | 🏢 Which departments have the highest rejection and wastage rates? |
| 4 | ⚙️ Which operations contribute the most to wastage? |
| 5 | 📅 How do production, rejection, and wastage trend across months? |

The final output is a single-page **Excel dashboard** with KPI cards, donut charts, waterfall charts, bar charts, and dual-axis line charts — supported by two interactive slicers for Month and Department filtering.

---

## 4. Problem Statement

A large-scale garment manufacturing company produces over **60 million units annually** for 4 global fashion brands — H&M, Nike, Uniqlo, and Zara. Despite high production volume, the management team had no unified view of operational performance. The raw data was scattered across multiple production logs with no aggregated metrics, no visual reporting, and no way to identify bottlenecks quickly.

**Specific problems identified:**

| # | Problem | Business Impact |
|---|---|---|
| 1 | **491,000 units rejected** across the year with no department-level breakdown | Increased material cost, wasted machine hours, delayed shipments |
| 2 | **Only 30.85% of orders delivered on time** — 33.21% delivered late | Client penalties, loss of repeat business, damaged brand reputation |
| 3 | **No visibility into operation-wise wastage** across 10 production operations | Could not identify which operation was causing the most loss |
| 4 | **No monthly trend analysis** for production, rejection, or wastage | Could not detect seasonal patterns or quality deterioration early |
| 5 | **No department comparison** for rejection rate or efficiency | Best and worst performing departments were unknown |
| 6 | **KPIs were not calculated** — Wastage %, Rejection Rate, Delivery % were missing | Management had no performance benchmarks |
| 7 | **Data stored in raw star schema** across 9 separate tables with no joins or reports | No single source of truth for operational review |

**Goal:** Join all 9 tables, calculate the 10 key KPIs, and build a dashboard that gives manufacturing managers a real-time, filterable view of all performance metrics.

---

## 5. Dataset

### Source Tables (Star Schema)

| Table | Type | Rows | Description |
|---|---|---|---|
| `fact_Production` | Fact Table | 10,679 | Core production records — quantities, costs, rates, delivery status |
| `dim_Buyer` | Dimension | 4 | H&M, Nike, Uniqlo, Zara — region, segment, founding year |
| `dim_Customer` | Dimension | 9,944 | Customer companies — type, city, active status |
| `dim_Employee` | Dimension | 899 | Employee name, department, level (Junior / Mid / Senior / Lead) |
| `dim_Operation` | Dimension | 10 | Operation name, standard cost per hour, automation status |
| `dim_Machine` | Dimension | 86 | Machine type, avg daily cost, linked operation, status |
| `dim_Department` | Dimension | 4 | Footwear, Knitwear, Printed Fabric, Woven Labels — floor, headcount |
| `dim_Item` | Dimension | 10,000 | Item name, category, linked department |
| `dim_Date` | Dimension | 365 | Full 2015 calendar — day, week, month, quarter, season, weekend flag |

### How the Tables Connect (Star Schema)

```
                        dim_Buyer        dim_Customer      dim_Employee
                            ↑                  ↑                ↑
                        Buyer_ID        Customer_Code     Employee_Code
                            │                  │                │
dim_Date ──── Date_FK ──► fact_Production ◄─── Machine_Code ──── dim_Machine
                            │                  │                │
                        Dept_ID          Operation_Code      Item_Code
                            ↓                  ↓                ↓
                       dim_Department    dim_Operation       dim_Item
```

### Key Dataset Statistics

| Metric | Value |
|---|---|
| 📅 Data Period | Full Year 2015 (Jan – Dec) |
| 📦 Total Work Orders | 10,679 |
| 🏭 Total Manufactured Quantity | 60.1 Million units |
| ❌ Total Rejected Quantity | 491,000 units |
| 📊 Average Rejection Rate | 0.83% |
| ⚡ Average Machine Efficiency | 100.98% |
| 🔧 Average Machine Utilization | 83.26% |
| 💰 Total Production Value | ₹1,002,895,033 (~₹1 Billion) |
| 🔁 Repeat Orders | 8,998 out of 10,679 (84.3%) |
| 🚚 On Time Delivery | 30.85% |
| 🏢 Departments | 4 (Footwear, Knitwear, Printed Fabric, Woven Labels) |
| 👥 Employees | 899 across Junior, Mid, Senior, Lead levels |
| ⚙️ Operations | 10 (Weaving, Embroidery, Cut & Fold, Packing, Printing, etc.) |
| 🤖 Automated Operations | 2 out of 10 (Ultrasonic, Laser Cutting) |
| 🔩 Active Machines | 86 (71 Textile, 13 Specialty, 2 CNC) |
| 🛍️ Buyers | 4 global brands (H&M, Nike, Uniqlo, Zara) |

### Columns in the Fact Table

| Column | Description |
|---|---|
| `Doc_Num` | Unique document/work order number |
| `Date_FK` | Date key linking to dim_Date |
| `Buyer_ID` | Buyer identifier (H&M, Nike, Uniqlo, Zara) |
| `Customer_Code` | Customer company code |
| `Employee_Code` | Employee who handled the work order |
| `Machine_Code` | Machine used |
| `Operation_Code` | Operation performed |
| `Dept_ID` | Department that processed the order |
| `Item_Code` | Product/item code |
| `Delivery_Status` | Early / On Time / Late |
| `Is_Repeat_Order` | Yes / No |
| `WO_Qty` | Work Order Quantity |
| `Press_Qty` | Pressed Quantity |
| `Processed_Qty` | Total Processed Quantity |
| `Produced_Qty` | Final Produced Quantity |
| `Rejected_Qty` | Quantity Rejected |
| `Today_Manufactured_Qty` | Units manufactured on that day |
| `Total_Qty` | Total cumulative quantity |
| `Total_Value` | Total production value (₹) |
| `Per_Day_Machine_Cost` | Machine cost per day for the order |
| `Rejection_Rate_Pct` | Rejection rate percentage |
| `Efficiency_Rate_Pct` | Production efficiency percentage |
| `Machine_Utilization_Pct` | Machine utilization percentage |
| `Cost_per_Unit` | Cost to produce one unit |

---

## 6. Tools and Technologies

| Tool | Purpose |
|---|---|
| **Microsoft Excel** | Primary tool — data modelling, KPI calculation, pivot tables, dashboard |
| **Star Schema Design** | Data architecture — 1 fact table + 8 dimension tables linked by keys |
| **Pivot Tables** | Aggregating production, rejection, wastage data for all charts |
| **Pivot Charts** | Donut, Bar, Waterfall, Line, and Dual-Axis Line charts |
| **Excel Slicers** | Interactive filters — Month Name and Department Name |
| **KPI Metrics (Custom)** | 10 calculated measures including Wastage %, Delivery %, Date Rejected Qty |
| **Conditional Formatting** | KPI card highlighting |

### KPI Metrics Calculated

| # | KPI Name | Formula / Logic |
|---|---|---|
| 1 | **Date Rejected Qty** | Rejected Qty filtered to selected date only |
| 2 | **Estimated Days** | (SO Qty / Avg Total Qty Ordered) × Avg Days to Produce |
| 3 | **Final Processed Qty** | Processed Qty where Is_Final_Process = TRUE |
| 4 | **Rejected Qty F** | FIXED by WO Number and Form Type: SUM of Rejected Qty |
| 5 | **Total Wastage %** | Rejected Qty / (Manufactured Qty − Rejected Qty) |
| 6 | **Delivery Percentage** | FIXED by Delivery Period: Count Distinct WO Numbers |
| 7 | **Total Manufactured Qty** | MTD / YTD / Date-level switchable measure |
| 8 | **Total Manufacturing Cost** | Sum of Per_Day_Machine_Cost across all orders |
| 9 | **Wastage %** | SUM(Rejected Qty) / SUM(Processed Qty) |
| 10 | **Processed Qty** | Manufactured Qty − Rejected Qty |

---

## 7. Methods

### Step 1 — Understand the Star Schema

The data was pre-structured in a Star Schema with `fact_Production` as the central fact table linked to 8 dimension tables via foreign keys. All analysis begins by joining the fact table with relevant dimensions.

```sql
-- SQL Join example
SELECT f.*, b.Buyer_Name, d.Dept_Name, o.Operation_Name,
       dt.Month_Name, dt.Quarter
FROM fact_Production f
JOIN dim_Buyer b       ON f.Buyer_ID = b.Buyer_ID
JOIN dim_Department d  ON f.Dept_ID = d.Dept_ID
JOIN dim_Operation o   ON f.Operation_Code = o.Operation_Code
JOIN dim_Date dt       ON f.Date_FK = dt.Date
```

```python
# Python (pandas) equivalent
import pandas as pd
merged = (fact
    .merge(dim_buyer, on='Buyer_ID')
    .merge(dim_department, on='Dept_ID')
    .merge(dim_operation, on='Operation_Code')
    .merge(dim_date, left_on='Date_FK', right_on='Date'))
```

---

### Step 2 — Calculate Core KPIs

All 10 KPI metrics were calculated from the fact table columns:

```
Total Manufactured Qty  =  SUM(Produced_Qty)                        →  60.1 Million
Total Work Orders       =  COUNT(Doc_Num)                            →  10,679
Date Rejected Qty       =  SUM(Rejected_Qty) filtered to date        →  491K
Total Wastage %         =  SUM(Rejected_Qty) / SUM(Processed_Qty)   →  0.82%
Delivery %              =  COUNT(On Time orders) / COUNT(All orders)  →  32.94%
```

---

### Step 3 — Buyer-wise Production Analysis

```
Produced Qty grouped by Buyer_Name (via dim_Buyer join):
  Uniqlo  →  16M  (25.88%)
  Zara    →  15M  (25.06%)
  H&M     →  15M  (24.84%)
  Nike    →  15M  (24.23%)
```

---

### Step 4 — Delivery Status Breakdown

```
Delivery_Status counts:
  Early    →  3,385  (33.85%)
  Late     →  3,321  (33.21%)
  On Time  →  3,294  (32.94%)
```

---

### Step 5 — Department Performance Analysis

Final Processed Qty and Rejected Qty aggregated by Dept_Name:

```
Department       Final Processed Qty    Rejected Qty
Footwear              15.0M                122.9K
Knitwear              15.0M                123.0K
Woven Labels          14.9M                ~126K (Highest ⚠️)
Printed Fabric        14.7M                119.4K (Lowest ✅)
```

---

### Step 6 — Operation-wise Wastage Analysis (Waterfall Chart)

Wastage % calculated per operation and displayed cumulatively:

```
Operations (low → high wastage contribution):
Cross Checking → Cut & Fold → Ultrasonic → Printing → Embroidery
→ Laser Cutting → Weaving → Packing → Outsourcing → Total (8.1)
```

---

### Step 7 — Monthly Trend Analysis

Three monthly trends tracked simultaneously:

```
Final Processed Qty by Month   →  Combo bar chart (March highest 5.4M, Feb lowest 4.6M)
Date Rejected Qty by Month     →  Trend line (March 43.8K, Feb 38.3K — improving)
Total Wastage % by Month       →  Dual axis line (range: 0.791 – 0.846)
```

---

### Step 8 — Dashboard Build

All pivot tables and charts were assembled onto a single dashboard sheet with:
- 5 KPI cards across the top
- 2 donut charts (Buyer share + Delivery Status)
- 1 waterfall chart (Wastage by Operation)
- 1 horizontal bar chart (Wastage by Department)
- 1 clustered bar + line chart (Processed Qty & Rejected Qty by Department)
- 1 combo bar + line chart (Monthly Production + Rejection trend)
- 1 dual-axis line chart (Monthly Rejection Qty + Wastage %)
- 2 slicers: Month Name + Department Name

---

## 8. Key Insights

### 📦 Overall Production Performance
- 🏭 **60 million units manufactured** across 10,679 work orders in 2015
- ❌ **491,000 units rejected** — significant material loss equivalent to ~0.82% of all production
- 💰 Total production value crossed **₹1 Billion (₹1,002,895,033)**
- 🔁 **84.3% of orders are repeat orders** — indicating strong buyer retention and trust

### 🚚 Delivery Performance
- ⚠️ Only **32.94% of orders were delivered on time** — a critical operational concern
- 📊 Delivery is almost equally split: **Early 33.85% | Late 33.21% | On Time 32.94%**
- Late deliveries risk client penalties, reduced repeat orders, and damaged brand relationships
- The near-equal 3-way split suggests production scheduling lacks predictive precision

### 🏢 Department Performance
- ✅ **Printed Fabric** — best performing department with **lowest rejection (119.4K)** and lowest wastage (0.81%)
- ⚠️ **Woven Labels** — most concerning department with **highest rejection (~126K)** and highest wastage (0.84%)
- Knitwear and Footwear both show nearly identical processed quantities (~15M) and rejection rates (~123K)
- Balanced production volumes across departments but unbalanced quality outcomes

### ⚙️ Operational Wastage
- All 10 operations contribute to wastage — small individual percentages accumulate to a significant 8.1 cumulative impact
- Operations like **Outsourcing, Packing, Weaving** are the top wastage contributors
- Only **2 out of 10 operations are automated** (Ultrasonic, Laser Cutting) — manual operations dominate and carry higher error risk
- Introducing automation in high-wastage manual operations could significantly reduce rejections

### 📅 Monthly Trends
- 📈 **March is peak production month** at **5.4M units processed**
- 📉 **February is the lowest** at **4.6M units** — possible post-holiday workforce or supply gaps
- 🔻 **Rejection quantity is decreasing** over the year — from 43.8K (March) down to 37.7K (October) and 38.3K (February) — a **positive quality improvement signal**
- 📊 Wastage % remains stable between **0.791% (lowest)** and **0.846% (highest)** — controlled but not yet at the target of below 0.75%

### 🛍️ Buyer Distribution
- Production is **almost equally distributed** across all 4 buyers — Uniqlo 25.88%, Zara 25.06%, H&M 24.84%, Nike 24.23%
- Balanced buyer portfolio means **no single client dependency risk**
- All 4 buyers are global fashion brands — maintaining quality standards is essential for contract renewal

---

## 9. Dashboard / Output

**File:** `Manufacturing_Project_Data.xlsx` + Dashboard Sheet

### Dashboard Layout

```
┌──────────────────────────────────────────────────────────────────────────────┐
│          MANUFACTURING PRODUCTION ANALYSIS — DASHBOARD                       │
├──────────────────────┬───────────────────────────────────────────────────────┤
│  🍩 Produced Qty     │  📦 60M    ⚠️ 0.82%   📋 10K   ❌ 491K   🚚 32.94%  │
│     by Buyer         │  Mfg Qty  Wastage %  Work    Rejected  Delivery %    │
│  (Donut Chart)       │                      Orders  Qty                     │
│                      ├───────────────────────────┬───────────────────────────┤
│                      │  🍩 Delivery Status        │  Month  │  Dept         │
│                      │  (Donut: Early/Late/OnTime)│  Slicer │  Slicer       │
├──────────────────────┴───────────────────────────┤         │               │
│  📊 Wastage % by Operation (Waterfall Chart)      │         │               │
├──────────────────────┬───────────────────────────┤         │               │
│  📊 Wastage % by     │  📊 Final Processed Qty   │         │               │
│     Dept (Bar)       │     & Rejected Qty by Dept│         │               │
│                      │     (Clustered Bar + Line) │         │               │
├──────────────────────┴───────────────────────────┴─────────┴───────────────┤
│  📊 Final Processed Qty & Rejected Qty by Month  │  📈 Rejected Qty &      │
│     (Combo Bar + Line Chart)                     │     Wastage % by Month  │
│                                                  │     (Dual-Axis Line)    │
└──────────────────────────────────────────────────┴─────────────────────────┘
```

### Charts in Dashboard

| # | Chart Type | Title | What It Shows |
|---|---|---|---|
| 1 | Donut Chart | Sum of Produced Qty by Buyer Name | Production share: Uniqlo 25.88%, Zara 25.06%, H&M 24.84%, Nike 24.23% |
| 2 | KPI Cards (5) | Total Mfg Qty, Wastage %, Work Orders, Rejected Qty, Delivery % | Top-level performance snapshot |
| 3 | Donut Chart | Count of Delivery Status | Early 33.85%, On Time 32.94%, Late 33.21% |
| 4 | Waterfall Chart | Total Wastage % by Operation | Cumulative wastage build-up across 10 operations reaching 8.1 |
| 5 | Horizontal Bar | Total Wastage % by Dept Name | Woven Labels (0.84%) highest, Printed Fabric (0.81%) lowest |
| 6 | Clustered Bar + Line | Final Processed Qty & Rejected Qty by Dept | Department output vs quality side by side |
| 7 | Combo Bar + Line | Final Processed Qty & Rejected Qty by Month | Monthly production volume with rejection trend overlay |
| 8 | Dual-Axis Line | Rejected Qty & Total Wastage % by Month | Tracks two quality metrics month-by-month on separate axes |

### Slicers

| Slicer | Values | Effect |
|---|---|---|
| **Month Name** | April, August, December, February, January, July, June, March, May, November, October, September | Filters all charts to selected month(s) |
| **Dept Name** | Footwear, Knitwear, Printed Fabric, Woven Labels | Filters all charts to selected department(s) |

---

## 10. How to Run This Project

### Requirements
- Microsoft Excel **2016 or later** (for waterfall chart and slicer support)
- All source files in the **same folder**

### Instructions

**Step 1 — Open the data file**
```
Open: Manufacturing_Project_Data.xlsx
You will see 10 sheets:
  ⭐ Schema Guide  →  Read this first to understand the data model
  fact_Production  →  10,679 rows — this is the main data table
  dim_Buyer, dim_Customer, dim_Employee, dim_Operation,
  dim_Machine, dim_Department, dim_Item, dim_Date
```

**Step 2 — Understand the KPI formulas**
```
Open: KPI_Metrics_list.xlsx
Review all 10 KPI measures and their formulas before building pivot tables
Key measures to understand:
  Total Wastage %   =  Rejected Qty / (Manufactured Qty - Rejected Qty)
  Wastage %         =  SUM(Rejected Qty) / SUM(Processed Qty)
  Delivery %        =  COUNT DISTINCT(WO Numbers) by Delivery Period
```

**Step 3 — Understand column names**
```
Open: COLUMN_DISCRIPTION_OF_MANUFECTURING_DATA.docx
This file lists all 65+ column names and their descriptions
Reference this when building pivot table fields
```

**Step 4 — Build Pivot Tables**
```
In fact_Production sheet:
  → Click any cell → Insert → PivotTable → New Worksheet

Build one pivot per chart:
  Pivot 1: Buyer_ID / Buyer_Name  →  Values: SUM(Produced_Qty)
  Pivot 2: Delivery_Status        →  Values: COUNT(Doc_Num)
  Pivot 3: Operation_Code/Name    →  Values: Wastage % (calculated)
  Pivot 4: Dept_ID / Dept_Name    →  Values: Wastage %, Final Processed Qty, Rejected_Qty
  Pivot 5: Month_Name (from dim_Date join)  →  Values: Processed Qty, Rejected Qty, Wastage %
```

**Step 5 — Add KPI cards**
```
Calculate these values using formulas:
  =SUM(fact_Production[Produced_Qty])           → 60M Total Manufactured Qty
  =SUM(fact_Production[Rejected_Qty])/
   SUM(fact_Production[Processed_Qty])          → 0.82% Total Wastage %
  =COUNTA(fact_Production[Doc_Num])             → 10K Total Work Orders
  =SUMIF(Date column, today, Rejected_Qty)      → 491K Date Rejected Qty
  =COUNTIF(Delivery_Status,"On Time")/
   COUNTA(Delivery_Status)                      → 32.94% Delivery %
```

**Step 6 — Create charts from pivots**
```
Pivot 1  →  Insert → Donut Chart   (Buyer production share)
Pivot 2  →  Insert → Donut Chart   (Delivery status split)
Pivot 3  →  Insert → Waterfall Chart  (Operation wastage build-up)
Pivot 4  →  Insert → Bar Chart     (Department wastage)
Pivot 4  →  Insert → Clustered Bar + Line  (Dept processed vs rejected)
Pivot 5  →  Insert → Combo Chart   (Monthly production + rejection)
Pivot 5  →  Insert → Line Chart (Dual Axis)  (Rejected Qty + Wastage %)
```

**Step 7 — Add slicers**
```
Click any pivot table
→ PivotTable Analyze → Insert Slicer
→ Select: Month_Name, Dept_Name
→ Right-click each slicer → Report Connections
→ Tick ALL pivot tables → OK
(This connects one slicer to control all charts simultaneously)
```

**Step 8 — Assemble dashboard**
```
Create a new sheet called DASHBOARD
→ Move all charts to this sheet
→ Add KPI card boxes with labels and values
→ Position slicers on the right side
→ View → uncheck Gridlines for a clean look
→ Set background colour to light blue (matching the theme)
```

---

## 11. Results and Conclusion

### Results Summary

| What Was Done | Outcome |
|---|---|
| Analysed star schema with 9 tables | Unified view of 10,679 work orders across all dimensions |
| Calculated 10 KPI metrics | Wastage %, Delivery %, Rejection Rate — all measurable benchmarks |
| Identified top/bottom departments | Printed Fabric = best, Woven Labels = most improvement needed |
| Tracked monthly trends | Rejection is improving; production peaks in March, dips in February |
| Mapped operation-wise wastage | 10 operations mapped cumulatively — Outsourcing and Packing are top contributors |
| Analysed buyer distribution | Balanced 4-way split reduces single-client revenue risk |
| Built interactive dashboard | 8 charts + 5 KPIs + 2 slicers in one filterable view |

### Conclusion

The manufacturing facility operates at a **large scale of 60 million units** with **relatively controlled wastage at 0.82%**. While this appears small, at 60 million unit scale even a 0.1% improvement in wastage translates to **60,000 additional good units** — directly reducing material cost and increasing profitability.

The most critical issue is **delivery performance** — with only 32.94% on-time delivery and 33.21% late delivery, the factory is underperforming on a metric that directly affects client contracts and penalties. Combined with the **high rejection rate in the Woven Labels department**, these two areas present the biggest opportunity for operational improvement.

Positively, **rejection quantity is trending downward** across months, **repeat orders make up 84.3%** of all work orders indicating strong buyer loyalty, and **production is balanced across all 4 major global brands** — providing revenue stability and diversification.

The dashboard gives operations managers, quality heads, and production planners a single, filterable view of all key metrics — enabling faster, data-driven decisions rather than relying on end-of-month reports.

---
## 📁 Project Files

```
Manufacturing_Project_Data.xlsx               ← Main data file — star schema with 9 tables + schema guide
KPI_Metrics_list.xlsx                         ← All 10 KPI formulas and calculation logic
COLUMN_DISCRIPTION_OF_MANUFECTURING_DATA.docx ← Column descriptions for all 65+ fields
Manufacturing_Project.png                     ← Dashboard screenshot
README.md                                     ← This file
```

---

## 📐 Data Model Reference

```
fact_Production (10,679 rows)
├── Buyer_ID          → dim_Buyer (4 rows)
├── Customer_Code     → dim_Customer (9,944 rows)
├── Employee_Code     → dim_Employee (899 rows)
├── Machine_Code      → dim_Machine (86 rows)
│                          └── Operation_Code → dim_Operation (10 rows)
├── Operation_Code    → dim_Operation (10 rows)
├── Dept_ID           → dim_Department (4 rows)
├── Item_Code         → dim_Item (10,000 rows)
│                          └── Department_Name → dim_Department
└── Date_FK           → dim_Date (365 rows)
```

---

> 📌 **Data Source:** Manufacturing Production Records — Garment & Textile Industry
> 🛠️ **Primary Tool:** Microsoft Excel
> 📅 **Analysis Period:** Full Year 2015 (January – December)
> 🏭 **Industry:** Garment / Textile Manufacturing
> 📁 **Project Type:** End-to-End Operational Analytics Dashboard
