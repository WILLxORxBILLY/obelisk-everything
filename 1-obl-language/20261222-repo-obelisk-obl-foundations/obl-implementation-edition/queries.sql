-- Consumer -> prerequisite. Only review-triggering edges propagate the impact of a changed input.
SELECT * FROM current_decision ORDER BY id;
SELECT * FROM release_gate ORDER BY id;
SELECT scope, COUNT(*) FROM claim_scope GROUP BY scope;
SELECT * FROM claim_scope WHERE id='scope.c34';
SELECT a.application,a.pos,a.role,a.target,b.kind,b.facts
FROM operand a JOIN object b ON a.target=b.id WHERE a.application='bundle.p222' ORDER BY a.pos;
WITH RECURSIVE impact(id) AS (
  VALUES('p222#0K')
  UNION
  SELECT application FROM operand JOIN impact ON target=impact.id WHERE propagates=1
)
SELECT id FROM impact WHERE id LIKE 'current.%' OR id LIKE 'scope.%' OR id LIKE 'implementation.gate.%' ORDER BY id;
SELECT id,facts FROM object WHERE kind='AcquisitionBound' AND json_extract(facts,'$.task')=85;
SELECT application,role,target FROM operand WHERE application='current.04' ORDER BY pos;
SELECT id,facts FROM object WHERE kind='MainLocator' AND json_extract(facts,'$.role') IN ('request','final_answer') ORDER BY CAST(json_extract(facts,'$.line') AS INTEGER);
