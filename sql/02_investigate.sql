-- Milestone 2: find out what is wrong with the exports before changing anything.
-- Record what you learn in docs/02-findings.md.

-- Check 1 (worked example): did we receive every row the old system says it exported?
WITH received AS (
    SELECT 'patients.csv' AS file_nm, count(*) AS rows_received FROM raw.patients
    UNION ALL SELECT 'allergies.csv',   count(*) FROM raw.allergies
    UNION ALL SELECT 'medications.csv', count(*) FROM raw.medications
    UNION ALL SELECT 'conditions.csv',  count(*) FROM raw.conditions
    UNION ALL SELECT 'visits.csv',      count(*) FROM raw.visits
    UNION ALL SELECT 'labs.csv',        count(*) FROM raw.labs
)
SELECT m.file_nm,
       m.rows_exported::int                   AS rows_exported,
       r.rows_received,
       m.rows_exported::int - r.rows_received AS missing
FROM raw.manifest m
LEFT JOIN received r USING (file_nm)
ORDER BY m.file_nm;

-- Check 2: which allergies belong to a patient number that is not in raw.patients?
SELECT a.line_no, a.pt_no, a.allergen, a.severity
FROM raw.allergies a
LEFT JOIN raw.patients p ON p.pt_no = a.pt_no
WHERE p.pt_no IS NULL
ORDER BY a.pt_no;

-- Check 3: which date of birth formats are in use, and how many rows use each?
SELECT regexp_replace(dob, '[0-9]', '9', 'g') AS dob_format,
       count(*) AS patients,
       min(dob) AS example
FROM raw.patients
GROUP BY dob_format
ORDER BY patients DESC;