SELECT
    street_address,
    CASE
        WHEN INSTR(street_address, ' ', 1, 2) > 0 THEN
            SUBSTR(
                street_address,
                INSTR(street_address, ' ') + 1,
                INSTR(street_address, ' ', 1, 2)
                - INSTR(street_address, ' ') - 1
            )
        ELSE
            SUBSTR(
                street_address,
                INSTR(street_address, ' ') + 1
            )
    END AS ikinci_hisse
FROM hr.locations;

