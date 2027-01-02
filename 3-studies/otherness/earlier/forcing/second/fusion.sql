-- SQLite. Four distinct identifiers exhibit two disjoint distinctions.
-- Orientations are used only for presentation and disappear under DISTINCT.
-- The bit order throughout this query is I, O, D.
WITH
ports(p) AS (VALUES ('a'),('b'),('c'),('d')),
pairs(a,b) AS (
  SELECT x.p, y.p FROM ports AS x CROSS JOIN ports AS y WHERE x.p <> y.p
),
classes(k) AS (
  SELECT DISTINCT
    CASE
      WHEN (a IN ('a','b')) AND (b IN ('a','b')) THEN 'I'
      WHEN (a IN ('a','b')) OR  (b IN ('a','b')) THEN 'O'
      ELSE 'D'
    END
  FROM pairs
),
changes(src,dst,i,o,d) AS (
  SELECT x.k, y.k,
         (x.k='I') <> (y.k='I'),
         (x.k='O') <> (y.k='O'),
         (x.k='D') <> (y.k='D')
  FROM classes AS x CROSS JOIN classes AS y
),
chains(lhs,rhs,result,other) AS (
  SELECT x.i||x.o||x.d, y.i||y.o||y.d, z.i||z.o||z.d,
         (x.i*y.i + x.o*y.o + x.d*y.d = 1)
  FROM changes AS x
  JOIN changes AS y ON x.dst=y.src
  JOIN changes AS z ON z.src=x.src AND z.dst=y.dst
)
-- Multiple rows for one input pair would refute well-definedness.
SELECT lhs, rhs, result, other, COUNT(*) AS witnesses
FROM chains
GROUP BY lhs, rhs, result, other
ORDER BY lhs,rhs;
