-- Read with sqlite3 -readonly evidence.sqlite < queries.sql
.headers on
.mode column
-- Is a case actually backed by a program?
SELECT registry_status,has_program,count(*) AS entries FROM available
GROUP BY 1,2 ORDER BY 1,2;
-- Source and receipt subjects of a single translation.
SELECT role,kind,caption FROM steps JOIN object ON object.id=steps.subject
WHERE result='span.34' ORDER BY slot;
-- What could be affected by changing Return.obl? This is a review cone, not a refutation.
WITH RECURSIVE affected(id) AS (
 VALUES('source.467a7e1d63f867e10e2f125d0752063b23cfaf30ed800c9d699d451fc50b4933')
 UNION SELECT s.result FROM steps s JOIN affected a ON a.id=s.subject WHERE s.effect='hard'
) SELECT kind,caption FROM affected JOIN object USING(id) ORDER BY kind,caption;
-- A single command may have multiple aligned targets. Count the distinct objects too.
SELECT count(*) AS links,count(DISTINCT subject) AS commands,count(DISTINCT result) AS targets
FROM steps WHERE predicate='aligned' AND role='command';
-- Full source hash intersection of the two projected banks.
SELECT count(DISTINCT a.subject) AS common_sources FROM steps a JOIN steps b ON a.subject=b.subject
WHERE a.predicate='tests' AND a.role='program' AND b.predicate='aligned' AND b.role='program';
-- Assessments visible as of projection event 1, preserving independent reviewers.
WITH visible AS (SELECT *,row_number() OVER (
 PARTITION BY subject,actor,scope,dimension ORDER BY seq DESC) AS rn
 FROM assessments WHERE seq<=1)
SELECT dimension,verdict,count(*) AS relations FROM visible WHERE rn=1 GROUP BY 1,2;
