"""Some saved session files (.js) exist in up to three copies, and some copies hold only metadata.
Earlier steps cited the first copy that existed. This script cites, for each quote, a copy whose own text holds it.
It also rewrites the extracted-text index so that each copy maps only to its own text.
usage: python3 -I fix_js_paths.py REPO SCRATCH CLAIM_FILES...   (writes SCRATCH/js-path-fixes.csv and SCRATCH/alt.tsv)"""
import json,glob,os,re,sys,csv,collections
R,S=sys.argv[1:3]; files=sys.argv[3:]
D=('4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions','7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Pass62/sessions','7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions')
ws=lambda t: re.sub(r'\s+',' ',t).strip()
own={}; os.makedirs(S+'/jsown',exist_ok=True)
for d in D:
    for p in sorted(glob.glob(f'{R}/{d}/*.js')):
        lab=os.path.relpath(p,R); t=open(p,encoding='utf8').read(); i=t.find('(')
        try: a=json.loads(t[i+1:t.rindex(')')])
        except Exception:
            try: a,_=json.JSONDecoder().raw_decode(t[i+1:])
            except Exception: continue
        parts=[m[5] for m in a if isinstance(m,list) and len(m)>=6 and m[5] and m[5]!='[metadata only]']
        q=f'{S}/jsown/{len(own)}.txt'; open(q,'w').write('\n\n'.join(parts)); own[lab]=q
text={k:ws(open(v,encoding='utf8').read()) for k,v in own.items()}
bysid=collections.defaultdict(list)
for k in own: bysid[os.path.basename(k)].append(k)
log=csv.writer(open(S+'/js-path-fixes.csv','w')); log.writerow(['claim_file','id','old_file','new_file','result'])
tot=collections.Counter()
for cf in files:
    out=[]; changed=0
    for l in open(cf,encoding='utf8'):
        if not l.strip(): continue
        try: e=json.loads(l)
        except Exception: out.append(l.rstrip('\n')); continue
        f=e.get('file','')
        if f.endswith('.js') and f in own:
            qq=ws(e.get('quote',''))
            if qq and qq not in text[f]:
                hit=[k for k in bysid[os.path.basename(f)] if qq in text[k]]
                if hit: log.writerow([cf,e.get('id'),f,hit[0],'moved']); e['file']=hit[0]; changed+=1; tot['moved']+=1
                else: log.writerow([cf,e.get('id'),f,'','not found in any copy']); tot['not found']+=1
            else: tot['already right']+=1
        out.append(json.dumps(e,ensure_ascii=False))
    if changed: open(cf,'w',encoding='utf8').write('\n'.join(out)+'\n')
alt=[r for r in csv.reader(open(S+'/alt.tsv'),delimiter='\t')]
keep=[r for r in alt if not (len(r)>=2 and r[0].endswith('.js') and r[0] in own)]
with open(S+'/alt.tsv','w') as w:
    for r in keep: w.write('\t'.join(r)+'\n')
    for k,v in own.items(): w.write(f'{k}\t{v}\n')
print(dict(tot),'; copies read:',len(own),'; copies with no text:',sum(1 for k in text if not text[k]))
