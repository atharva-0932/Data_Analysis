-- Retention by device tier (D7, D30, session length, skip rate)


SELECT
  CASE
    WHEN device_ram_gb >= 6 THEN 'Tier 1 (High-end)'
    WHEN device_ram_gb >= 4 THEN 'Tier 2 (Mid-range)'
    ELSE 'Tier 3 (Budget)'
  END AS device_category,
  COUNT(DISTINCT u.user_id)              AS total_users,
  AVG(e.d7_retention_pct)               AS d7_retention_pct,
  AVG(e.d30_retention_pct)              AS d30_retention_pct,
  AVG(e.avg_session_min)                AS avg_session_min,
  AVG(e.avg_skip_rate)                  AS avg_skip_rate
FROM users u
JOIN devices d   ON u.user_id = d.user_id
JOIN engagement e ON u.user_id = e.user_id
WHERE u.signup_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
GROUP BY
  CASE
    WHEN device_ram_gb >= 6 THEN 'Tier 1 (High-end)'
    WHEN device_ram_gb >= 4 THEN 'Tier 2 (Mid-range)'
    ELSE 'Tier 3 (Budget)'
  END
ORDER BY total_users DESC;
