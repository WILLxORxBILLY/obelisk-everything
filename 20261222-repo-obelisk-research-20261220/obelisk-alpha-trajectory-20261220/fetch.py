import time,subprocess,json,datetime,pathlib
queries=['(cat:quant-ph OR cat:cs.IT OR cat:math.IT OR cat:math.OA OR cat:math.FA OR cat:cs.CC OR cat:cs.DS OR cat:math.CO OR cat:math-ph OR cat:stat.ML) AND submittedDate:[202612190030 TO 202612210030]','abs:"Wyner" AND (abs:"common information" OR abs:"common randomness")','(abs:"reversible automata" OR abs:"reversible finite automata" OR abs:"serial encoding" OR abs:"reversible simulation")','(abs:"permutation automorphisms" OR abs:"permutation gates" OR abs:"automorphism groups") AND cat:quant-ph','abs:"resolvability" AND cat:quant-ph','(abs:"quantum memory" AND (abs:"compression" OR abs:"simulation" OR abs:"measurement")) AND cat:quant-ph','abs:"fermionic" AND (abs:"convolution" OR abs:"hypercontractivity" OR abs:"non-Gaussianity")','(abs:"common information" OR abs:"common randomness") AND (abs:"multi-terminal" OR abs:"multivariate" OR abs:"multiterminal" OR abs:"parity")','(abs:"quantum finite automata" OR abs:"quantum automata" OR abs:"quantum streaming")','(abs:"quantum" AND abs:"reverse Shannon")']
for i,q in enumerate(queries):
 f=pathlib.Path(f'sources/q{i}.json')
 if f.exists():continue
 print(i,q,datetime.datetime.now(datetime.timezone.utc),flush=True)
 a=subprocess.run(['python3','/Users/will/.codex/skills/literature-review/scripts/scholarly.py','arxiv','query','--param','search_query='+q,'--param','sortBy=submittedDate','--param','sortOrder=descending','--param','max_results=100'],capture_output=True)
 f.write_bytes(a.stdout);print(a.returncode,a.stdout[:100],a.stderr[:130],flush=True)
 if a.returncode or b'"status": 429' in a.stdout or b'"status": 503' in a.stdout:break
 time.sleep(3.15)
