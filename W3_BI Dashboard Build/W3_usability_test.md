# Week 3 Usability Test Note

**Company:** InGen Dynamics  
**Prepared by:** Olivia Kao  
**Role:** Business Analyst Intern  
**Dashboard:** InGen Dynamics — Week 3 BI Dashboard  
**Platform:** Tableau Public  
**Test date:** 29 June 2026  
**Test duration:** Approximately 6 minutes  

## Tester Profile

The tester was a university peer with no prior knowledge of the InGen Dynamics product portfolio and limited experience using business intelligence dashboards. The tester was familiar with basic charts but had not previously used Tableau parameters, dashboard actions, or multi-page executive dashboards.

## Test Objective

The test assessed whether a non-analyst could understand the dashboard’s main conclusions, navigate between pages, use the product selector, and complete the competitor drill-down without verbal guidance.

## Test Tasks and Findings

| Task | Result | Where the tester got stuck |
|---|---|---|
| Identify which product has the highest recurring revenue base and which requires the most validation | Completed in approximately 20 seconds | The tester briefly compared TAM with recurring revenue and needed the chart titles and units to distinguish the two metrics |
| Select Aido Rover and identify the base and upside scenarios | Completed with minor hesitation | The tester took about 10–15 seconds to locate the product selector and initially interpreted the upside scenario as a forecast |
| Explain the difference between the Top-down SOM Proxy and Bottom-up Base Case | Completed after reviewing the chart labels and notes | The tester initially assumed both bottom-up values used the same revenue basis |
| Select a competitor and review its ranking, heatmap, and detail panel | Completed after one interaction attempt | The tester first clicked the competitor name rather than the bar and did not initially expect the heatmap and detail panel to update together |

## Main Usability Issues

1. The distinction between TAM, recurring revenue, and first-year revenue was not immediately obvious.
2. The upside scenarios could be interpreted as forecasts without an explicit note.
3. The tester did not initially expect one product selector to control visuals connected to separate data sources.
4. The competitor drill-down was easier to discover by clicking the bar than the text label.
5. Capability scores could be misinterpreted as directly comparable across the two product benchmark sets.

## Changes Implemented

Based on the test, the following changes were made to the Tableau dashboard:

1. Added consistent navigation buttons across Portfolio Overview, Market Sizing, and Competitor Landscape.
2. Added a workbook-level **Select Product** parameter so that visuals using separate CSV extracts update together.
3. Added clearer legends for product colors, revenue components, sizing methods, and competitor types.
4. Added a note stating that upside scenarios are assumption-driven and should not be interpreted as forecasts.
5. Added a note clarifying that Aido Rover bottom-up values represent first-year revenue, while Sentinel Prime AI values represent ARR.
6. Added dashboard filter actions so that selecting a competitor updates both the capability heatmap and the competitor detail panel.
7. Added a methodology note stating that competitor scores are intended for comparison within each product benchmark set and do not represent market share.
8. Simplified chart tooltips and moved detailed competitor information into a dedicated detail panel.

## Outcome

The tester completed all four tasks within approximately six minutes. The dashboard communicated the main portfolio conclusion quickly, and the primary usability gaps were related to terminology, revenue-basis differences, and interaction discoverability rather than chart comprehension.

After the changes, the dashboard provides a clearer executive experience by separating market context from working revenue estimates, synchronizing filters across data sources, and making the competitor drill-down path more visible and interpretable.
