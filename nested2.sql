SELECT
 DEPARTMENT_NAME,
 case
    when mod(length(DEPARTMENT_NAME),2)=0 then substr(DEPARTMENT_NAME,(length(DEPARTMENT_NAME))/2,2)
    when mod(length(DEPARTMENT_NAME),2)=1 then substr(DEPARTMENT_NAME,(length(DEPARTMENT_NAME)+1)/2,1)
    else null
    end as orta_herf
from hr.departments
order by 2 asc nulls first;
