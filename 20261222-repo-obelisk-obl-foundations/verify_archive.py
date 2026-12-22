"""Read-only archive verification and dependency lookup. Requires only Python 3.9+."""
from pathlib import Path
import hashlib, sqlite3, csv, json, sys, gzip
root = Path(__file__).resolve().parent

def digest(f):
    with f.open('rb') as stream:
        h = hashlib.sha256()
        for block in iter(lambda:stream.read(1048576),b''):
            h.update(block)
        return h.hexdigest()

def require(test,label):
    if not test:
        raise ValueError(label)

def verify():
    n = 0
    for line in (root/'SHA256SUMS').read_text().splitlines():
        expected, name = line.split('  ',1)
        require(digest(root/name)==expected,name)
        n += 1
    print(n, 'archive hashes verified')
    exact = projected = 0
    for index in sorted(root.glob('*/SHA256SUMS')):
        for entry in index.read_text().splitlines():
            h, path = entry.split(maxsplit=1)
            f = index.parent/path
            if f.is_file():
                require(digest(f)==h, f)
                exact += 1
            else:
                p = root/'coverage'/index.parent.name/path
                require(p.with_suffix('.tsv').is_file() or p.with_suffix('.tsv.gz').is_file(),p)
                projected += 1
    print(exact, 'original checksum entries verified and', projected, 'privacy projections identified')
    for f in (root/'coverage').rglob('*.gz'):
        with gzip.open(f,'rb') as data:
            print(f.name, sum(1 for line in data)-1,'data lines')
    for f in sorted(root.glob('*/*.sqlite')):
        db=sqlite3.connect(f.as_uri()+'?mode=ro',uri=True)
        require(db.execute('pragma integrity_check').fetchall()==[('ok',)],f)
        db.close()
        print(f.relative_to(root),'ok')
    rows=list(csv.DictReader((root/'conversation/timeline.tsv').open(), delimiter='\t'))
    for row in rows:
        page, anchor = row['target'].split('#')
        require(('id="'+anchor+'"') in (root/'conversation'/page).read_text(),row)
    print(len(rows),'message destinations verified')

def graph(key):
    db=sqlite3.connect(':memory:',uri=True)
    db.execute('attach database ? as delta',((root/'obl-unified/unified.sqlite').as_uri()+'?mode=ro',))
    version=json.loads(db.execute("select facts from delta.node where id='unified.base'").fetchone()[0])
    prior=root/'obl-implementation-edition/evidence.sqlite'
    require(digest(prior)==version['digest'],'Unexpected base database')
    db.execute('attach database ? as prior',(prior.as_uri()+'?mode=ro',))
    pins=0
    for kind,raw in db.execute("select kind,facts from delta.node where kind in ('FileVersion','Register')"):
        info=json.loads(raw)
        name=Path(info.get('file',info.get('source')))
        file=root/'sources/spec'/name.parent.name/'text.md' if kind=='Register' else root/'obl-unified'/name
        require(digest(file)==info['digest'],file)
        pins+=1
    print(pins,'original graph file and register pins verified')
    db.executescript("""
    create temp view objects as select * from prior.object union all select * from delta.node;
    create temp view uses as select * from prior.operand union all select * from delta.slot;
    """)
    stats=json.loads((root/'obl-unified/graph_stats.json').read_text())
    amounts=db.execute('select count(*),count(distinct id) from objects').fetchone()
    require(amounts==(stats['objects'],)*2,amounts)
    count=db.execute('select count(*) from uses').fetchone()[0]
    require(count==stats['uses'],count)
    db.executescript('create temp table ids (id text primary key); insert into ids select id from objects;')
    require(not db.execute('select 1 from uses where target not in ids or application not in ids limit 1').fetchone(),'Dangling graph reference')
    print(amounts[0],'distinct objects and',count,'ordered dependencies')
    require(db.execute('select 1 from ids where id=?',(key,)).fetchone(),key)
    print('Direct prerequisites of',key)
    for row in db.execute('select pos,role,target,propagates from uses where application=? order by pos',(key,)):
        print(*row)
    db.executescript('create temp table impact as select target,application from uses where propagates=1; create index incoming on impact(target);')
    print('Review set including the selected object')
    for row in db.execute('''with recursive affected(id) as (
        select ? union select application from impact join affected on target=affected.id)
        select id from affected order by id''',(key,)):
        print(row[0])

if __name__=='__main__':
    verify()
    graph(sys.argv[1] if len(sys.argv)>1 else 'unified.read.flipmask')
