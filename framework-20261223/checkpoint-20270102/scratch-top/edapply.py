import re,sys
def apply(orig,script):
    L=orig.split('\n')[:-1] if orig.endswith('\n') else orig.split('\n')
    S=script.split('\n'); i=0
    while i<len(S):
        c=S[i]; i+=1
        if not c: continue
        m=re.fullmatch(r'(\d+)(?:,(\d+))?([acd])',c)
        if not m: raise SystemExit('bad cmd '+repr(c))
        a=int(m.group(1)); b=int(m.group(2) or a); op=m.group(3); new=[]
        if op in 'ac':
            while S[i]!='.': new.append(S[i]); i+=1
            i+=1
        if op=='a': L[a:a]=new
        elif op=='c': L[a-1:b]=new
        else: del L[a-1:b]
    return '\n'.join(L)+'\n'
o,sc,out=sys.argv[1:4]
open(out,'w').write(apply(open(o).read(),open(sc).read()))
