import csv,sys,collections,re
S,O=sys.argv[1:]; sys.path.insert(0,S+'/scripts')
from topics import topic
csv.field_size_limit(10**9)
rows=list(csv.DictReader(open(S+'/all.tsv'),delimiter='\t'))
COMMIT={'obl-foundations':'2026-12-20','oblsk':'2026-12-18','v7-ship':'2026-12-17','palomar':'2026-12-17','v6':'2026-12-15','v4':'2026-12-11','v5':'2026-12-05','v3':'2026-12-05','quantum':'2026-11-24','theory':'2026-11-18','meridian':'2026-11-07','oblsk3d':'2026-10-31','public':'2026-10-29','Obelisk_real':'2026-10-29','research-20261220':'2026-12-20'}
def commit(t):
    if '-repo-' not in t: return None
    for k in sorted(COMMIT,key=len,reverse=True):
        if k in t: return COMMIT[k]
zd=collections.defaultdict(list)
for r in rows:
    if r['container'] and '!' not in r['container'] and r['member_date'][:4]=='2026': zd[r['container']].append(r['member_date'])
dup=dict(l.rstrip('\n').split('\t')[1:3] for l in open(S+'/errors.txt') if l.startswith('DUPARCHIVE'))
units=list(csv.DictReader(open(S+'/units.csv')))
size={r['path']:r['size'] for r in rows if not r['container']}
mem=collections.defaultdict(list)
for r in rows: 
    if r['container']: mem[r['container']].append(r)
bycont={u['unit']:u for u in units}
have=set(bycont)
out=[]
for u in units:
    if u['unit'].endswith('.csv') or re.search(r'zip!(INDEX|README)',u['unit']): continue
    t=u['unit'].split('/')[0]; c=commit(t); last=u['latest_date_written_inside']; basis='date written inside'
    if last=='unknown':
        z=zd.get(u['unit'].split('!')[0]) if '!' not in u['unit'] else None
        if z and not c: last,basis=max(z),'date stored in the zip'
        elif c: last,basis=c,'no date inside; this is the repo\'s last change'
        else: basis='unknown'
    elif c and last>c: last,basis=c,'repo\'s last change'
    if '!' not in u['unit'] and u['unit'] in zd and last>max(zd[u['unit']]): last,basis=max(zd[u['unit']]),'date stored in the zip'
    if '/obelisk-v6-wt/' in u['unit'] and 'drive-obelisk' in t and (last>'2026-12-14' or last=='unknown'): last,basis='2026-12-14','no later than its upload to Drive'
    mixed=basis.startswith('no date inside') and any(k in t for k in ('repo-obelisk-v3','repo-obelisk-v4','repo-obelisk-v5'))
    basis=basis.replace("no date inside; this is the repo's last change","no later than the repo's last change (no date inside)")
    f,n=int(u['distinct_files']),int(u['not_found_anywhere_else'])
    out.append([u['unit'],topic(u['unit'],u['title']),u['title'],last,basis,('unknown' if last=='unknown' or mixed else 'yes' if last>='2026-11-26' else 'no'),u['earliest_date_written_inside'],u['files'],u['megabytes'],f,n,u['best_overlap'],u['overlap_files'],''])
for d,o in dup.items():
    if '!' in d or '.gz' in d: continue
    m=mem[o]
    ds=[r['member_date'] for r in m if r['member_date'][:4]=='2026']
    out.append([d,topic(d),'',max(ds) if ds else 'unknown','date stored in the zip' if ds else 'unknown','yes' if ds and max(ds)>='2026-11-26' else 'unknown','unknown',len(m),round(int(size[d])/1e6,2),len({r['sha256'] for r in m}),0,o,'all','identical zip'])
out.sort()
H='item,topic (rough),title of main document,newest date,where the date comes from,on or after Nov 26,oldest date written inside,files,megabytes,different files,files found nowhere else,most overlap with,files shared with it,note'.split(',')
w=csv.writer(open(O+'/items.csv','w',newline=''),lineterminator='\n'); w.writerow(H); w.writerows(out)
g=collections.defaultdict(list)
for r in rows:
    if not r['container'] and int(r['size']): g[r['sha256']].append(r)
w=csv.writer(open(O+'/exact-duplicates.csv','w',newline=''),lineterminator='\n'); w.writerow(['group','bytes','file'])
i=0
for v in sorted((v for v in g.values() if len(v)>1),key=lambda v:-int(v[0]['size'])*(len(v)-1)):
    i+=1
    for r in v: w.writerow([i,r['size'],r['path']])
print(len(out),i)
T=collections.defaultdict(lambda:[0,0,0,collections.Counter()])
for r in out: x=T[r[1]]; x[0]+=1; x[1]+=int(r[7]); x[3][r[5]]+=1
for k,v in sorted(T.items(),key=lambda x:-x[1][0]): print(k,v[0],v[1],dict(v[3]))
print(collections.Counter(r[4] for r in out))
print([r[0] for r in out if r[1].startswith('Not')][:80])
W=[r for r in out if 'research-20261220/sources/worktree/' in r[0]]; print('studies',len(W),collections.Counter(r[1] for r in W))
