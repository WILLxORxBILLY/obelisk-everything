import json,os
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
gs=json.loads(Path('tower/groups.json').read_text())
def J(x):return ((x&51)<<2)^((x&204)>>2)^(x&204)
def pair(x,y,z):
 assert set([x,y,z])=={x,J(x),J(J(x))} and x^y==z
 return '(%d,%d)'%(x,J(x))
rows=['['+', '.join(pair(*t) for t in g)+']' for g in gs]
Path('input/Spread/Tower.lean').write_text(Path('tower.in').read_text().replace('INPUT_GROUPS','[\n  '+',\n  '.join(rows)+']'))
xs=json.loads(Path('inputs/clock/Menus.json').read_text())['exp']
ids=json.loads(Path('tower/labels.json').read_text())['exponent_triple']
Path('input/Spread/Crosswalk.lean').write_text(Path('crosswalk.in').read_text().replace('EXPONENTS',json.dumps(xs)).replace('INDICES',json.dumps(ids)))
