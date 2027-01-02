import json,subprocess,sys,collections
from concurrent.futures import ThreadPoolExecutor
exec(open('proto.py').read().split("pos=collections")[0])
sp=json.load(open('simultaneous-axis-replay.json'))['simultaneous']; jobs=[]
only=[b for b in sp if b['h']==96]
for b in only:
    v=b['final']; t,(A,bb,C,D,e)=setup(b['tag'],v)
    for nm,end in (('N',(A,bb,C)),('P',(C,bb,A))):
        for ex in ((t,e),(t,D),None):
            h=[(A,t),(bb,t),(C,t),(D,t),(D,t)]+([ex] if ex else [])+[(a,t) for a in end]
            for chi in (0,1):
                for mode in (0,1): jobs.append((b['tag'],nm,'E' if ex==(t,e) else 'D' if ex else '-',chi,mode,[x for p in h for x in p],v))
def go(j): return j[:5],subprocess.run(['./restore',j[0],str(j[3]),str(j[4])]+[str(x) for x in j[6]]+[str(x) for x in j[5]],capture_output=True,text=True).stdout.strip()
with ThreadPoolExecutor(4) as ex:
    for k,o in ex.map(go,jobs): print('bank',k[0],'route',k[1],'extra act on',k[2],'squares','-1' if k[3] else '+1',['all nine signed words','grades and the one fact'][k[4]],'back in',o)
