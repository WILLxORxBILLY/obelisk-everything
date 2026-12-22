import csv,sys,re,os,collections
from concurrent.futures import ProcessPoolExecutor
csv.field_size_limit(10**9)
SC=os.path.dirname(os.path.abspath(sys.argv[1]))
pat=re.compile(rb'(?<!\d)2026([-_]?)(0[89]|1[0-2])\1([0-2]\d|3[01])(?!\d)')
p2=re.compile(rb'(?<!\d)(\d{1,2}) (Sep\w*|Oct\w*|Nov\w*|Dec\w*),? 2026|(Sep\w*|Oct\w*|Nov\w*|Dec\w*) (\d{1,2}),? 2026')
M={b'Sep':9,b'Oct':10,b'Nov':11,b'Dec':12}
T=('.md','.txt','.tex','.lean','.json','.csv','.tsv','.jsonl','.html','.py','.obl','.log','.rs')
def scan(a):
    disk,rel,z=a; b=rel.split('/',1)[-1].replace('20261222-','').encode() if not rel.startswith('!') else rel.encode()
    if rel.lower().endswith(T) and z<4e6:
        with open(disk,'rb') as f: b+=b'\n'+f.read()
    s={(int(m[2]),int(m[3])) for m in pat.finditer(b)}
    for m in p2.finditer(b): s.add((M[m[2][:3]],int(m[1])) if m[1] else (M[m[3][:3]],int(m[4])))
    s={d for d in s if (8,1)<=d<=(12,22) and d[1]>0}
    return (min(s),max(s)) if s else None
def unit(p,cont):
    q=(cont.split('!')[0]+'!'+p) if cont else p
    a=q.split('/'); t=a[0]
    if cont:
        c=cont.split('!')[0]
        if 'recovery-MASTER' in c or 'new-in-1.69GB' in c:
            return c+'!'+(cont.split('!')[1] if '!' in cont else p).split('/')[0]
        return c if c.lower().endswith(('.zip','.tar','.tgz','.tar.gz')) else None
    if len(a)==1: return None
    if t.endswith('obelisk-theory') and a[1]=='archive' and len(a)>3: return '/'.join(a[:3])
    if t.endswith('research-20261220') and a[1]=='sources' and len(a)>4: return '/'.join(a[:4])
    if t.endswith('drive-obelisk') and a[1]=='obelisk-v6-wt' and len(a)>3: return '/'.join(a[:3])
    if t.endswith('this-mac') and len(a)>4 and a[2]=='notes': return '/'.join(a[:4])
    if t.endswith('this-mac') and len(a)>3: return '/'.join(a[:3])
    if t.endswith('obelisk-theory') and a[1] in('research','origin','records') and len(a)>4: return '/'.join(a[:3])
    if t.endswith('exports-obelisk-parts'): return '/'.join(a[:2])
    if a[-1].endswith('.zip') and len(a)<=3: return None
    return '/'.join(a[:2]) if len(a)>2 else t+'/(loose files)'
if __name__=='__main__':
    rows=list(csv.DictReader(open(sys.argv[1]),delimiter='\t'))
    loc=collections.defaultdict(set); U=collections.defaultdict(list)
    for r in rows:
        u=unit(r['path'],r['container'])
        if u and int(r['size']) and '__MACOSX' not in r['path'] and not r['path'].endswith('.DS_Store'): U[u].append(r); loc[r['sha256']].add(u)
    # files inside a duplicate archive are attributed to first copy
    ur={}
    for u in U:
        for r in U[u]: ur[r['sha256']]=(r['disk'],(r['path'] if not r['container'] else 'x/'+r['path']),int(r['size']))
    ks=list(ur)
    with ProcessPoolExecutor(4) as ex: D=dict(zip(ks,ex.map(scan,ur.values(),chunksize=100)))
    w=csv.writer(sys.stdout,lineterminator='\n')
    w.writerow('unit files megabytes earliest_date_written_inside latest_date_written_inside files_with_a_date distinct_files not_found_anywhere_else best_overlap overlap_files title'.split())
    F=lambda d:'2026-%02d-%02d'%d
    for u in sorted(U):
        R=U[u]; S={r['sha256'] for r in R}; ds=[D[s] for s in S if D[s]]
        oc=collections.Counter(x for s in S for x in loc[s] if x!=u); b=oc.most_common(1)
        title=''
        c=sorted((r for r in R if r['path'].lower().endswith('.md')),key=lambda r:(r['path'].count('/'),not re.search('readme|start|report|result|index',r['path'].lower()),r['path']))
        for r in c[:4]:
            for l in open(r['disk'],encoding='utf-8',errors='replace').read(6000).splitlines():
                if re.match(r'#{1,3} \S',l): title=re.sub(r'[\[\]*`#]','',l).strip()[:140]; break
            if title: break
        w.writerow([u,len(R),round(sum(int(r['size']) for r in R)/1e6,2),F(min(d[0] for d in ds)) if ds else 'unknown',F(max(d[1] for d in ds)) if ds else 'unknown',len(ds),len(S),sum(loc[s]=={u} for s in S),b[0][0] if b else '',b[0][1] if b else '',title])
