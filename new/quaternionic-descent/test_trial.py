"""Offline exercise of the verifier. All rows are simulated, never hardware data."""
from pathlib import Path
from tempfile import TemporaryDirectory
import csv, json, subprocess, sys

assert __debug__
def run(*args):
    return subprocess.run([sys.executable,'-B',str(Path(__file__).with_name('ground_trial.py')),*args],
                         capture_output=True,text=True)
with TemporaryDirectory() as tmp:
    folder=Path(tmp)/'verification'
    responses=Path(tmp)/'simulated.csv'
    assert run('--new',folder,'--trials','320').returncode==0
    assert run('--new',folder).returncode!=0
    tickets=[json.loads(l) for l in (folder/'private.jsonl').read_text().splitlines()]
    def check(rows,ok,pattern):
        with responses.open('w') as f:
            w=csv.writer(f)
            w.writerow(['trial','alice','bob'])
            w.writerows(rows)
        r=run('--score',folder,'--csv',responses)
        assert (r.returncode==0)==ok and pattern in r.stdout+r.stderr
    rows=[(i,i%256,t['flip']^((i&t['mask']).bit_count()%2)) for i,t in enumerate(tickets)]
    check(rows,True,'below 1/20 True')
    check(rows[1:],False,'one row per trial')
    check(rows[::-1],False,'reordered')
    rows[0]=(0,'lost',0)
    check(rows,True,'319 of 320')
    rows[0]=(0,300,0)
    check(rows,False,'expected a byte')
print('simulated 320 trial plan, all-pass, loss, missing, reordering, bad byte and no overwrite')
