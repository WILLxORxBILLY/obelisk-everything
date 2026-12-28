"""Give each quote in claims/WRITE-UP.jsonl its message key and, where the saved session files have one, its time.
Run after writeup_quotes.py. usage: python3 -I writeup_dates.py SCRATCH   (run from the repo folder)"""
import json,csv,re,sys
S=sys.argv[1]; O='7-background/20261222-observatory-context-NOT-AUTHORITATIVE/'
G=(O+'Grand150/src/',O+'GrandRead/history/')
M='1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md'
import itertools
mt={m.group(3):f'{m.group(1)} {m.group(2)} UTC' for m in re.finditer(r'\*\*(?:Request|Answer) · (\d{4}-\d\d-\d\d) (\d\d:\d\d):\d\d UTC · (\d+)\*\*',open(M,encoding='utf8').read())}  # main.md message times, read from that file
tm={f"{r['number in Grand150']}.{r['segment']}.{r['line']}":r['time'] for r in csv.DictReader(open(S+'/message-times.tsv'),delimiter='\t')}
p='deep-pass-20261222/claims/WRITE-UP.jsonl'; out=[]; ML=open(M,encoding='utf8').read().split('\n')
for l in open(p):
    e=json.loads(l); key=None
    if e['file'].startswith(G):
        L=open(e['file'],encoding='utf8').read().split('\n')
        for i in range(int(e['line'])-1,-1,-1):
            m=re.match(r'^(\d+) (\S+) ([A-Z]) ',L[i])
            if m: key=m[2]; break
    elif e['file']==M:
        for i in range(int(e['line'])-1,-1,-1):
            m=re.search(r'id="message-(\d+)"',ML[i])
            if m: e['message']='main.md message '+m[1]; e['date']=mt.get(m[1],e['date']); break
    elif re.match(r'^\d+\.\d+\.\d+$',str(e['line'])): key=e['line']
    if key:
        e['message']=key
        if key in tm: e['date']=tm[key][:16].replace('T',' ')+' UTC'
    out.append(e)
open(p,'w').write(''.join(json.dumps(e,ensure_ascii=False)+'\n' for e in out))
