SELECT
    sum(tested) AS "Items tested",
    sum(exceptions) AS "Exceptions",
    sum(age_days>30 AND exceptions>0) AS "Issues over 30 days"
FROM result;
