-- 1
SELECT e.emp_name "Tên nhân viên", d.dept_name "Phòng ban", e.salary "Lương"
FROM employees e
    JOIN departments d
        ON e.dept_id = d.dept_id
--2
SELECT sum(e.salary) "Tổng quỹ lương"
        , avg(e.salary) "Lương TB",
          max(e.salary) "Lương cao nhất",
          min(e.salary) "Lương thấp nhất",
          count(e.emp_id) "Số nhân viên"
FROM employees e;

--3
-- a
SELECT d.dept_name, avg(e.salary)
FROM employees e
    JOIN departments d
        ON e.dept_id = d.dept_id
GROUP BY d.dept_id

--b
SELECT d.dept_name "Phòng ban", avg(e.salary) "Lương trung bình"
FROM employees e
         JOIN departments d
              ON e.dept_id = d.dept_id
GROUP BY d.dept_id
HAVING avg(e.salary) > 15000000;

--4
SELECT p.project_name "Tên dự án", d.dept_name "Phòng ban", e.emp_name "Nhân viên"
FROM employees e
    JOIN departments d
        ON e.dept_id = d.dept_id
    JOIN projects p
        ON p.dept_id = d.dept_id;

--5
SELECT e.emp_name, d.dept_name, e.salary
FROM employees e
    JOIN departments d
        ON e.dept_id = d.dept_id
WHERE e.salary IN (SELECT max(e.salary) salary
                  FROM employees e
                           JOIN departments d
                             ON e.dept_id = d.dept_id
                  GROUP BY d.dept_id)


