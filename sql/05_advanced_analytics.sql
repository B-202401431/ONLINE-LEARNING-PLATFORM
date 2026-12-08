-- Ranked course popularity within each category.
WITH popularity AS (
 SELECT c.course_id, c.title, c.category_id, COUNT(e.student_id) AS enrollments
 FROM course c LEFT JOIN enrolls e USING(course_id)
 GROUP BY c.course_id, c.title, c.category_id
)
SELECT *, DENSE_RANK() OVER (PARTITION BY category_id ORDER BY enrollments DESC) AS category_rank
FROM popularity ORDER BY category_id, category_rank, course_id;

-- Monthly enrollments and running total.
WITH monthly AS (
 SELECT date_trunc('month', enrollment_date)::date AS month, COUNT(*) AS enrollments
 FROM enrolls GROUP BY 1
)
SELECT month, enrollments, SUM(enrollments) OVER (ORDER BY month) AS cumulative_enrollments
FROM monthly ORDER BY month;

-- Rank assessment results per test.
SELECT test_id, student_id, marks, DENSE_RANK() OVER (PARTITION BY test_id ORDER BY marks DESC) AS rank
FROM test_attempt ORDER BY test_id, rank, student_id;

-- Inspect the actual plan; a sequential scan can be optimal for small fixtures.
EXPLAIN (ANALYZE, BUFFERS) SELECT * FROM enrolls WHERE course_id = 301 ORDER BY enrollment_date;
