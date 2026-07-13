# Week 3 Data Model Documentation

| Document control | Details |
|---|---|
| **Company** | InGen Dynamics |
| **Prepared by** | Olivia Kao, Business Analyst Intern |
| **Review period** | Weeks 1–3 |
| **Deliverable** | SQL-backed data model for the Week 3 executive BI dashboard |
| **Database** | SQLite (`W3_dashboard.db`) |
| **Dashboard workbook** | `W3_dashboard.twbx` |
| **Dashboard platform** | Tableau Public |
| **Tableau Public view** | `https://public.tableau.com/views/W3_dashboard/PortfolioOverview` |
| **Products in scope** | Sentinel Prime AI and Aido Rover |
| **Last validated** | 29 June 2026 |

---

## 1. Purpose and design principles

The Week 3 data model converts the Week 2 market-sizing and competitor-analysis workbooks into a normalized, queryable structure that can support an executive dashboard without mixing incompatible measures. The model is designed around four principles:

1. **Traceability:** every externally sourced market estimate can be linked to a source record, URL, access date, reliability assessment, and limitation.
2. **Comparable grains:** product, scenario, assumption, competitor, and competitor-score records are stored at explicit and non-overlapping grains.
3. **Revenue-basis transparency:** recurring ARR, hardware revenue, and first-year revenue are stored in separate fields so Sentinel Prime AI and Aido Rover are not compared on inconsistent bases.
4. **Dashboard reuse:** reusable SQL views and ten dashboard queries produce compact CSV extracts for Tableau Public while preserving the SQLite database as the system of record.

### Model scope

The model includes two product anchors:

- **Sentinel Prime AI:** AI-enabled physical security and video analytics platform.
- **Aido Rover:** mobile service, patrol, inspection, and facility-support robot.

The model does not attempt to represent the complete InGen portfolio, production customer data, confidential pricing, or product telemetry.

### End-to-end architecture

```text
Week 2 market sizing workbook + competitor matrix + market briefs
                            ↓
          W3_dashboard_source.xlsx (7 normalized sheets)
                            ↓
       SQLite system of record: W3_dashboard.db
         7 tables + 6 reusable analytical views
                            ↓
     10 versioned SQL outputs / UTF-8 Tableau extracts
                            ↓
              Tableau Public workbook (.twbx)
                            ↓
 Portfolio Overview | Market Sizing | Competitor Landscape
```

This architecture separates source preparation, relational storage, analytical transformation, and presentation. Tableau does not contain the primary business logic for market sizing or competitor ranking; those transformations are implemented in SQL and delivered as reproducible extracts. Tableau is used for visualization, cross-source parameters, navigation, tooltips, and dashboard actions.

---

## 2. Entity-relationship diagram

![Week 3 ER diagram](W3_ER_diagram.png)

### Relationship summary

| Parent table | Child table | Relationship | Join key |
|---|---|---|---|
| `dim_product` | `dim_source` | One product to many source records | `product_id` |
| `dim_product` | `fact_market_topdown` | One product to many market-source estimates | `product_id` |
| `dim_source` | `fact_market_topdown` | One source to many market estimate records | `source_id` |
| `dim_product` | `fact_market_scenario` | One product to three or more bottom-up scenarios | `product_id` |
| `dim_product` | `fact_assumption` | One product to many assumptions | `product_id` |
| `dim_product` | `dim_competitor` | One product benchmark set to many competitors | `product_id` |
| `dim_product` | `fact_competitor_score` | One product benchmark set to many score records | `product_id` |
| `dim_competitor` | `fact_competitor_score` | One competitor to multiple capability scores | `competitor_id` |

---

## 3. Table inventory and grain

| Table | Type | Grain | Rows | Primary analytical use |
|---|---|---|---:|---|
| `dim_product` | Dimension | One row per product anchor | 2 | Product labels, buyer logic, confidence, validation priority |
| `dim_source` | Dimension | One row per cited public or internal source | 31 | Source register and tooltip citations |
| `fact_market_topdown` | Fact | One product-market-source estimate | 7 | Source-level TAM/SAM/SOM proxy analysis |
| `fact_market_scenario` | Fact | One product-scenario combination | 6 | Conservative, base, and upside bottom-up scenarios |
| `fact_assumption` | Fact/register | One explicit model assumption | 11 | Assumption transparency and validation queue |
| `dim_competitor` | Dimension | One competitor within one product benchmark set | 19 | Competitor profile, role, target verticals, pricing signals |
| `fact_competitor_score` | Fact | One competitor-capability-dimension score | 152 | Ranking and heatmap visuals |

---

## 4. Data dictionary

### 4.1 `dim_product`

**Grain:** one row per product anchor.  
**Primary key:** `product_id`.

| Field | Type | Key | Unit / format | Definition |
|---|---|---|---|---|
| `product_id` | TEXT | PK | Code | Stable product identifier (`SENT`, `AIDO`). |
| `product_name` | TEXT |  | Text | Executive-facing product name. |
| `product_anchor` | TEXT |  | Text | Product category used to define the market boundary. |
| `core_use_case` | TEXT |  | Text | Primary problem and workflow the product is intended to address. |
| `primary_users` | TEXT |  | Text | Operational users of the product. |
| `economic_buyers` | TEXT |  | Text | Functions or organizations expected to authorize purchase. |
| `addressable_unit` | TEXT |  | Text | Unit used to construct the bottom-up market model, such as site, camera network, robot, or facility deployment. |
| `revenue_model` | TEXT |  | Text | Expected commercial model, such as SaaS/license, hardware plus support, RaaS, or hybrid. |
| `excluded_market` | TEXT |  | Text | Categories intentionally excluded to prevent over-broad sizing. |
| `model_confidence` | TEXT |  | Ordered label | Overall confidence in the product-level market model. |
| `primary_validation_need` | TEXT |  | Text | Highest-priority internal question required to improve the model. |

### 4.2 `dim_source`

**Grain:** one row per cited source.  
**Primary key:** `source_id`.  
**Foreign key:** optional `product_id` to `dim_product`.

| Field | Type | Key | Unit / format | Definition |
|---|---|---|---|---|
| `source_id` | TEXT | PK | Code | Stable identifier for the source register. |
| `source_name` | TEXT |  | Text | Publication, company, agency, or internal deliverable name. |
| `product_id` | TEXT | FK | Product code | Product primarily supported by the source; may be null for shared sources. |
| `source_type` | TEXT |  | Category | Market report, public data portal, company website, regulatory framework, or internal analysis. |
| `used_for` | TEXT |  | Text | Dashboard measure, assumption, competitor field, or governance point supported by the source. |
| `reliability` | TEXT |  | Ordered label | Working assessment of source reliability for the stated use. |
| `limitation` | TEXT |  | Text | Known scope, methodology, recency, or validation limitation. |
| `url` | TEXT |  | URL | Public source link. |
| `access_date` | TEXT |  | `YYYY-MM-DD` | Date the source was accessed or recorded. |

### 4.3 `fact_market_topdown`

**Grain:** one product-market-source estimate.  
**Primary key:** `market_record_id`.  
**Foreign keys:** `product_id`, `source_id`.

| Field | Type | Key | Unit / format | Definition |
|---|---|---|---|---|
| `market_record_id` | TEXT | PK | Code | Unique market estimate record. |
| `product_id` | TEXT | FK | Product code | Product to which the estimate is applied. |
| `source_id` | TEXT | FK | Source code | Source-register record supporting the estimate. |
| `source_name` | TEXT |  | Text | Denormalized source label retained for extract readability. |
| `market_category` | TEXT |  | Text | External market category used as the top-down reference. |
| `base_year` | INTEGER |  | Year | Base year of the reported market size. |
| `reported_market_size_usd_bn` | REAL |  | USD billions | Market size reported by the external source before adjustments. |
| `forecast_year` | INTEGER |  | Year | Forecast horizon stated by the source. |
| `forecast_size_usd_bn` | REAL |  | USD billions | Forecast market size stated by the source. |
| `cagr` | REAL |  | Decimal rate | Compound annual growth rate stored as a decimal. |
| `product_fit_adjustment` | REAL |  | Decimal share | Analyst adjustment for the share of the broad market relevant to the product scope. |
| `geo_vertical_adjustment` | REAL |  | Decimal share | Analyst adjustment for addressable geography and vertical focus. |
| `tam_proxy_usd_bn` | REAL |  | USD billions | Adjusted top-down total addressable market proxy. |
| `sam_proxy_usd_bn` | REAL |  | USD billions | Adjusted serviceable available market proxy. |
| `som_share` | REAL |  | Decimal share | Working obtainable-market share applied to the SAM proxy. |
| `som_proxy_usd_mn` | REAL |  | USD millions | Directional serviceable obtainable market proxy. |
| `inclusion_note` | TEXT |  | Text | Reason the source is included and how it should be interpreted. |
| `source_url` | TEXT |  | URL | Direct source link retained as a fallback when no `dim_source` match exists. |

### 4.4 `fact_market_scenario`

**Grain:** one product-scenario combination.  
**Primary key:** `scenario_id`.  
**Foreign key:** `product_id`.

| Field | Type | Key | Unit / format | Definition |
|---|---|---|---|---|
| `scenario_id` | TEXT | PK | Code | Unique product-scenario record. |
| `product_id` | TEXT | FK | Product code | Product being modeled. |
| `scenario` | TEXT |  | Category | Conservative, Base, or Upside. |
| `target_units` | INTEGER |  | Sites / facilities | Number of addressable buyer units in the scenario. |
| `units_per_target` | REAL |  | Cameras or robots | Average deployment units per site or facility. |
| `price_primary_usd` | REAL |  | USD per unit/year | Primary price input: annual per-camera price for Sentinel or hardware ASP for Aido. |
| `price_recurring_usd` | REAL |  | USD per unit/year | Annual recurring software or support price; zero where included in the primary Sentinel price. |
| `adoption_rate` | REAL |  | Decimal rate | Share of the target market assumed to adopt in the modeled period. |
| `hardware_revenue_usd_mn` | REAL |  | USD millions | One-time hardware revenue component. |
| `recurring_arr_usd_mn` | REAL |  | USD millions | Annual recurring revenue component. |
| `first_year_revenue_usd_mn` | REAL |  | USD millions | Hardware plus recurring revenue in the first modeled year. |
| `revenue_basis` | TEXT |  | Text | Label identifying whether the headline output is ARR or first-year revenue. |
| `confidence` | TEXT |  | Ordered label | Confidence in the scenario assumptions. |
| `validation_needed` | TEXT |  | Text | Specific internal input required to replace or validate assumptions. |

### 4.5 `fact_assumption`

**Grain:** one explicit market-model assumption.  
**Primary key:** `assumption_id`.  
**Foreign key:** `product_id`.

| Field | Type | Key | Unit / format | Definition |
|---|---|---|---|---|
| `assumption_id` | TEXT | PK | Code | Unique assumption record. |
| `product_id` | TEXT | FK | Product code | Product affected by the assumption. |
| `assumption_area` | TEXT |  | Category | Pricing, target-unit count, adoption, deployment density, geography, or related area. |
| `assumption_description` | TEXT |  | Text | Plain-language definition of the assumption. |
| `assumption_value` | TEXT |  | Display text | Human-readable value used in documentation and Tableau. |
| `assumption_value_numeric` | REAL |  | Numeric | Numeric form used where calculations or sorting are required. |
| `unit` | TEXT |  | Text | Unit attached to the assumption value. |
| `confidence` | TEXT |  | Ordered label | Confidence in the assumption. |
| `source_proxy` | TEXT |  | Text | Public benchmark or reasoning used when internal data were unavailable. |
| `validation_needed` | TEXT |  | Text | Internal evidence needed to replace the assumption. |
| `source_url` | TEXT |  | URL | Supporting public source. |

### 4.6 `dim_competitor`

**Grain:** one competitor within one product benchmark set.  
**Primary key:** `competitor_id`.  
**Foreign key:** `product_id`.

| Field | Type | Key | Unit / format | Definition |
|---|---|---|---|---|
| `competitor_id` | TEXT | PK | Code | Stable competitor identifier. |
| `product_id` | TEXT | FK | Product code | InGen product against which the competitor is benchmarked. |
| `competitor_name` | TEXT |  | Text | Company or product-platform name. |
| `competitor_category` | TEXT |  | Category | Direct, adjacent, ecosystem, or substitute role with descriptive subtype. |
| `headquarters` | TEXT |  | Text | Publicly reported headquarters. |
| `ownership_funding` | TEXT |  | Text | Public-company, private-company, parent-company, or funding signal. |
| `headcount_band` | TEXT |  | Range | Approximate public employee-size band where available. |
| `target_verticals` | TEXT |  | Text | Industries and buyer environments served. |
| `pricing_signal` | TEXT |  | Text | Public price, quote-based model, hardware ASP, RaaS, or other commercial signal. |
| `recent_traction` | TEXT |  | Text | Publicly observable funding, customer, product, or commercial-development signal. |
| `competitive_role` | TEXT |  | Text | Strategic reason the competitor is included. |
| `validation_caveat` | TEXT |  | Text | Limitation preventing the public signal from being treated as proven adoption or performance. |
| `source_urls` | TEXT |  | URL list | Public links supporting the profile. |

### 4.7 `fact_competitor_score`

**Grain:** one competitor-capability-dimension score.  
**Primary key:** `score_id`.  
**Foreign keys:** `competitor_id`, `product_id`.

| Field | Type | Key | Unit / format | Definition |
|---|---|---|---|---|
| `score_id` | TEXT | PK | Code | Unique score record. |
| `competitor_id` | TEXT | FK | Competitor code | Competitor being scored. |
| `product_id` | TEXT | FK | Product code | Product-specific benchmark set. |
| `dimension_name` | TEXT |  | Text | Detailed capability dimension. |
| `dimension_group` | TEXT |  | Category | Standardized group used to align product-specific dimensions in the heatmap. |
| `score` | INTEGER |  | 1-5 | Directional capability score; constrained to integers from 1 to 5. |
| `evidence` | TEXT |  | Text | Public evidence or analytical rationale supporting the score. |

---

## 5. Analytical views

| View | Purpose | Key transformation |
|---|---|---|
| `vw_portfolio_summary` | Creates one product-level summary row for landing-page KPIs and comparisons | Averages top-down proxies, selects the base scenario, counts competitors, and averages score records |
| `vw_market_scenario_detail` | Supports scenario charts and revenue-mix calculations | Adds recurring share and a stable Conservative-Base-Upside sort field |
| `vw_topdown_source_detail` | Supports source-level market-sizing analysis | Joins source reliability, limitations, URLs, and access dates to each top-down record |
| `vw_competitor_rank` | Supports competitor rankings | Averages capability scores and calculates within-product dense rank |
| `vw_competitor_heatmap` | Supports long-format capability heatmap | Joins product and competitor labels to score records |
| `vw_assumption_register` | Supports the assumptions and validation table | Adds product names to assumption records |

---

## 6. SQL query and dashboard mapping

Seven SQL outputs directly feed the final published Tableau dashboards. Three additional outputs are retained as supporting analytical assets for source review, assumption validation, and future dashboard expansion.

| SQL file | Output extract | Final workbook use | Status |
|---|---|---|---|
| `sql/01_portfolio_kpis.sql` | `01_portfolio_kpis.csv` | Portfolio Overview KPI cards | **Used in final dashboard** |
| `sql/02_portfolio_product_comparison.sql` | `02_portfolio_product_comparison.csv` | Portfolio TAM and recurring-revenue comparisons; Market Sizing top-down SOM vs. bottom-up base comparison | **Used in final dashboard** |
| `sql/03_market_sizing_source_comparison.sql` | `03_market_sizing_source_comparison.csv` | Source-level TAM/SAM/SOM audit and source validation | Supporting query; loaded in workbook but not shown on the final dashboard |
| `sql/04_market_scenario_comparison.sql` | `04_market_scenario_comparison.csv` | Conservative, Base, and Upside scenario chart | **Used in final dashboard** |
| `sql/05_revenue_mix_base_case.sql` | `05_revenue_mix_base_case.csv` | Base-case hardware vs. recurring revenue mix | **Used in final dashboard** |
| `sql/06_market_assumption_register.sql` | `06_market_assumption_register.csv` | Assumption register and internal validation queue | Supporting query for documentation / future detail view |
| `sql/07_competitor_rankings.sql` | `07_competitor_rankings.csv` | Competitor capability ranking | **Used in final dashboard** |
| `sql/08_competitor_heatmap.sql` | `08_competitor_heatmap.csv` | Competitor capability heatmap | **Used in final dashboard** |
| `sql/09_competitor_detail.sql` | `09_competitor_detail.csv` | Selected competitor detail panel | **Used in final dashboard** |
| `sql/10_visual_source_register.sql` | `10_visual_source_register.csv` | Central source, reliability, limitation, and URL register | Supporting query for citations and audit trail |

### Query conventions

- Monetary fields retain the unit in the column name (`_usd_bn`, `_usd_mn`, `_usd`).
- Percentages are stored as decimals in the database and converted to percentage-point values in dashboard extracts where appropriate.
- Product-level score rankings are partitioned by `product_id`; scores should not be interpreted as an absolute cross-product league table because the underlying detailed dimensions differ.
- `revenue_basis` must remain visible in any visual or tooltip that places ARR and first-year revenue in the same analytical context.
- Query output columns are presentation-ready but remain traceable to normalized tables and reusable SQL views.

---

## 7. Tableau semantic layer and interaction design

The published workbook uses separate CSV extracts because Tableau Public does not connect directly to the packaged SQLite database in this workflow. Cross-source interactivity is implemented through a workbook-level parameter and Boolean calculated fields.

### 7.1 Workbook parameter

**Parameter:** `Select Product`  
**Data type:** String  
**Allowed values:** `All Products`, `Aido Rover`, `Sentinel Prime AI`

### 7.2 Cross-source product filter

A calculated field named `Product Parameter Filter` is created in each dashboard-facing data source:

```tableau
[Select Product] = "All Products"
OR [Product Name] = [Select Product]
```

The field is placed on Filters with the value `True`. This enables a single product selector to control scenario, revenue-mix, method-comparison, competitor-ranking, heatmap, and detail views even though they originate from separate SQL extracts.

### 7.3 Competitor classification

The ranking view simplifies detailed categories into an executive-facing type:

```tableau
IF STARTSWITH([Competitor Category], "Direct") THEN "Direct"
ELSEIF STARTSWITH([Competitor Category], "Adjacent") THEN "Adjacent"
ELSE "Other"
END
```

### 7.4 Competitor detail text

The detail panel concatenates the most decision-relevant fields into a readable narrative block:

```tableau
"Role: " + IFNULL([Competitive Role], "Not available")
+ CHAR(10) + CHAR(10)
+ "Target verticals: " + IFNULL([Target Verticals], "Not available")
+ CHAR(10) + CHAR(10)
+ "Pricing signal: " + IFNULL([Pricing Signal], "Not available")
+ CHAR(10) + CHAR(10)
+ "Recent traction: " + IFNULL([Recent Traction], "Not available")
+ CHAR(10) + CHAR(10)
+ "Validation caveat: " + IFNULL([Validation Caveat], "Not available")
```

### 7.5 Dashboard actions

| Source | Target | Trigger | Field matching | Clear-selection behavior | Purpose |
|---|---|---|---|---|---|
| `Competitor - Rankings` | `Competitor - Detail` | Select | All common fields across extracts | Exclude all values | Show only the selected competitor's narrative detail |
| `Competitor - Rankings` | `Competitor - Heatmap` | Select | All common fields across extracts | Show all values | Isolate the selected competitor's capability profile, then restore the full heatmap when cleared |

### 7.6 Navigation and interpretation controls

- Navigation buttons connect the three dashboards: Portfolio Overview, Market Sizing Drill-down, and Competitor Landscape.
- Product colors remain consistent on product-comparison charts. Metric colors are used instead where color represents revenue component or sizing method.
- Page-level notes distinguish directional scenarios from forecasts and ARR from first-year revenue.
- Competitor-page notes state that scores are comparable only within each product benchmark set and do not represent market share.

---

## 8. Refresh logic

### Source-to-dashboard refresh sequence

1. Update the seven normalized sheets in `W3_dashboard_source.xlsx`; preserve IDs, headers, units, and table grain.
2. Run `sql/00_schema.sql` to recreate the empty SQLite schema.
3. Load the seven normalized source tables into SQLite. The Week 3 submission used a prepared build process; a production refresh should formalize this step in a repeatable loader script.
4. Run `sql/00_views.sql` to recreate the six analytical views.
5. Execute `sql/01_...sql` through `sql/10_...sql` and export each result as a UTF-8 CSV.
6. Replace the corresponding Tableau text-file sources, open `W3_dashboard.twbx`, and refresh the extracts.
7. Re-test the `Select Product` parameter, both competitor filter actions, navigation buttons, labels, tooltips, and page-level notes.
8. Run the database integrity, foreign-key, row-count, and query-output checks before publishing a new Tableau Public revision.

### Recommended ownership and cadence

| Data area | Refresh trigger | Suggested owner |
|---|---|---|
| Product scope and revenue logic | Product positioning or GTM decision changes | Product / strategy lead |
| Market reports and public statistics | New source release or quarterly review | Business analyst |
| Bottom-up assumptions | Internal pricing, pilot, deployment, or sales evidence becomes available | Business analyst with product/GTM review |
| Competitor profiles | Material product, pricing, funding, customer, or positioning change | Business analyst |
| Tableau extracts | Any source-table or SQL logic change | Dashboard owner |

---

## 9. Validation and quality controls

The generated database package passed the following checks:

| Check | Result |
|---|---|
| SQLite integrity check | `ok` |
| Foreign-key issues | `0` |
| Normalized tables | `7` |
| Reusable analytical views | `6` |
| Dashboard SQL queries executed successfully | `10 of 10` |
| Products | `2` |
| Market-source records | `7` |
| Scenario records | `6` |
| Assumption records | `11` |
| Competitors | `19` |
| Competitor score records | `152` |
| Source-register records | `31` |

### Manual dashboard QA

- Confirm product parameter filters all three Market Sizing visuals and all Competitor Landscape visuals.
- Confirm ranking selection filters the heatmap and updates the competitor detail panel.
- Confirm clearing a ranking selection restores all heatmap rows and clears the detail panel.
- Confirm Sentinel base output is labeled as ARR and Aido base output is labeled as first-year revenue.
- Confirm each page includes a source or methodology note and no headline KPI requires scrolling.

---

## 10. Known limitations and interpretation rules

1. **Public-source model:** pricing, deployment size, adoption, product maturity, and customer traction are not validated against confidential internal data.
2. **Directional top-down proxies:** broad market reports contain use cases outside the product scope; product-fit and geography/vertical adjustments are analytical assumptions.
3. **Different revenue bases:** Sentinel Prime AI is modeled primarily as ARR, while Aido Rover includes hardware revenue plus recurring support. First-year revenue and ARR must not be compared without an explicit basis label.
4. **Scenario outputs are not forecasts:** Conservative, Base, and Upside values illustrate sensitivity to target units, deployment density, pricing, and adoption.
5. **Competitor scores are directional:** scores summarize public evidence and are intended for comparison within each product benchmark set. They do not represent market share, financial strength, or independently verified product performance.
6. **Text-file Tableau workflow:** Tableau Public consumes query extracts rather than connecting directly to SQLite; the database and SQL package preserve reproducibility and auditability.

---

## 11. Deliverable file inventory

```text
W3_data_model.md
W3_ER_diagram.png
W3_dashboard.db
query_to_dashboard_map.csv
validation_report.json
README.md
sql/
  README.md
  00_schema.sql
  00_views.sql
  01_portfolio_kpis.sql
  02_portfolio_product_comparison.sql
  03_market_sizing_source_comparison.sql
  04_market_scenario_comparison.sql
  05_revenue_mix_base_case.sql
  06_market_assumption_register.sql
  07_competitor_rankings.sql
  08_competitor_heatmap.sql
  09_competitor_detail.sql
  10_visual_source_register.sql
```
