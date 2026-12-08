-- Indexes supporting common joins, filters and analytics.
CREATE INDEX IF NOT EXISTS idx_enrolls_course_date ON enrolls(course_id, enrollment_date);
CREATE INDEX IF NOT EXISTS idx_course_category ON course(category_id);
CREATE INDEX IF NOT EXISTS idx_teaches_educator ON teaches(educator_id);
CREATE INDEX IF NOT EXISTS idx_test_course ON test(course_id);
CREATE INDEX IF NOT EXISTS idx_test_attempt_test ON test_attempt(test_id);
CREATE INDEX IF NOT EXISTS idx_lecture_progress_course_status ON lecture_progress(course_id, status);
CREATE INDEX IF NOT EXISTS idx_review_course ON review(course_id);
