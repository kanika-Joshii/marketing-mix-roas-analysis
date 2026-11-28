SELECT channel,
       SUM(spend_inr) AS spend,
       SUM(revenue_inr) * 1.0 / SUM(spend_inr) AS roas,
       SUM(spend_inr) * 1.0 / SUM(customers) AS cac
FROM campaign_daily
GROUP BY channel
ORDER BY roas DESC;