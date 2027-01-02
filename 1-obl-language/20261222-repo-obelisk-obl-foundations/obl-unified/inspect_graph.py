"""Check pinned input versions, then traverse only dependencies that require review."""
import sqlite3, hashlib, json, sys
from pathlib import Path
root=Path(__file__).resolve().parent
def pin(path,digest):
    if hashlib.sha256(path.read_bytes()).hexdigest()!=digest:
        raise ValueError(f'Changed input {path}')
def graph():
    db=sqlite3.connect(':memory:',uri=True)
    db.execute('attach database ? as delta',((root/'unified.sqlite').as_uri()+'?mode=ro',))
    version=json.loads(db.execute("select facts from delta.node where id='unified.base'").fetchone()[0])
    prior=(root/version['file']).resolve()
    pin(prior,version['digest'])
    db.execute('attach database ? as prior',(prior.as_uri()+'?mode=ro',))
    db.executescript("""
    create temp view objects as select * from prior.object union all select * from delta.node;
    create temp view uses as select * from prior.operand union all select * from delta.slot;
    """)
    sessions={}
    for k,f in db.execute("select kind,facts from delta.node where kind in ('FileVersion','Message','Register')"):
        m=json.loads(f)
        if k=='Message':
            if m['thread'] not in sessions:
                p=next((Path.home()/'.codex/sessions/2026/12/20').glob('*'+m['thread']+'.jsonl'))
                sessions[m['thread']]=p.read_bytes().splitlines()
            if hashlib.sha256(sessions[m['thread']][m['line']-1]).hexdigest()!=m['digest']:
                raise ValueError(f"Changed source line {m['thread']} {m['line']}")
        else:pin(root/m.get('file',m.get('source')),m['digest'])
    return db
if __name__=='__main__':
    db=graph()
    key=sys.argv[1] if len(sys.argv)>1 else 'unified.read.flipmask'
    if not db.execute('select 1 from objects where id=?',(key,)).fetchone():
        raise SystemExit('No such node')
    print('Inputs match. Direct prerequisites in slot order')
    for row in db.execute('select pos,role,target,propagates from uses where application=? order by pos',(key,)):
        print(*row)
    print('Affected, including the selected node')
    for row in db.execute('''with recursive affected(id) as (
        select ? union select application from uses join affected on target=affected.id
        where propagates=1) select id from affected order by id''',(key,)):
        print(row[0])
