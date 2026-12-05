SELECT control,owner,tested,exceptions,round(100.0*exceptions/nullif(tested,0),2) AS exception_pct,age_days,evidence
FROM observations
ORDER BY age_days DESC;
