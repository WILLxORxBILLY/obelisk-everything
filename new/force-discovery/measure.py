"""Separate warmed host costs, including Python process setup and verification."""
import json, math, os, pathlib, resource, statistics, subprocess, sys, time
from pathlib import Path
out=Path(os.environ.get('OUT','evidence'))
out.mkdir(exist_ok=True,parents=True)
runs={}
for script in ['first','discover','decoder','benchmark']:
    runs[script]=[]
    for trial in range(5 if script!='benchmark' else 1):
        r0=resource.getrusage(resource.RUSAGE_CHILDREN)
        start=time.perf_counter_ns()
        proc=subprocess.run([sys.executable,'-B',script+'.py'],capture_output=True,text=True)
        wall=(time.perf_counter_ns()-start)/1e9
        if proc.returncode:raise RuntimeError(proc.stderr)
        r=resource.getrusage(resource.RUSAGE_CHILDREN)
        (out/(script+'.log')).write_text(proc.stdout)
        costs=dict(wall=wall,cpu=r.ru_utime+r.ru_stime-r0.ru_utime-r0.ru_stime)
        if script=='discover':costs.update(json.loads(proc.stdout.split('Timing seconds ')[-1]))
        if script=='first':
            import ast
            costs.update(ast.literal_eval(proc.stdout.split('timings (seconds) ')[-1]))
        runs[script].append(costs)
med={s:{k:statistics.median(i[k] for i in trials) for k in trials[0]} for s,trials in runs.items()}
ns=json.loads((out/'benchmark.json').read_text())['median_ns']
saving=ns['base']-ns['table']
bill=dict(medians=med,trials=runs,eval_ns=ns,
        decoderBreakEvenCalls=math.ceil(med['decoder']['wall']*1e9/saving) if saving>0 else None)
(out/'costs.json').write_text(json.dumps(bill,indent=2)+'\n')
print(json.dumps({k:v for k,v in bill.items() if k!='trials'},indent=2))
