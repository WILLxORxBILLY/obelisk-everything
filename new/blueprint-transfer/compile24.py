"""Compile occupied transfer kernels and the whole gate. No prior letter on pop."""
from controller import P,build,inv
from pins.eight import Machine,B,H,ROWS,PAIRS,initial,rows,arr,par,cmp,eq,SLOT,TARGET,coords,OPEN
import json,sys
S,N,PREF=build()
glist=sorted(set(r[1] for r in N))
def seq(xs):return '['+','.join(map(str,xs))+']'
def literal(o):return json.dumps(o,separators=(',',':'))
def at(x,*keys):
    for k in keys:x=f'read({x},{k})'
    return x
def profile(v,t):
    m=v^(15 if t=='U' and (v&15).bit_count()%2 else 0)
    return par([f'p{i}' for i in range(8) if m>>i&1]) if m else 'other(p0,p0)'
def wliteral(x,s):
    c=coords(x)
    return 'word("'+('-' if s else '')+''.join('IXZJ'[i+2*j] for i,j in zip(c[::2],c[1::2]))+'")'
def pin(t,rs,c,l=None):
    tags=[f'v{i} = {profile(x,t)}\ns{i} = {wliteral(x,b)}' for i,(x,b) in enumerate(rs)]
    return '\n'.join(tags+[f'code = {c}']+([] if l is None else [f'issue = {l}']))
def emit_rom(put,forward=True,backward=True):
    def tree(m=0,k=3):
        if k<0:return next((glist.index(g) for g in glist if sum(B(g,h)<<i for i,h in enumerate(H[:4]))==m),10)
        return [tree(m,k-1),tree(m|1<<k,k-1)]
    put('gradeKey',literal(tree()))
    put('grades',literal(glist));put('axes',literal(H))
    bygrade=[sorted([r for r in N if r[1]==g],key=lambda r:r[2]) for g in glist]
    put('quotients',literal([[r[3] for r in rr] for rr in bygrade]))
    put('indices',literal([[r[5] for r in rr] for rr in bygrade]))
    put('predict',literal([s['future'][0][1] if s['depth']==9 else 2 for s in S]))
    if forward:
        accept=[];dst=[];shift=[]
        for s in S:
            q=s['id']
            accept.append([int(str(a) in s['next']) for a in range(5)])
            dest=[s['next'].get(str(a),q) for a in range(5)]
            dst.append(dest)
            shift.append([S[v]['base']+S[v]['offset'][str(a)] if v!=q else s['base'] for a,v in enumerate(dest)])
        put('domainBit',literal(accept));put('successor',literal(dst));put('origin',literal(shift))
        widths=[0]*59
        for s,r in zip(S,shift):
            for o in r:widths[o]=max(widths[o],s['size'])
        put('translate',literal([list(range(o,o+n)) if n else [0] for o,n in enumerate(widths)]))
    if backward:
        def unzip(s):
            if s['id']==0:return [[0,0,0]]
            v=[]
            for a,u in sorted(s['prev'].items()):
                assert s['offset'][a]==len(v)
                for k in range(S[u]['size']):v.append([int(a),u,S[u]['base']+k])
            assert len(v)==s['size']
            return v
        put('interval',literal([unzip(s) for s in S]))
def grade_row(axes,x):
    return at('gradeKey',*(cmp(x,a) for a in reversed(axes[:4])))
def equal(a,b):return f'covers([0,0],[{a},{b}])'
def service(put,t,prefix,axes,words,x,u,w,code,request):
    def save(n,e):return put(prefix+n,e)
    old=save('row',grade_row(axes,x))
    q=save('q',at('quotients',old,code))
    j=save('j',at('indices',old,code))
    if request is None:
        pred=save('previous',at('interval',q,j))
        actor=save('letter',at(pred,0))
        dst=save('dest',at(pred,1))
        out=save('next',at(pred,2))
        admitted=save('ok',f'other({equal(q,0)},one)')
    else:
        actor=save('letter',request)
        admitted=save('ok',at('domainBit',q,actor))
        dst=save('dest',at('successor',q,actor))
        off=save('offset',at('origin',q,actor))
        out=save('next',at('translate',off,j))
    address=save('addr',at(literal(SLOT[t]),actor))
    a=save('actor',at(seq(axes),actor))
    aw=save('maker',f'enact(unit,{at(seq(words),actor)})')
    h=save('hit',cmp(a,x))
    ok=save('authorized',equal(admitted,1))
    paid=save('paid',f'change({ok},{h})')
    action=save('factor',f'enact({aw},"inv")') if request is None else aw
    braid=save('cross',f'braid([{a},{x}],0)')
    y=save('after',at(seq([x,at(braid,0)]),ok))
    v=save('wordOut',f'enact({u},{at(seq(["unit",action]),paid)})')
    new=save('key',grade_row(axes,y))
    checked=save('consistent',equal(at('quotients',new,out),dst))
    packet=save('event',seq([actor,address,at('axes',actor),f'enact({aw},"sign")',h,
              at('grades',old),f'enact({u},"sign")',code,at('grades',new),f'enact({v},"sign")',out,
              '164',f'enact({w},"sign")']))
    return y,v,out,dst,ok,checked,packet
def step(t,undo):
    lines=['model Transfer {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',' compare = '+seq(rows(initial(t))),'}',
           'unit = word("IIII")','one = compare([p0],[p1])','@INPUT@']
    def put(n,e):lines.append(n+' = '+e);return n
    a=[f'v{i}' for i in SLOT[t]]
    u=[f's{i}' for i in SLOT[t]]
    emit_rom(put,not undo,undo)
    y,v,c,d,ok,cons,packet=service(put,t,'step',a,u,'v7','s7','s9','code',None if undo else 'issue')
    fixed=[(i,x) for i,x in enumerate(TARGET[t]+[164]) if i!=7]
    ops=[cmp(f'v{i}',f'p{j}') for i,x in fixed for j in range(8)]
    bits=[B(x,p) for i,x in fixed for p in initial(t)]
    put('layout',eq(ops,bits))
    put('shape',seq(profile(x,t) for x in glist))
    put('member',eq([cmp('v7',f'p{i}') for i in range(8)],[cmp('read(shape,steprow)',f'p{i}') for i in range(8)]))
    lines+=['read packet = '+packet,'prove '+eq([ok,cons,'layout','member'],[1]*4)]
    return '\n'.join(lines)+'\n'
def complete(t,word,tx=0,tw=0,u0=0):
    assert len(word)==9 and ''.join(str(ord(a)-65) for a in word) in PREF
    g=Machine(t,word.replace('E',''),'terminal')
    g.chart()
    g.w[7]=g.let('incoming',f'enact(w7,read([unit,minus],{u0}))')
    g.install()
    g.axes=[g.x[p] for p in SLOT[t]];g.words=[g.w[p] for p in SLOT[t]]
    put=g.let
    put('witnessGrade',f'produce(p7,{g.axes[0]})')
    put('witnessWord',f'enact(incoming,{g.words[0]})')
    g.snapshot('positiveChild',['witnessGrade'],[164])
    put('one',cmp('p0','p1'))
    emit_rom(put)
    put('startCode','0')
    x,u,c=g.x[7],g.w[7],'startCode'
    for i,letter in enumerate(word):
        x,u,c,d,ok,cons,_=service(put,t,f'f{i}',g.axes,g.words,x,u,'witnessWord',c,str(ord(letter)-65))
        g.guards.extend([ok,cons])
    # W is still protected. Fold one sign into the 44 terminal cells only.
    terminals=[r[2] for r in N if S[r[3]]['depth']==9]
    ext=[59+terminals.index(n) if n in terminals else n for n in range(59)]
    put('invA',f'enact({g.words[0]},"inv")')
    put('baseline','enact(witnessWord,invA)')
    put('pick','enact(baseline,"sign")')
    put('storage',f'read([{c},read({literal(ext)},{c})],pick)')
    c=put('projection',at(literal(list(range(59))+terminals),'storage'))
    put('early',at(literal([0]*59+[1]*44),'storage'))
    put('p',at('predict',at('quotients',grade_row(g.axes,x),c)))
    put('returned',f'enact({u},read([unit,minus],{tx}))')
    put('held',f'enact(witnessWord,read([unit,minus],{tw}))')
    put('invW','enact(held,"inv")')
    put('relative',f'enact(invW,returned,{g.words[0]})')
    put('rho','enact(relative,"sign")')
    put('tau','other(early,enact(returned,"sign"))')
    put('targetError','other(tau,covers([0,0],[p,1]))')
    put('childError','other(tau,rho)')
    u=put('cleanX','enact(returned,read([unit,minus],targetError))')
    w=put('cleanW','enact(held,read([unit,minus],childError))')
    # No request, no reversed array of names, no prefix number used to select the actor.
    for i in range(9):
        x,u,c,d,ok,cons,_=service(put,t,f'r{i}',g.axes,g.words,x,u,w,c,None)
        g.guards.extend([ok,cons])
    g.x[7]=x;g.w[7]=u
    put('atRoot',equal(d,0));put('emptyIndex',equal(c,0))
    put('reverseW','enact(cleanW,"inv")')
    put('discharged',f'enact(reverseW,{u},{g.words[0]})')
    g.check('wClosed',['enact(discharged,"sign")'],[0])
    g.guards.extend(['atRoot','emptyIndex'])
    for k,(i,j) in enumerate(reversed(OPEN[t]),5):g.shear(k,i,j,True)
    put('childBack',f'other({g.x[8]},{g.x[6]})')
    put('i6',f'enact({g.w[6]},"inv")')
    put('jBack',f'enact({g.w[8]},i6)')
    put('parents',f'enact({g.w[0]},{g.w[1]})')
    put('parentsInv','enact(parents,"inv")')
    put('released','enact(parentsInv,jBack)')
    g.snapshot('original',g.x[:8],initial(t))
    g.snapshot('checkJ',['childBack'],[3])
    g.check('signedRoots',[f'enact({a},"sign")' for a in g.w[:8]]+['enact(released,"sign")'],[0]*7+[u0,0])
    put('valid',eq(g.guards,[1]*len(g.guards)))
    put('read answer','[valid,p,rho,tau,targetError,childError,atRoot,emptyIndex,wClosed,original,signedRoots]')
    g.lines+=['prove covers([0,0],[1,valid])','refute covers([0,0],[1,f4hit])',
              'prove '+eq(['targetError','childError'],[tx,tw])]
    return '\n'.join(g.lines)+'\n'
if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser()
    p.add_argument('bank',choices=['E','U'])
    p.add_argument('word')
    p.add_argument('--target',type=int,choices=[0,1],default=0)
    p.add_argument('--reference',type=int,choices=[0,1],default=0)
    p.add_argument('--orientation',type=int,choices=[0,1],default=0)
    a=p.parse_args()
    print(complete(a.bank,a.word,a.target,a.reference,a.orientation),end='')
