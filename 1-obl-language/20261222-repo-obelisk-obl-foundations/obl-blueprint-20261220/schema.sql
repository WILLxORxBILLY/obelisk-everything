-- Local study projection. Load only the authorized cut of the journal.
-- Hash format and labels are for the example. IDs are namespaced by projection version.
PRAGMA foreign_keys=ON;
CREATE TABLE event(seq INTEGER PRIMARY KEY, event_id TEXT UNIQUE NOT NULL,
                  actor TEXT NOT NULL, scope TEXT NOT NULL, cause TEXT NOT NULL);
CREATE TABLE object(id TEXT PRIMARY KEY, kind TEXT NOT NULL, caption TEXT NOT NULL,
                    facts TEXT NOT NULL CHECK(json_valid(facts)), created INTEGER NOT NULL REFERENCES event);
CREATE TABLE relation(id TEXT PRIMARY KEY REFERENCES object, predicate TEXT NOT NULL,
                      effect TEXT NOT NULL CHECK(effect IN ('hard','review','reference')),
                      result TEXT NOT NULL REFERENCES object, warrant TEXT NOT NULL);
CREATE TABLE operand(relation_id TEXT NOT NULL REFERENCES relation, slot INTEGER NOT NULL CHECK(slot>=0),
                     role TEXT NOT NULL, subject TEXT NOT NULL REFERENCES object,
                     PRIMARY KEY(relation_id,slot));
CREATE INDEX impact ON operand(subject,relation_id);
CREATE INDEX basis ON relation(result,predicate);
CREATE TABLE assessment(seq INTEGER NOT NULL REFERENCES event, subject TEXT NOT NULL REFERENCES object,
                        dimension TEXT NOT NULL, verdict TEXT NOT NULL, reason TEXT NOT NULL,
                        PRIMARY KEY(seq,subject,dimension));
CREATE VIEW steps AS SELECT subject,predicate,slot,role,result,effect,relation_id
 FROM operand JOIN relation ON relation.id=operand.relation_id;
CREATE VIEW available AS SELECT o.id,o.kind,o.caption,o.facts,
 json_extract(o.facts,'$.registry_status') AS registry_status,
 EXISTS(SELECT 1 FROM steps WHERE result=o.id AND predicate='tests' AND role='program') AS has_program
 FROM object o WHERE kind='translation';
-- Choose the most recent event per actor, dimension and subject at the requested cut.
-- Conflicting assessors remain separate rows. Admission requires a separate decision.
CREATE VIEW assessments AS SELECT a.*, e.actor, e.scope FROM assessment a JOIN event e USING(seq);
