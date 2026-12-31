from aperture import *
def emit(name,records,props):
    cols=list(records[0]);v=[f'model {name} {{ case {len(records)} }}']
    for k in cols:
        raw=[r[k] for r in records];index={x:i for i,x in enumerate(sorted(set(raw)))}
        v.append(f'read {k} = {[index[x] for x in raw]}')
    Path('native',name+'.obl').write_text('\n'.join(v+props)+'\n')
def controls():
    u=read('aperture')
    records=[]
    for a,b,c,d in product([0,1],repeat=4):
        x=[0,0,0,a,b,0,0,0,c,d]
        def ans(k):
            return tuple(sum(w*v for w,v in zip(x,row)) for row in u[k]['rows'])
        records.append(dict(past=tuple(x),last=ans('last'),rim=ans('rim'),fresh=ans('cut'),
                            profile=ans('menu'),extra=b,early=a,left=c,right=d))
    emit('Lens',records,['prove covers(last,rim)','refute covers(last,fresh)',
           'prove covers([last,extra],profile)','refute covers([left,right],rim)',
           'refute covers([early,right],rim)','refute covers([early,left],rim)',
           'prove covers([early,left,right],rim)','refute covers(last,past)'])
    rows=[]
    for t,actual in product(range(9),[0,1]):
        rows.append(dict(age=t,phase=t%4,blank=int(t%4==0),start=int(t==0),
                         packet=1,receipt=actual,required=actual*(1+t%4)))
    emit('Bind',rows,['prove covers(phase,blank)','refute covers(phase,start)',
           'refute covers([phase,packet],required)','prove covers([phase,receipt],required)',
           'refute covers([age,packet],required)','refute covers(receipt,required)'])
    cube=read('cube')
    Path('data/mass.txt').write_text(''.join(' '.join(map(str,[v]+w))+'\n' for v,w in zip(cube['base'],cube['axes'])))
if __name__=='__main__':controls()
