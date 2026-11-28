# Marketing Mix, Attribution & ROAS Optimization

**Question:** Which marketing channels bring profitable customers, and where should the next ₹1 lakh per month go?

## Data
- `p3_campaign_daily.csv`: sample dataset from the project brief. 6 channels, 92 days (Jul to Sep 2026), 552 rows.
- Total spend about ₹1.08 Cr, attributed revenue about ₹4.10 Cr, blended ROAS about 3.8x.
- The A/B test uses sample totals from the project brief, not my own experiment.
- Repeat orders in the LTV step are an assumption (0 to 3 per customer), not data.

## What I did
- Calculated CPL, CAC, lead-to-customer rate and ROAS for each channel in Python and SQL.
- Fitted a response curve per channel (log of revenue vs log of spend) and estimated marginal ROAS with 95% ranges.
- Allocated extra budget in ₹10,000 steps to the channel with the highest marginal ROAS, capped at the spend range seen in the data.
- Calculated LTV:CAC using a 45% gross margin and 0 to 3 repeat orders.
- Ran a two-proportion z-test, confidence range and sample size check on a landing-page test.

## Key findings
- Only Meta Retargeting (17.6x) and Google Search (4.4x) clearly cover their cost. Break-even ROAS at a 45% margin is about 2.2x.
- Google Display, YouTube and Influencer together spent about ₹38 lakh and earned about ₹20 lakh in revenue. Display had zero sales on 42 of 92 days, so its curve could not be estimated.
- For four channels the 95% range for the curve slope includes 1, so the data does not prove diminishing returns. The channel ranking is still stable.
- The model estimates ₹1 lakh extra per month adds about ₹18.7 lakh revenue, almost all through Meta Retargeting. This is an upper estimate and should be confirmed with a holdout test.
- New landing page B (3.75%) beat A (3.15%): z = 4.04, p = 0.00005, 95% range +0.31 to +0.89 points. About 20,636 visitors per page were needed and about 30,000 were used.

## Recommendation
- Scale Google Search.
- Test Meta Retargeting in small steps, with a holdout.
- Keep Meta Prospecting only if customers buy again.
- Fix or cut Display, YouTube and Influencer.

## Limits
- The curve slopes have wide ranges, and spend only varied within a narrow range per channel.
- Retargeting ROAS is probably overstated because it takes credit for sales that may have happened anyway.
- Repeat orders are assumed, and the A/B numbers are from the brief.

## Files
- `marketing_mix_roas_analysis.ipynb`: full analysis
- `p3_campaign_daily.csv`: data (keep in the same folder to run the notebook)
- `channel_roas.sql`: MySQL query for channel ROAS and CAC
- `roas_comparison_chart.png`: average vs marginal ROAS chart

## How to run
Install the libraries: pip install pandas numpy statsmodels scipy matplotlib
Then open the notebook and run all cells.
