"""Discover historical carriers by path, line and member. No material in an archive is executed."""
import csv,io,sys,json,re,tarfile,zipfile,hashlib,tempfile
from pathlib import Path
from collections import Counter,defaultdict
from subprocess import check_output,run
if not __debug__:raise RuntimeError("enable assertions")
here=Path(__file__).resolve().parent
pin='d92abba426b55635cc47e15e88d22c280556e9bf'
old='243185caaf5a09a96cb0eba3c5782907bdcf5c40'
reg='20261222-repo-obelisk-research-20261220/obelisk-audit522/'
def git(*args):return check_output(['git',*args])
def read(p):return git('show',pin+':'+p)
def table(b):return list(csv.DictReader(io.StringIO(b.decode('utf-8-sig'))))
def digest(b):return hashlib.sha256(b).hexdigest()
def output(name,columns,rows):
    with open(here/name,'w',encoding='utf-8',newline='') as fh:
        w=csv.writer(fh,delimiter='\t',lineterminator='\n');w.writerow(columns);w.writerows(rows)
files={v.split('\t',1)[1]:v.split('\t')[0].split()[-1] for v in git('ls-tree','--full-tree','-rz',pin).decode().rstrip('\0').split('\0')}
items=table(read('inventory-20261222/items.csv'))
index=table(read('recovery-20261228/archive-index/INDEX.csv'))
add=json.loads(read('recovery-20261228/archive-index/DEC28-ADDITIONS.json'))
receipts=json.loads(read('recovery-20261228/LIBRARY-BYTE-RECEIPTS.json'))
moves=table(read('inventory-20261222/where-things-moved.csv'))
print('Consolidated tree',len(files),'paths',len(set(files.values())),'Git objects')
print('Dec 22 units',len(items),'moves',len(moves),'newest month',sorted(Counter(x['newest date'][:7] for x in items).items()))
print('Dec 27 index rows',len(index),'Dec 28 additions',len(add),'December byte receipts',len(receipts))
checks={}
for r in receipts:
    pieces=['recovery-20261228/'+p for p in r['paths']]
    data=b''.join(read(p) for p in pieces)
    assert digest(data)==r['sha256'] and len(data)==r['size']
    if r['name'].endswith('.zip'):checks['recovery-20261228/recent-archives/'+r['name']]=r['sha256']
print('All recovery receipts recombined and matched',sum(r['size'] for r in receipts),'bytes')
prefix=Counter()
for p in files:
    parts=p.split('/')
    for n in range(1,len(parts)+1):prefix['/'.join(parts[:n])]+=1
def locate(item):
    p=item['now at'].removesuffix('/(loose files)').rstrip('/')
    return prefix[p]+prefix[p+'.parts']
print('Item rows with direct file/tree or split path',sum(bool(locate(x)) for x in items))
print('Items without direct match, zero-based',[i for i,x in enumerate(items) if not locate(x)][:50])
output('calendar.tsv',['month_or_day','date_basis','units','units_with_path'],[(date,basis,len(g),sum(bool(locate(x)) for x in g)) for date,basis in sorted(set((x['newest date'],x['where the date comes from']) for x in items)) for g in [[x for x in items if x['newest date']==date and x['where the date comes from']==basis]]])
R=table(git('show',old+':'+reg+'register.csv'))
M=table(git('show',old+':'+reg+'Matrix.csv'))
hist=json.loads((here.parents[1]/'history/checkpoint.json').read_text())
assert len(R)==39923 and len(set((x['collection'],x['id']) for x in R))==39923
assert all(R[x['register_index']]['statement']==x['statement'] for x in hist['selected'])
assert len(M)==64 and all(hist['programs'][x['code']]['formulation']==x['formulation'] for x in M)
print('Selected statements and ranked formulations',len(hist['selected']),len(M),'matched')
mirror='4-outside-problems/20261222-repo-obelisk-research-20261220/sources/'
def direct(p):
    for a,b in [('/Users/will/','local/'),('/Users/will/','supplement/'),('/Volumes/Mini-Dump/','recovered/')]:
        if p.startswith(a) and mirror+b+p[len(a):] in files:return mirror+b+p[len(a):]
    return None
names=defaultdict(set)
sourceids=defaultdict(list)
for i,row in enumerate(R):
    p=row['source']
    sourceids[p].append(i)
    names[p.split('/')[-1]].add(p)
found=defaultdict(list)
def addname(p,tag):
    leaf=p.split('/')[-1]
    for q in names.get(leaf,()):
        a,b=p.split('/')[::-1],q.split('/')[::-1]
        k=0
        for x,y in zip(a,b):
            if x!=y:break
            k+=1
        if k>=2:found[q].append((k,tag))
for p in files:addname(p,p)
formal=Counter()
for c in ('WALL','PROVED-archive'):
    subset=[r for r in R if r['collection']==c]
    path=direct(subset[0]['source'])
    lines=read(path).decode('utf-8-sig').splitlines()
    for x in subset:
        assert path==direct(x['source'])
        i=int(x['line'])-1
        if not 0<=i<len(lines):formal[c,'out of range']+=1
        elif x['title'] in lines[i]:
            j=i+3
            while j<len(lines) and lines[j].strip()!='```' and j<i+1000:j+=1
            assert j<min(len(lines),i+1000) and ' '.join(x['statement'].split())==' '.join(' '.join(lines[i+3:j]).split())
            formal[c,'title and whitespace-normalized statement']+=1
        else:formal[c,'title differs']+=1
print('Line checks',sorted(formal.items()))
ext=re.compile(r'\.(zip|tar|tgz|tar\.(?:gz|bz2|xz))$',re.I)
groups=defaultdict(list)
for p in files:
    if ext.search(p): groups[p].append(p)
    if '.zip.parts/' in p and not p.endswith('/SHA256'):groups[p.split('.parts/')[0]].append(p)
counts=Counter();issues=[]
internal=Counter()
def parse(path,handle,depth=0):
    counts['opened']+=1
    if depth:counts['nested']+=1
    seen=hashlib.sha256(); total=0; number=0
    def register(p,n,load):
        nonlocal total,number
        total+=n;number+=1
        seen.update(json.dumps([p,n],ensure_ascii=False).encode()+b'\n')
        addname(p,path+'!'+p)
        if not depth:
            internal[path+'!'+p.split('/')[0]]+=1
        if ext.search(p):
            if n>268435456 or depth>=6:
                issues.append((path+'!'+p,'size or depth limit'));return
            try:parse(path+'!'+p,io.BytesIO(load()),depth+1)
            except (zipfile.BadZipFile,tarfile.ReadError,EOFError,RuntimeError) as e:issues.append((path+'!'+p,type(e).__name__))
    if path.lower().endswith('.zip'):
        with zipfile.ZipFile(handle) as z:
            for f in z.infolist():
                if not f.is_dir():register(f.filename,f.file_size,lambda:z.read(f))
    else:
        with tarfile.open(fileobj=handle,mode='r:*') as z:
            for f in z:
                if f.isfile():register(f.name,f.size,lambda:z.extractfile(f).read())
    counts['member instances']+=number
    counts['successes']+=1
    return number,total,seen.hexdigest()
manifest=[]
for p,pieces in sorted(groups.items()):
    h=hashlib.sha256()
    with tempfile.TemporaryFile() as stream:
        for part in sorted(pieces):
            run(['git','cat-file','blob',files[part]],check=True,stdout=stream)
        size=stream.tell();stream.seek(0)
        for chunk in iter(lambda:stream.read(1048576),b''):h.update(chunk)
        sha=h.hexdigest()
        if len(pieces)>1:
            expected=checks[p] if p in checks else read(p+'.parts/SHA256').decode().split()[0]
            assert expected==sha
        stream.seek(0)
        before=counts.copy()
        n,t,s=parse(p,stream)
        manifest.append((p,len(pieces),size,sha,n,t,s,counts['nested']-before['nested'],counts['member instances']-before['member instances']))
print('Container paths',len(groups),'split',sum(len(ps)>1 for ps in groups.values()),'counts',sorted(counts.items()))
print('Unread nested archives',len(issues))
print('Units inside ZIPs, row number and members',[(i,internal[x['now at']]) for i,x in enumerate(items) if not locate(x) and '!' in x['now at']])
for i in [18,36]:
    p=items[i]['was at'].removesuffix('/(loose files)')+'/'
    mapped=[m['now at'] for m in moves if m['was at'].startswith(p) and (i==36 or '/' not in m['was at'][len(p):])]
    print('Distributed row',i,'mapped prefixes',len(mapped),'with paths',sum(bool(prefix[k]+prefix[k+'.parts']) for k in mapped))
for p,reason in issues:print(reason,p)
output('containers.tsv',['path_or_stem','pieces','bytes','sha256','direct_members','direct_unpacked_bytes','sha256_ordered_name_size_lines','nested_attempts','members_recursive'],manifest)
def match(p):
    q=direct(p)
    if q:return 'mirror',[q]
    locations=found.get(p,[])
    if not locations:return 'unlocated',[]
    k=max(x for x,t in locations)
    opts=[t for x,t in locations if x==k]
    return ('suffix_unique' if len(opts)==1 else 'suffix_tied'),opts
catalog={p:match(p) for p in sourceids}
def tally(bank):
    C=Counter(catalog[x['source']][0] for x in bank)
    return [len(bank)]+[C[t] for t in ('mirror','suffix_unique','suffix_tied','unlocated')]
print('Source strings',len(sourceids),sorted(Counter(q for q,v in catalog.values()).items()))
print('All rows total, mirror, unique suffix, tied suffix, unlocated',tally(R))
print('Selected',tally([R[x['register_index']] for x in hist['selected']]))
bygroup=defaultdict(list)
for x in R:bygroup[x['collection']].append(x)
output('collections.tsv',['collection','records','mirror','unique_suffix','tied_suffix','unlocated'],[[key]+tally(g) for key,g in sorted(bygroup.items())])
print('Collections',len(bygroup))
print('Unlocated selected rows',[(x['collection'],x['id'],x['register_index']) for x in hist['selected'] if catalog[R[x['register_index']]['source']][0]=='unlocated'])
if '--lookup' in sys.argv:
    for n in sys.argv[sys.argv.index('--lookup')+1:]:
        x=R[int(n)]
        print(n,x['collection'],x['id'],x['title'],x['line'],catalog[x['source']])
