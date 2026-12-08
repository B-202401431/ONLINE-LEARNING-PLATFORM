\set ON_ERROR_STOP on
BEGIN;
DO $$
DECLARE n integer;
BEGIN
 SELECT count(*) INTO n FROM information_schema.tables WHERE table_schema='public' AND table_type='BASE TABLE';
 IF n <> 16 THEN RAISE EXCEPTION 'Expected 16 tables, got %', n; END IF;
 IF NOT EXISTS (SELECT 1 FROM enrolls) THEN RAISE EXCEPTION 'Missing fixture enrollments'; END IF;
 IF EXISTS (SELECT 1 FROM student WHERE email NOT LIKE '%@example.invalid') THEN RAISE EXCEPTION 'Non-demo student email'; END IF;
 BEGIN
  INSERT INTO subscription VALUES (-12345,'invalid',0);
  RAISE EXCEPTION 'Expected check violation';
 EXCEPTION WHEN check_violation THEN NULL; END;
 BEGIN
  INSERT INTO enrolls VALUES (-12345,-12345,CURRENT_DATE);
  RAISE EXCEPTION 'Expected foreign key violation';
 EXCEPTION WHEN foreign_key_violation THEN NULL; END;
 BEGIN
  INSERT INTO enrolls SELECT * FROM enrolls LIMIT 1;
  RAISE EXCEPTION 'Expected unique violation';
 EXCEPTION WHEN unique_violation THEN NULL; END;
END $$;
ROLLBACK;
