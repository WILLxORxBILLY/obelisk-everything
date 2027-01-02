"""Save my steps from the working tree, move to the newest branch, put them back. Usage: land.py save|put 'step,step' 'Lean names' 'obl names'"""
import re,sys,os,shutil,subprocess,json
S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/keep/'; F='/home/user/obelisk-everything/framework-20261223/'
mode=sys.argv[1]; steps=[int(x) for x in sys.argv[2].split(',')]; lean=sys.argv[3].split(); obl=sys.argv[4].split()
rd=lambda p:open(p,encoding='utf8').read()
def wr(p,t): open(p,'w',encoding='utf8').write(t)
def cut(c,n):
    i=c.index(f'- **{n}. '); m=re.search(r'\n+(?=- \*\*\d\d\. |\*\*How this fits)',c[i:]); return c[i:i+m.start()]
if mode=='save':
    shutil.rmtree(S,ignore_errors=True); os.makedirs(S+'files'); c=rd(F+'CHAIN.md')
    for n in steps: wr(S+f'{n}.txt',cut(c,n))
    tag=tuple(f'step-{n}\t' for n in steps); wr(S+'rows','\n'.join(l for l in rd(F+'STATUS.tsv').split('\n') if l.startswith(tag))+'\n')
    wr(S+'readme','\n'.join(l for l in rd(F+'checks/obl/README.md').split('\n') if any(l.startswith(f'| `{o}') for o in obl)))
    for l in lean:
        for e in('.lean','.log'): shutil.copy(F+'checks/'+l+e,S+'files/')
    for o in obl: shutil.copy(F+f'checks/obl/{o}.obl',S+'files/'); shutil.copy(F+f'checks/obl/receipts/{o}.json',S+'files/')
    print('saved',sorted(os.listdir(S+'files')),[len(rd(S+f'{n}.txt')) for n in steps])
else:
    h=rd(F+'CHAIN.md'); H=h
    for n in steps:
        assert f'- **{n}. ' not in h,n
        later=[int(x) for x in re.findall(r'^- \*\*(\d\d)\. ',h,re.M) if int(x)>n]
        if later: i=h.index(f'- **{min(later)}. ')
        else: i=h.index('**How this fits steps')
        h=h[:i]+('' if h[:i].endswith('\n\n') else '\n')+rd(S+f'{n}.txt')+'\n\n'+h[i:]
    wr(F+'CHAIN.md',h); it=iter(h.split('\n')); print('branch lines missing:',len([l for l in H.split('\n') if not any(l==x for x in it)]),re.findall(r'^- \*\*(\d\d)\. ',h,re.M)[-9:])
    wr(F+'STATUS.tsv',rd(F+'STATUS.tsv').rstrip('\n')+'\n'+rd(S+'rows'))
    r=rd(F+'tools/run_all.sh'); assert not any(l in r.split() for l in lean); m=re.search(r'\bWhichPlaces\b',r); wr(F+'tools/run_all.sh',r[:m.end()]+' '+' '.join(lean)+r[m.end():])
    L=rd(F+'checks/obl/README.md').split('\n'); t=rd(S+'readme').rstrip('\n')
    if t: k=max(n for n,l in enumerate(L) if re.match(r'\| `\d',l)); L[k+1:k+1]=t.split('\n'); wr(F+'checks/obl/README.md','\n'.join(L))
    for f in os.listdir(S+'files'):
        d='checks/' if f.endswith(('.lean','.log')) else 'checks/obl/receipts/' if f.endswith('.json') else 'checks/obl/'; assert not os.path.exists(F+d+f),f; shutil.copy(S+'files/'+f,F+d+f)
