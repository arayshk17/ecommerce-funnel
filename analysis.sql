-- Source: sessions, one row per session; each stage flag is 0/1.
-- SUM counts sessions reaching a stage. COUNT(*) counts all channel sessions.
-- Purchase conversion = purchases / sessions; NULLIF prevents zero division.
-- Group by acquisition channel to compare conversion, not causal effects or ROI.
-- One row per session; cumulative funnel flags.
SELECT channel, COUNT(*) AS sessions,
       SUM(viewed_product) AS product_views,
       SUM(added_to_cart) AS carts,
       SUM(purchased) AS purchases,
       ROUND(100.0 * SUM(purchased)/NULLIF(COUNT(*),0),2) AS conversion_pct
FROM sessions
GROUP BY channel
ORDER BY conversion_pct DESC;
