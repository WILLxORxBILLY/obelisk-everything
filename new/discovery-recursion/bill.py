from pathlib import Path
import json
def read(f):return json.loads(Path(f).read_bytes())
R={p.stem:read(p) for p in sorted(Path('ledger').glob('*.json'))}
z={k:sum(d[k] for d in R.values()) for k in ['cpu','wall']}
z.update(receipts=len(R),failed=[k for k,v in R.items() if v['exit']],peak_child_KiB=max(d['peakKiB'] for d in R.values()))
J={p:read(p+'/samples.json')['report'] for p in ['bench','repeat'] if Path(p+'/samples.json').is_file()}
if Path("repeat/statefinal.json").exists():J["complete"]=read("repeat/statefinal.json")["report"]
if Path("repeat/finalfixed.json").exists():J["fixed"]=read("repeat/finalfixed.json")["report"]
print(json.dumps(dict(cost=z,trials=J),indent=1))
