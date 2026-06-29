SELECT
    last_name,
    first_name
FROM hr.employees
WHERE
    (LENGTH(LOWER(last_name))
     - LENGTH(REPLACE(LOWER(last_name),'a','')))
  +
    (LENGTH(LOWER(first_name))
     - LENGTH(REPLACE(LOWER(first_name),'a','')))
    >= 2;