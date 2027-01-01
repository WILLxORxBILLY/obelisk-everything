"""Measure a count without naming any edge at the receiver. Search all fixed words."""
from routing import *
def census():
    data={}
    d,codes,ans=targets()
    for n,b in banks.items():
        count=bytes(grade(s,b) for s in codes).ljust(256)
        for tag,menu,num,limit in [('macro',program,48,6),('turn',{a:a for a in ops},54,8)]:
            idx=bytes(range(num))
            trans={a:bytes(codes.index(move(s,w))for s in codes).ljust(256) for a,w in menu.items()}
            def test(seq,mode):
                if mode is ans["frame"]:return len(set(zip(*seq)))==num
                observations=list(zip(*seq))
                table={}
                for obs,lab in zip(observations,mode):
                    if table.setdefault(obs,lab)!=lab:return False
                return True
            for target in ("Y","point","frame"):
                key=n+tag+target
                options=[]
                def dfs(w,states,seq,depth):
                    if not depth:
                        if test(seq,ans[target]):options.append((sum(len(menu[a])for a in w),w))
                        return
                    for a,perm in trans.items():
                        nex=states.translate(perm)
                        dfs(w+a,nex,seq+[nex.translate(count)],depth-1)
                for dep in range(limit+1):
                    dfs('',idx,[idx.translate(count)],dep)
                    if options:break
                if options:
                    cost,w=min(options)
                    print(key,dep,cost,w,flush=True)
                    data[key]=[dep,cost,w]
                else:print(key,'no through',limit)
    return data
if __name__=='__main__':census()
