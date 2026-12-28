"""Discover related sessions outside the initial Cursor scope without returning their bodies."""
from collections import Counter, defaultdict
import csv
import json
from pathlib import Path
import re

from scan import GLOBAL, HOME, OUT, SECRET, UUID, connect

def sql_case(keys):
    return "CASE " + " ".join(f"WHEN {value} THEN {bit}" for value,bit in keys) + " ELSE 0 END"

# Classifier returns category bits and primary keys only. Discovery never exports a body.
where = """
with raw as (
  select key, cast(value as text) as j from cursorDiskKV where key>=? and key<?
), selected as (
  select key,
    json_extract(j,'$.type') as kind,
    lower(json_extract(j,'$.text')) as text,
    lower(coalesce(json_extract(j,'$.capabilityType'),'')) as cap,
    json_type(j,'$.toolFormerData') as tool
  from raw
  where json_valid(j)
)
select key,kind,
  instr(text,'obelisk')>0 or instr(text,'qntm-oblsk')>0 as named,
  instr(text,'.obl')>0 or instr(text,'force dictionary')>0 or instr(text,'sovereign runtime')>0 or
  instr(text,'program a language')>0 or instr(text,'32-word')>0 or instr(text,'32 words')>0 as language,
  instr(text,'indivisible stochastic')>0 or instr(text,'non-invertible symmetr')>0 or
  instr(text,'recursive otherness')>0 or instr(text,'conditional memory')>0 as concept
from selected
where kind in (1,2) and text is not null and text <> '' and cap not like '%think%' and tool is null
"""

def main():
    with (OUT/"sessions.tsv").open() as handle:
        ledger={r['session'] for r in csv.DictReader(handle,delimiter='\t')}
    candidate=defaultdict(list)
    scanned=Counter()
    with connect(GLOBAL/"state.vscdb") as d:
        ids={x for x, in d.execute('select composerId from composerHeaders')}
        for name, in d.execute("select key from cursorDiskKV where key >= 'composerData:' and key < 'composerData;'"):
            ids.add(name.split(':',1)[1])
        for sid in sorted(ids-ledger):
            if not UUID.fullmatch(sid):continue
            scanned['composer_ids']+=1
            prefix='bubbleId:'+sid+':'
            for key,kind,n,l,c in d.execute(where,(prefix,prefix+'~')):
                scanned['ordinary_text_rows']+=1
                if n or l or c:
                    candidate[sid].append((key,kind,n,l,c))
    with (OUT/"outside-screen.tsv").open("w",newline="") as f:
        w=csv.writer(f,delimiter="\t")
        w.writerow(("composer","ordinary_match_rows","project_named_rows","surface_language_rows","foundational_concept_rows","user_hit_rows","primary_keys"))
        for sid,rows in sorted(candidate.items()):
            w.writerow([sid,len(rows),sum(x[2] for x in rows),sum(x[3] for x in rows),sum(x[4] for x in rows),sum(x[1]==1 for x in rows),json.dumps([x[0] for x in rows],separators=(",",":"))])
    summary={
        **scanned,"keyword_candidate_sessions":len(candidate),
        "project_named_sessions":sum(any(r[2] for r in rows) for rows in candidate.values()),
        "surface_language_sessions":sum(any(r[3] for r in rows) for rows in candidate.values()),
        "foundational_concept_sessions":sum(any(r[4] for r in rows) for rows in candidate.values()),
        "primary_match_bodies_retained":0,
    }
    (OUT/"outside-screen.json").write_text(json.dumps(summary,indent=2)+"\n")
    print(json.dumps(summary,indent=2))

if __name__=='__main__':
    main()
