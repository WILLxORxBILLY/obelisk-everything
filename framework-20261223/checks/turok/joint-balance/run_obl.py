"""My own evaluator for the eight words, from the rules in the record's DICTIONARY.md (rows 04, 07, 09, 10, 19, 20, 31, 32)."""
import re,sys
def args(s):
    out,d,c=[],0,''
    for ch in s:
        d+=(ch in '([')-(ch in ')]')
        if ch==',' and d==0: out.append(c.strip()); c=''
        else: c+=ch
    return out+[c.strip()]
RESERVED=set("bit braid branch build cancel case change compare compile compose covers decide derive enact encode force line model other perp perp_inf port produce prove read refute reuse reversible switch turn witness word".split())   # obelisk-lang's 32 reserved words
RETIRED=set('action allow apply assume by cap cert cup heat inverse keep least let measure par probe recover return sample seq state superpose tensor type wire'.split())   # tokens obelisk-lang's parser rejects (rust/src/ast.rs)
def run(text,flip=None):
    env={};names=[];rows=[];model='';k=0
    def term(e):
        e=e.strip(); m=re.fullmatch(r'(other|change)\((.*)\)',e)
        if m: a,b=map(term,args(m[2])); return [x^y if m[1]=='other' else x&y for x,y in zip(a,b)]
        return env[e]
    def covers(a):
        W=list(zip(*map(term,args(a[0][1:-1])))) ; q=term(a[1]); n=len(names)
        for i in range(n):
            for j in range(i+1,n):
                if W[i]==W[j] and q[i]!=q[j]: return False,f'collision ({names[i]}, {names[j]})'
        return True,'determined'
    def force(a):
        W=term(a[0]); w=int(a[1]); q=term(a[2]); f=[i for i in range(len(names)) if W[i]==w]
        z=[i for i in f if q[i]==0]; o=[i for i in f if q[i]==1]
        got='infeasible' if not f else 'free' if z and o else 1 if o else 0
        say={'infeasible':'Neither','free':'Both',1:'Is',0:"Isn't"}[got]
        want=a[3].strip('"') if len(a)>3 else None
        ok=(str(got)==want) if want is not None else got==1
        return ok,say+(f' ({names[z[0]]}: no, {names[o[0]]}: yes)' if got=='free' else '')
    for l in text.splitlines():
        l=l.split('#')[0].strip()
        if not l: continue
        m=re.fullmatch(r'model (\w+) \{ case \[(.*)\] \}',l)
        if m:
            model,names,env=m[1],args(m[2]),{}
            bad=[n for n in names if n in RESERVED|RETIRED]
            if bad: raise SystemExit('reserved or retired word used as a case name: '+bad[0])
            continue
        m=re.fullmatch(r'read (\w+)\s*= \[(.*)\]',l)
        if m and m.group(1) in RESERVED|RETIRED: raise SystemExit('reserved or retired word used as a read name: '+m.group(1))
        if m:
            env[m[1]]=[int(x) for x in args(m[2])]; assert len(env[m[1]])==len(names),l
            if flip and flip[0]==model and flip[1]==m[1]: env[m[1]][flip[2]]^=1
            continue
        m=re.fullmatch(r'(prove|refute) (covers|force)\((.*)\)',l); assert m,l
        ok,why={'covers':covers,'force':force}[m[2]](args(m[3])); rows.append((model,l,why,ok==(m[1]=='prove')))
    return rows
t=open(sys.argv[1]).read(); R=run(t)
for r in R: print(f'{r[0]:9s}{"holds" if r[3] else "FAILS":6s} {r[1]:58s} {r[2]}')
print('all hold:',all(r[3] for r in R),len(R))

