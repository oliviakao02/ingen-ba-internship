# InGen Dynamics Business Analyst Internship Portfolio

**Prepared by:** Tzu-Han Kao  
**Role:** Business Analyst Intern  
**Scope:** Public-data analysis only  
**Period covered:** Weeks 1-5, July 2026

## Project overview

This repository contains a five-week Business Analyst internship portfolio for InGen Dynamics. The work converts publicly available product and market information into a structured decision-support package: stakeholder and requirements foundation, market sizing, competitor benchmarking, SQL-backed Tableau dashboard, Sentinel Prime AI onboarding process maps, prioritized recommendations, and a final capstone deck.

The project is designed as a public portfolio artifact. It does **not** contain InGen confidential information, internal CRM data, customer data, verified pricing, proprietary product architecture, or confirmed internal operating procedures.

## Repository structure

```text
ingen-ba-internship/
  00_project_brief/
    Tzu-Han_Kao_BusinessAnalyst_InternshipWorkPlan.pdf

  W1_Foundations & Stakeholder Map/
    W1_stakeholder_map.pdf
    W1_requirements_register.xlsx
    W1_glossary.md
    W1_status.md

  W2_Market & Competitor Analysis/
    W2_market_sizing.xlsx
    W2_competitor_matrix.xlsx
    W2_brief_Sentinel_Prime_AI.pdf
    W2_brief_Aido_Rover.pdf
    W2_status.md

  W3_BI Dashboard Build/
    W3_dashboard.twbx
    W3_dashboard_source.xlsx
    W3_data_model.md
    W3_tableau_url.md
    W3_usability_test.md
    W3_midpoint_review.pdf
  
    W3_SQL_Model/
      README.md
      W3_dashboard.db
      query_to_dashboard_map.csv
      validation_report.json
  
      sql/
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
  
      tableau_extracts/
        01_portfolio_kpis.csv
        02_portfolio_product_comparison.csv
        03_market_sizing_source_comparison.csv
        04_market_scenario_comparison.csv
        05_revenue_mix_base_case.csv
        06_market_assumption_register.csv
        07_competitor_rankings.csv
        08_competitor_heatmap.csv
        09_competitor_detail.csv
        10_visual_source_register.csv

  W4_Process Mapping & Recommendations/
    W4_process_maps.pdf
    W4_recommendations.pdf
    W4_assumptions.md
    W4_status.md

  W5_Capstone & Handover/
    W5_capstone_deck.pptx
    W5_handover.pdf
    W5_self_eval.pdf

  LICENSE.md
  README.md
  SUBMISSION_CHECKLIST.md
```

## Week-by-week deliverables

| Week | Focus | Main output | Management use |
|---|---|---|---|
| Week 1 | Stakeholder and requirements foundation | Stakeholder map, requirements register, glossary | Clarifies users, buyers, technical influencers, regulators, and maturity gaps |
| Week 2 | Market and competitor analysis | Market sizing workbook, competitor matrix, market briefs | Defines market boundaries, assumptions, competitor categories, and validation questions |
| Week 3 | BI dashboard | SQL-backed Tableau dashboard and data model documentation | Makes portfolio, market, competitor, and assumption logic navigable |
| Week 4 | Process redesign | Sentinel onboarding process maps and recommendations | Converts market focus into a testable operating improvement case |
| Week 5 | Capstone and handover | Final deck, handover, self-evaluation | Synthesizes the internship into an executive validation agenda |

## Dashboard link

Tableau Public dashboard: `https://public.tableau.com/views/W3_dashboard/PortfolioOverview`

The dashboard contains three pages:

1. **Portfolio Overview** - product comparison, top-down TAM proxy, and recurring revenue view.
2. **Market Sizing and Assumption Drill-down** - scenario comparison, revenue mix, and top-down versus bottom-up method comparison.
3. **Competitor Landscape** - competitor ranking, capability heatmap, and selected competitor detail.

## Dashboard refresh summary

The Week 3 dashboard uses this workflow:

```text
W2 market sizing workbook + competitor matrix
        -> W3_dashboard_source.xlsx
        -> SQLite data model
        -> SQL output extracts
        -> Tableau Public workbook
```

Before republishing the dashboard, verify that:

- product IDs, source IDs, competitor IDs, and scenario IDs are preserved;
- revenue basis remains visible when comparing Sentinel Prime AI and Aido Rover;
- Sentinel values modeled as ARR are not silently compared with Aido Rover first-year revenue;
- competitor scores are described as directional and comparable only within each product benchmark set;
- each dashboard page includes source or methodology notes.

## Interpretation rules

1. Public-data estimates are working estimates, not management forecasts.
2. Top-down market reports are directional ceilings; bottom-up models are more useful for management validation.
3. Sentinel Prime AI has a cleaner near-term validation logic because its addressable unit and software-like revenue basis are clearer.
4. Aido Rover may have attractive market context, but its estimate depends more heavily on product maturity, deployment model, ASP, and support burden.
5. Week 4 onboarding maps are structured hypotheses, not confirmed InGen operating procedures.
6. Internal validation should be completed before using any recommendation for implementation.

## Recommended next validation sprint

1. Confirm Sentinel Prime AI priority vertical, ICP, buyer, and deployment maturity.
2. Replace public pricing and adoption proxies with internal ranges and pipeline reality.
3. Conduct a cross-functional onboarding walkthrough across Sales, Solutions / Deployment, Product, Security, and Support.
4. Pilot the stage-gated onboarding kit on the next 5-10 qualified Sentinel opportunities, or all available opportunities if volume is lower.
5. Refresh the Tableau dashboard after internal validation.

## License

Use an MIT or CC-BY license only if the repository remains a public-data portfolio version and does not include confidential internal information.
