# Week 2 Status Note — Market & Competitor Analysis

## Overview
During Week 2, I focused on market sizing and competitor analysis for two InGen Dynamics product anchors: **Sentinel Prime AI** and **Aido Rover**. I selected this pairing because Sentinel Prime AI has a clearer enterprise security and video analytics use case, while Aido Rover represents a more assumption-dependent mobile robotics opportunity. This allowed the analysis to compare one more clearly scoped AI software/security product with one robotics-enabled service platform.

The main outputs for this week were a market sizing workbook, a competitor matrix, and two product-specific market briefs. The goal was not only to estimate market opportunity, but to make the logic behind the estimates transparent: what market is being sized, what is excluded, which sources are used, which assumptions drive the model, and where internal validation is still needed.

## What I Completed
I built a **market sizing workbook** with separate tabs for product scope, source planning, assumptions, top-down sizing, bottom-up sizing, triangulation, and charts. For Sentinel Prime AI, I scoped the market around AI video analytics and physical security software rather than the general AI market. For Aido Rover, I scoped the market around service robotics, security patrol robotics, and facility-support robotics rather than the full robotics industry.

I also created a **competitor matrix** for both product lines. Competitors were grouped as direct competitors, adjacent competitors, ecosystem competitors, or substitute solutions. This was important because not every company in AI security or robotics competes in the same way. For example, some companies compete through full security platforms, some through video analytics software, and others through hardware-based patrol or service robots.

Finally, I summarized the findings into **two market briefs**, one for Sentinel Prime AI and one for Aido Rover. Each brief connects the product scope, buyer logic, TAM/SAM/SOM model, competitor landscape, strategic implications, and remaining validation questions.

## Key Findings
The most important finding is that the **bottom-up model is more useful than the top-down model for strategy discussions**. Top-down market reports help establish a market ceiling, but they often include broader categories than InGen can realistically serve. Bottom-up sizing is more defensible because it ties opportunity to target customers, addressable units, pricing assumptions, and adoption rates.

For **Sentinel Prime AI**, the market appears more immediately definable because the buyer problem is clear: security teams need faster incident detection, lower manual video review burden, better alert triage, and more searchable video evidence. The strongest positioning is not simply “AI surveillance,” but **AI-enabled physical security operations and video intelligence**.

For **Aido Rover**, the opportunity is broader but less certain. The product can fit service robotics, security patrol, inspection, hospitality, healthcare, retail, or facility operations, but the market model changes significantly depending on which use case is prioritized. Aido Rover therefore needs stronger internal validation around target vertical, deployment environment, pricing model, and current product maturity.

## What Surprised Me
The biggest surprise was how much the market size changes depending on the addressable unit. Sentinel Prime AI can be modeled by site, camera network, account, or per-camera subscription. Aido Rover can be modeled by robot unit, facility deployment, patrol route, or service package. Each choice creates a very different TAM/SAM/SOM estimate.

Another surprise was that competitor boundaries are less clean than expected. Some companies are direct product competitors, while others are substitute solutions that solve the same buyer problem in a different way. For Sentinel Prime AI, a VMS platform, an AI analytics vendor, and an integrated security hardware/software company may all influence the buyer’s decision. For Aido Rover, security robots, delivery robots, healthcare service robots, and quadruped inspection robots all provide useful comparison points, but they should not be treated as identical competitors.

## What I Could Not Fully Validate Publicly
I could not confirm InGen’s internal pricing model, expected ASP, target deployment size, product maturity level, or customer/pilot traction for the two selected products. These gaps matter because they directly affect the bottom-up model.

For Sentinel Prime AI, the main unresolved issue is whether pricing should be modeled per camera, per site, per account, or as an enterprise license. For Aido Rover, the main unresolved issue is whether the commercial model should be treated as hardware sale plus recurring software/support, robotics-as-a-service, or a pilot-stage deployment model.

I also could not fully confirm which competitor claims are independently validated. Funding, customer logos, product pages, and public news provide useful signals, but they do not always prove sustained adoption, deployment quality, or customer retention.

## Questions for Week 3
1. What should the landing page headline KPI be for an executive reader: total market opportunity, product-level SAM, realistic SOM, competitor strength, confidence level, or a combined strategic priority score?

2. Should the dashboard emphasize portfolio comparison first, or should it help the reader drill quickly into each product line and understand the assumptions behind the numbers?

3. Which Week 2 figures should be treated as working estimates versus placeholder assumptions before they are shown in the dashboard?

4. For the market sizing drill-down, should Sentinel Prime AI be shown primarily through a per-camera, per-site, or per-account model? For Aido Rover, should the model separate hardware revenue from recurring software/support revenue?

5. Which dashboard filters would be most useful for a strategy reader: product line, market-sizing method, scenario, competitor category, target vertical, or confidence level?

6. For the competitor landscape page, should direct competitors, adjacent competitors, ecosystem competitors, and substitute solutions be displayed together or separated into filtered views?

7. What source-citation format should be used inside the dashboard: short source labels on each visual, full source URLs in tooltips, or a separate source table linked to each data point?

8. Should the SQL-backed data model be built mainly for dashboard functionality, or should it also be designed as a reusable dataset for future market and competitor analysis?

9. For the usability test, what profile would best represent a non-analyst executive user: a peer with limited context, a family member, or someone familiar with business dashboards but not the product portfolio?

10. For the midpoint review, which assumptions should be escalated as ask-for-help items: pricing model, target verticals, current product maturity, competitor categorization, dashboard platform choice, or source validation?
