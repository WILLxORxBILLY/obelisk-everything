import sys, os, hashlib, re, collections
S, W, out = sys.argv[1], sys.argv[2], sys.argv[3]
ZIPS = ['CONTINUATION_ARCHIVE_TURNS_49_62','THREAD_ARCHIVE','INVESTIGATOR_ARCHIVE']
members = {}
for z in ZIPS:
    members[z] = [l.rstrip('\n').split('\t') for l in open(f'{S}/x/{z}.members.tsv')]
# committed
known = collections.defaultdict(list)   # sha -> list of (where, path)
for d in ['founding-archive-20261114','founding-archive-continuation-20261114']:
    base = f'{W}/research/handoffs/{d}'
    for root,_,fs in os.walk(base):
        for f in fs:
            p=os.path.join(root,f)
            h=hashlib.sha256(open(p,'rb').read()).hexdigest()
            known[h].append(('committed:'+d, os.path.relpath(p,base)))
    prov=open(base+'/PROVENANCE.md').read()
    # lines: sha size path  (not committed list) and original table
    for m in re.finditer(r'^([0-9a-f]{64})\s+(\d+)\s+(\S+)$', prov, re.M):
        known[m.group(1)].append(('listed-not-committed:'+d, m.group(3)))
    for m in re.finditer(r'^([0-9a-f]{64})\s+(\d+)\s+([0-9a-f]{64})\s+(\d+)\s+(\d+)\s+(\S+)$', prov, re.M):
        known[m.group(1)].append(('redacted-original:'+d, m.group(6)))
# basenames (path without top folder) of committed
def tail(p): return p.split('/',1)[1] if '/' in p else p
known_paths = collections.defaultdict(list)
for h,l in known.items():
    for w,p in l: known_paths[tail(p)].append((w,h))
# cross-zip index
byhash = collections.defaultdict(list)
for z in ZIPS:
    for h,n,p in members[z]: byhash[h].append((z,p))
rows=[]; summary=collections.Counter(); sumbytes=collections.Counter()
for z in ZIPS:
    for h,n,p in members[z]:
        prior = known.get(h,[])
        others = [f'{oz}:{op}' for oz,op in byhash[h] if (oz,op)!=(z,p)]
        samepath = [f'{w}' for w,hh in known_paths.get(tail(p),[]) if hh!=h]
        if prior: status='duplicate-of-held'
        elif any(o.split(':')[0]!=z and ZIPS.index(o.split(':')[0])<ZIPS.index(z) for o in others): status='duplicate-of-earlier-zip-in-this-intake'
        elif any(oz==z and members[z].index([hh,nn,op])<members[z].index([h,n,p]) for oz,op in byhash[h] for hh,nn,_ in [next(m for m in members[oz] if m[2]==op)] if (oz,op)!=(z,p)): status='duplicate-within-zip'
        else: status='new'
        cap=lambda xs: ';'.join(xs[:3])+(f';(+{len(xs)-3} more)' if len(xs)>3 else '')
        rows.append([z,p,n,h,status,cap([f'{w}:{pp}' for w,pp in prior]),cap(others),cap(sorted(set(samepath)))])
        summary[(z,status)]+=1; sumbytes[(z,status)]+=int(n)
with open(out,'w') as f:
    f.write('zip\tmember\tbytes\tsha256\tstatus\tsame_sha_already_held\tsame_sha_in_other_members_of_this_intake\tsame_path_held_with_different_sha\n')
    for r in rows: f.write('\t'.join(r)+'\n')
for k in sorted(summary): print(k, summary[k], sumbytes[k])
