from routing import *
def study():
 d=explore()
 for n,b in banks.items():
    for ty in ['sum','deg','all']:
        def obs(s):
            g=decode(s,b)
            if ty=='sum':return grade(s,b)
            if ty=='deg':return tuple(sorted(sum(B(x,y) for y in g)for x in g))
            return canon(g)
        stops={s:obs(s)for s in d}
        part=list(stops.values());seq=[len(set(part))]
        for i in range(6):
            stops={s:(stops[s],*(stops[move(s,w)] for w in program.values()))for s in d}
            x=len(set(stops.values()));seq.append(x)
            if x==48 or x==seq[-2]:break
        print(n,ty,seq)
    for j in range(1,9):
        if j==1: words={'':tuple(grade(s,b)for s in d)}
        sigs=list(words.items())
        for w,a in sigs:
            for g,op in program.items():
                nx=tuple(grade(move(s,op+''.join(program[x]for x in w)),b)for s in d)
                if nx not in words.values():words[g+w]=nx
        if j<=4:print('len',j,len(words))
        if len(words)==48:break
    print('distinct',len(words))
if __name__=='__main__':study()

def walk():
    d,codes,ans=targets()
    for n,b in banks.items():
        pos={s:grade(s,b) for s in d}
        req={'Y':ans['Y'][:48],'point':ans['point'][:48],'all':list(d)}
        for task,lab in req.items():
            choices=[]
            for r in range(8):
                for w in product('hzu',repeat=r):
                    uu=''.join(w)
                    options={}
                    for s,v in zip(d,lab):
                        ls=[pos[s]]
                        for a in w:
                            s=move(s,program[a]);ls.append(pos[s])
                        if options.setdefault(tuple(ls),v)!=v:break
                    else:choices.append((sum(len(program[a])for a in w),uu))
                if choices:
                    print(n,task,r,len(choices),sorted(choices)[:6]);break
if __name__=='__main__':walk()
