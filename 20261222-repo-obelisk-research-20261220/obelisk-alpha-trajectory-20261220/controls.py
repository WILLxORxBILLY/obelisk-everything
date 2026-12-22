import subprocess,json,time,pathlib
for i,query in enumerate(['(cat:quant-ph OR cat:cs.IT OR cat:math.IT OR cat:math.OA OR cat:math.FA OR cat:cs.CC OR cat:cs.DS OR cat:math.CO OR cat:math-ph OR cat:stat.ML) AND submittedDate:[202612170030 TO 202612190030]','ti:"channel resolvability" AND submittedDate:[202201010000 TO 202612210030]','(ti:"phantom codes" OR abs:"phantom codes" OR abs:"phantomness") AND cat:quant-ph AND submittedDate:[202401010000 TO 202612210030]']):
 a=subprocess.run(['python3','/Users/will/.codex/skills/literature-review/scripts/scholarly.py','arxiv','query','--param','search_query='+query,'--param','sortBy=submittedDate','--param','sortOrder=descending','--param','max_results=10' if not i else 'max_results=100'],capture_output=True)
 print(query,a.returncode,a.stdout[:180],flush=True);pathlib.Path(f'sources/fix{i}.json').write_bytes(a.stdout)
 if a.returncode:break
 time.sleep(3.3)
