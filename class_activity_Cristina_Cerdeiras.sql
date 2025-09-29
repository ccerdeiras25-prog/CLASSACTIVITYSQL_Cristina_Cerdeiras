USE employee_reward;

-- Obtenga todos los empleados.
SELECT * FROM employee;

-- Mostrar el nombre y apellido de todos los empleados.
SELECT First_name, Last_name FROM employee;

-- Muestra todos los valores de la columna “Nombre” usando el alias “Nombre del empleado”
SELECT First_name AS Nombre_del_empleado FROM employee;

-- Obtener todos los “Apellido” en minúsculas.
SELECT LOWER(Last_name) AS Apellido FROM employee;

-- Obtener todos los “Apellido” en mayúsculas.
SELECT UPPER(Last_name) AS Apellido FROM employee;

-- Obtenga un “DEPARTAMENTO” único.
SELECT DISTINCT Department FROM employee;

-- Obtenga los primeros 4 caracteres de la columna “FIRST_NAME”.
SELECT substring(First_name, 1, 4) FROM employee;

-- Obtenga la posición de la letra “h” en “John”.
SELECT LOCATE("h", "John") AS posicion_h;

-- Obtenga todos los valores de la columna “FIRST_NAME” después de eliminar el espacio en blanco a la derecha.
SELECT RTRIM(First_name) AS Nombre_sin_espacio FROM employee;

-- Obtenga todos los valores de la columna “FIRST_NAME” después de eliminar el espacio en blanco de la izquierda.
SELECT LTRIM(First_name) AS Nombre_sin_espacio FROM employee;

-- ¿Cuántos clientes tienen la letra “a” en su nombre y su apellido no?
SELECT COUNT(*) AS cant_clientes FROM employee
WHERE First_name LIKE "%a%" AND Last_name NOT LIKE "%a%";

-- Empleados cuya fecha de recompensa es anterior a abril de 2019. Se devuelve una tabla con el nombre y el departamento.
SELECT First_name, Department FROM employee, reward
WHERE date_reward < "2019-04-01";

-- Devuelve en orden descendente el salario promedio por departamento, sin decimales.
SELECT department, ROUND(AVG(salary), 0) AS avg_salary
FROM employee
GROUP BY department
ORDER BY avg_salary DESC;


-- EXPLICACIÓN JOIN ------------------------------------------
-- INNER JOIN 
SELECT e.employee_id, e.First_name, r.date_reward, r.amount 
FROM employee e
INNER JOIN reward r
	ON e.employee_id = r.employee_ref_id
ORDER BY e.employee_id;

-- LEFT JOIN
SELECT e.employee_id, e.First_name, r.date_reward, r.amount 
FROM employee e
LEFT JOIN reward r
	ON e.employee_id = r.employee_ref_id
ORDER BY e.employee_id;

-- RIGHT JOIN 
SELECT e.employee_id, e.First_name, r.date_reward, r.amount 
FROM employee e
RIGHT JOIN reward r
	ON e.employee_id = r.employee_ref_id
ORDER BY e.employee_id;

-- OUTER JOIN // UNION - OUTER NO FUNCIONA EN MYSQL
SELECT
	e.Employee_id,
    e.First_name,
    r.date_reward,
    r.amount
FROM employee e
LEFT JOIN reward r
	ON e.employee_id = r.employee_ref_id
UNION	
SELECT
	e.Employee_id,
    e.First_name,
    r.date_reward,
    r.amount
FROM employee e
RIGHT JOIN reward r
	ON e.employee_id = r.employee_ref_id;


