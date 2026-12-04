-- Summarize exceptions for each control sample.
SELECT control,failed,ROUND(100.0*failed/NULLIF(tested,0),1) AS exception_pct
FROM observations
ORDER BY exception_pct DESC;
