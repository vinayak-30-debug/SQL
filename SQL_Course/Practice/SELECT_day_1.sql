SELECT * FROM public.employees WHERE emp_no=10001;
SELECT * FROM public.departments;
SELECT * FROM public.salaries WHERE emp_no=10001;
SELECT * FROM public.titles WHERE emp_no=10006;

SELECT emp_no AS "Employee Number" FROM public.titles;


SELECT concat(first_name,' ',last_name) AS employee_name FROM public.employees;
