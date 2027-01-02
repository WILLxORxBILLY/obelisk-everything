from audit import *
def load():
    return [json.loads(line) for line in open('evidence/trees.jsonl')]
def profile(tree):
    return [record(tree,i) for i in range(4320)]
if __name__=='__main__':
    rows=[list(map(int,line.split())) for line in open('evidence/tails.log')]
    d=max(r[0] for r in rows)
    tails=[r[1:] for r in rows if r[0]==d]
    plans=load()
    assert len(plans)==len(tails)
    allruns=[]
    for k,tree in enumerate(plans):
        R=profile(tree)
        p,w,h=zip(*R)
        n=[sum(len(x)>=j for x in w) for j in range(1,d+1)]
        assert n==tails[k] and max(map(len,w))<d
        assert len(set(p))==4320 and sum(map(len,p))==49680 and max(map(len,p))==19
        print(chr(65+k),n,sum(n),'read histogram',sorted(Counter(map(len,p)).items()),'joint peak',max(len(a)+len(b) for a,b,c in R))
        allruns.append([[len(x),len(y)] for x,y,z in R])
    save('runs.json',allruns)
