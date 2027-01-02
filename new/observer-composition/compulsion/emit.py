"""Grade-level replay only. Every pinned verdict is individually reversed."""
from roots import *
from contextlib import chdir
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'attachment'))
with chdir("../attachment"):
    from native import Native
def pairs(s):return [tuple(map(int,p)) for p in s.split()]
def cast(word):return [(i,j)for i in word for j in range(8) if i!=j]
def main():
    ledger={}
    for n,g in BANKS.items():
        cuts=['10 20 40'] if n=='E' else ['17 27 50 60 70 27 17','17 20 60 70 50 17','10 20 70 50 60']
        target=tuple(T(normal(g,0),x) for x in g)
        alt='15 51 05 51 52 15 52' if n=='E' else '32 13 31 03 32 31 13'
        end=(g[0],g[0]^g[1],g[0]^g[1]^g[2],*g[3:])
        side=(g[0],g[1],g[2],T(g[0],g[3]),*g[4:])
        for name,word,want in [
          ('Flat',pairs('01 21 02 21 02'),g),
          ('Twist',pairs('01 10')*3,g),('Silent',pairs('03 30')*3,g),
          ('AllTwist',[(i^d,i^(d^1)) for i in range(0,8,2)for _ in range(3)for d in (0,1)],g),
          ('Loop',cast(LOOP),g),('Control',cast(CTRL),g),('Double',cast((0,0)),g),
          ('Inverse',cast(LOOP)+cast(LOOP)[::-1],g),
          ('Birth',pairs('01 12'),end),('Bypass',pairs(alt),end),
          ('Star',pairs('21 12 20 02 23 02 20 12 21'),side),
          ('StarForward',pairs('12 12 21 12 02 02 20 02 23 02 20 12 21'),side),
          *[('Cross'+str(k+3),pairs(z),target)for k,z in enumerate(cuts)]]:
            c=Native(g);s=c.orig;c.note('plant');h=0
            for i,j in word:
                h+=B(c.v[s[i]],c.v[s[j]])
                s=s[:j]+(c.turn(s[i],s[j]),)+s[j+1:]
            c.readout(s,want)
            tag=n+name
            r=ledger[tag]=c.execute(tag,s)|dict(hits=h,misses=len(word)-h)
            print(tag,len(word),h,len(word)-h,r['gradeAlphabet'],r['peak'],r['negative'])
    print(len(ledger),'native programs,',sum(r['negative']for r in ledger.values()),'one-by-one reversals checked')
    save('native.json',ledger)
if __name__=='__main__':main()
