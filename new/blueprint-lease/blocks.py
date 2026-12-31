"""Bounded-width alternative. Independent scalar rails, no per-call profile word."""
from controls import *
def main(exe,host):
    with ThreadPoolExecutor(3) as pool:
        rows=list(pool.map(lambda t:matched(host,t,'Block','bits'),workloads()))
    archive('bit-sessions.jsonl',''.join(map(dump,rows)))
    assert sum(len(t['trace']) for t in rows)==1761
    tally=Counter()
    jobs=[]
    for n,h,q in [(6,8,1575),(8,6,186)]:
        m=Bank(n).emit('Block','bits')[1]
        phases=m['phases'];s=6 if n==6 else 4
        for u in [0,1]:
            label='EU'[u]+str(n)+'Block'
            jobs.append(check(exe,(label,Bank(n,frame(n,u)).emit('Block','bits'),[1,u],True)))
        row=phases[-2]
        assert row['ops']=={'change':3*s*n+2*n+1,'other':3*n*(s-1)+n-1}
        for t in phases:
            count=h if t['phase'] in ('setup','close') else q
            for k in ['turns','sites','statements','assigned']:tally[k]+=t[k]*count
            for k,c in t['ops'].items():tally[k]+=c*count
        print(n,'setup',phases[0]['statements'],'per request',sum(t['statements'] for t in phases[1:-1]),'body',row['ops'])
    # Swap role 0 and 4. The frame is legal as an unordered basis but violates the compiled blocks.
    f=axes(8);f[0],f[4]=f[4],f[0]
    jobs.append(check(exe,('CrossBlock',Bank(8,f).emit('Block','bits'),[0,0],True)))
    jobs.append(check(exe,('GeneralAccept',Bank(8,f).emit(),[1,0],True)))
    archive('bit-controls.jsonl',''.join(map(dump,jobs)))
    print('14 scalar-only bit-rail runs matched, 6 independent judgments and their inverses.')
    print('Totals',dict(tally))
if __name__=='__main__':main(*sys.argv[1:3])
