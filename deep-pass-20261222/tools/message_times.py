"""Read the saved session files (.js: turn, role, segment, line, time, text) and write a table that gives the time of each message.
usage: python3 -I message_times.py REPO OUT_TSV"""
import json,glob,os,re,sys,csv,collections
R=sys.argv[1]; B=R+'/7-background/20261222-observatory-context-NOT-AUTHORITATIVE/'
rows=json.load(open(B+'Grand150/start.json'))['rows']; num={x['id']:x['i'] for x in rows}
T={}; txt={}
for d in ('4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions','7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions','7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Pass62/sessions'):
    for p in glob.glob(f'{R}/{d}/*.js'):
        sid=os.path.basename(p)[:-3]; t=open(p,encoding='utf8').read(); i=t.find('('); 
        try: a=json.loads(t[i+1:t.rindex(')')])
        except Exception as e:
            try: a,_=json.JSONDecoder().raw_decode(t[i+1:])
            except Exception: print('cannot read',p); continue
        for m in a:
            if not(isinstance(m,list) and len(m)>=6): continue
            k=(sid,m[2]+1,m[3]); T[k]=(m[1],m[4])
            if m[5] and m[5]!='[metadata only]': txt.setdefault(k,m[5])
w=csv.writer(open(sys.argv[2],'w'),delimiter='\t'); w.writerow(['session','number in Grand150','segment','line','role','time'])
for (s,g,l),(r,t) in sorted(T.items()): w.writerow([s,num.get(s,''),g,l,r,t])
print(len(T),'messages timed in',len({k[0] for k in T}),'sessions;',sum(1 for k in {k[0] for k in T} if k in num),'of them are in Grand150;',len(txt),'have text')
json.dump({f'{num.get(s,s)}.{g}.{l}':x for (s,g,l),x in txt.items()},open(sys.argv[2]+'.text.json','w'))
