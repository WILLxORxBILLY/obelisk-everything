"""Native profile continuation from a paid one-slot response. No assertion of its custody."""
from verify import *
def emit(t,w,present):
    g=Machine(t,w,'terminal')
    g.chart();g.install();g.encode();g.witness()
    for k,l in enumerate(w[:4]+'E',1):g.contact(k,ord(l)-65)
    r,s,e=g.axes[3],g.axes[2],g.axes[4]
    put=g.let
    # Boolean alphabet 0,D. "delivered" is the fixture's only external response parameter.
    put('blank',f'other({r},{r})')
    put('delivered',r if present else 'blank')
    put('converter',f'other({r},{s})')
    put('response',f'other(raw5,target4)')
    put('miss',f'other({r},turn(other({r},{e}),response))')
    def conjunction(n,a,b):
        put(n+'side',f'turn(converter,{b})')
        return put(n,f'other({n}side,turn({a},{n}side))')
    conjunction('commit','delivered','miss')
    put('pending',f'other({r},commit)')
    conjunction('again','pending','commit')
    put('enabled',cmp('commit',s))
    put('second',cmp('again',s))
    target='target5';u='out5'
    for k,letter in enumerate(w[4:],6):
        j=ord(letter)-65
        a=g.axes[j]
        director='commit' if j==3 else f'turn(other({r},{a}),commit)'
        put(f'dir{k}',director)
        h=put(f'used{k}',cmp(f'dir{k}',target))
        target=put(f'next{k}',f'turn(dir{k},{target})')
        u=put(f'phase{k}',f'enact({u},read([unit,{g.words[j]}],{h}))')
    g.snapshot('reached',[target],[128 if present else reduce(xor,[128]+[H[ord(l)-65] for l in w[:4]])])
    put('read result','[enabled,second,used6,used7,used8,used9,reached]')
    g.lines+=['prove '+eq(g.guards+['enabled','second']+[f'used{j}' for j in range(6,10)],
                          [1]*len(g.guards)+[present,0]+[present]*4),
              'refute covers([0,0],[1,second])']
    return ('\n'.join(g.lines)+'\n').encode(),g.words
def main():
    p=argparse.ArgumentParser()
    p.add_argument('exe');p.add_argument('--write',action='store_true')
    args=p.parse_args()
    def test(arg):
        t,w,c=arg
        src,words=emit(t,w,c)
        label=t+w+('_bound' if c else '_pending')
        if w=='ABCDDABC':record('native/'+label+'.obl',src,args.write)
        res,rec=trial(args.exe,src,label);v=res['values']
        assert v['result']==[c,0]+[c]*4+[1]
        x=128
        for l in w[:4]:x^=H[ord(l)-65]
        s=v['out5']['sign']
        for k,l in enumerate(w[4:],6):
            a=H[ord(l)-65]
            if c:
                s^=cross(x,a)^v[words[ord(l)-65]]['sign']
                x^=a
            assert v[f'phase{k}']==word(x,s)
            assert v[f'next{k}']['answers']==[B(x,y) for y in initial(t)]
        if c:assert s==negative(w)
        return rec
    with ThreadPoolExecutor(3) as pool:
        jobs=list(pool.map(test,[(t,w,c) for t in 'EU' for w in histories() for c in (0,1)]))
    record('evidence/commit.jsonl',b''.join(dump(v)+b'\n' for v in jobs),args.write)
    print(len(jobs),'native bodies,',2*len(jobs),'inversions. Absent response freezes all four suffix effects. Delivered response enables four. No duplicate grant.')
    print('Conditional receipt only. Equal forged delivery has identical results. Graph ends at refusal. The suffix uses profile and signed turns.')
if __name__=='__main__':main()
