# PlantPulse | Industrial Energy & OEE Analytics

An Electrical Engineering portfolio case study using **Excel, SQLite and Power BI** to evaluate energy consumption, manufacturing productivity and equipment reliability across four simulated workstations.

**Simulated operating period:** 1–15 January 2026 (not the project creation date).

[View four-page Power BI screenshot report (PDF)](01_Dashboard/PlantPulse_Dashboard.pdf) · [Engineering calculations](02_Excel/PlantPulse_Analysis.xlsx) · [SQL queries](03_SQL/PlantPulse_Queries.sql) · Power BI report (add your locally saved `PlantPulse.pbix`)

![Executive overview — actual Power BI Desktop screenshot](01_Dashboard/01_Executive_Overview.png)

[Electrical Energy Audit](01_Dashboard/02_Electrical_Energy_Audit.png) · [Production and Quality](01_Dashboard/03_Production_and_Quality.png) · [Maintenance and Reliability](01_Dashboard/04_Maintenance_and_Reliability.png)

## Key findings

| Metric | Simulated result |
|---|---:|
| Hourly records | 1,440 |
| Energy consumption | 182,414.71 kWh |
| Weighted OEE (eligible equipment) | 82.72% |
| Aggregate power factor | 0.848 |
| Breakdown events | 246 |
| Overheating and bearing wear share of unplanned downtime | 83.39% |
| Required APFC compensation (200 kW, PF 0.82 to 0.98) | 98.99 kVAR |
| Ideal fan power at 85% speed (110 kW baseline) | 67.55 kW |

## Explore the project

| Folder | Contents |
|---|---|
| [01_Dashboard](01_Dashboard/) | Four actual Power BI Desktop screenshots and combined screenshot PDF |
| [02_Excel](02_Excel/) | Source data, APFC and VFD calculations, payback, OEE, QC and reliability |
| [03_SQL](03_SQL/) | SQLite database and 12 analytical queries |
| `04_PowerBI/` | Place the locally saved `PlantPulse.pbix` here before publishing |

## Run the project

1. Download or clone and extract the entire repository.
2. Open `04_PowerBI/PlantPulse.pbix` in Windows Power BI Desktop after adding the locally saved file. The source project has rendered all four report pages in Power BI Desktop, and the visible headline KPIs match the expected results. Full refresh, interactive filter checks and standalone PBIX verification are not yet confirmed. Keep the original PBIP source privately as a backup.
3. Open the Excel workbooks in `02_Excel/` for source data and editable engineering models.
4. Open `03_SQL/PlantPulse.db` in a SQLite client with math functions and run `PlantPulse_Queries.sql`.

## Assumptions and limitations

All plant data are simulated. Energy savings are projected, not measured. OEE excludes the ID fan and is weighted by ideal production time. SEC is machine-specific. Hourly peak kVA is a demand proxy, not billed maximum demand. Simulated failure associations do not establish real-world causation. APFC and VFD savings are standalone scenarios and should not be added without a coincident-load study. The PNG images are cropped actual Power BI Desktop screenshots. The PDF combines those screenshots; it is not a native Power BI PDF export. Screenshot review confirms rendering and visible KPIs, not complete interactive or refresh verification. Excel calculations were independently tested but not executed in Microsoft Excel during development.

## Attribution

Design inspiration: the supplied *Manufacturing OEE & Analytics Dashboard* (Cable & Conductor Plant — Executive Power BI Suite, archive commit `91564333ebec4921cdbb2aff6f61e95309710f16`). PlantPulse uses original simulated data, calculations and report definitions; no reference PBIX, raw data, screenshots or DAX are included. Developed with AI assistance; verify and understand the implementation before presenting it.

Power BI source-format references: [Microsoft Power BI projects](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-overview), [report folder](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-report), [semantic model folder](https://learn.microsoft.com/en-us/power-bi/developer/projects/projects-dataset) and [PBIR examples](https://github.com/data-goblin/power-bi-agentic-development/tree/main/plugins/pbip/skills/pbir-format).
