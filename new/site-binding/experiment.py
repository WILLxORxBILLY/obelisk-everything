"""Executable contacts. Native decisions consume actual cbTag. Expectations are out of band."""
from bank import *
from pathlib import Path
import sys,re,json,lzma,hashlib,tempfile,subprocess
assert __debug__
V=lambda xs:'['+','.join(map(str,xs))+']'
def plus(xs):
    if len(xs)==1:return xs[0]
    k=len(xs)//2
    return 'other('+plus(xs[:k])+','+plus(xs[k:])+')'
def head(names,vals,B=b):
    return 'model Contact {\n port '+V(names)+'\n compare = '+V([V([B(i,j) for j in vals]) for i in vals])+'\n}\n'
def price(src):
    return dict(sorted(Counter(re.findall(r'\b(turn|produce|compare|other|change|compose|line)\(',src)).items()))
def issue(h):
    # Decoding the five fixed pin names only. No selected index or pulse given to B.
    return reduce(lambda a,c:f'produce({a},{c})',[f't{i}' for i,k in zip([3,1,15,4,28],range(5)) if h>>k&1])
def create(h,mode):
    names=['p1']+[f't{i}' for i in sites]+['u','v','w','alt','copyU','alias']
    vals=[128]+[tag(i) for i in sites]+[chart[i] for i in (8,128,16,41,8)]+[tag(2)]
    s=head(names[:64],vals[:64])
    def wire(val):
        terms=[f't{i}' for i in axes(6) if i&val]
        if val>>7:terms.append('p1')
        if (val>>6^((val&63).bit_count()))&1:terms.append('unit')
        return plus(terms)
    s+='unit = '+plus([f't{i}' for i in range(1,8)])+'\n'
    for n,v in zip(names[64:],vals[64:]):s+=n+' = '+wire(v)+'\n'

    assert h in interval or h in (5,9,21)
    if h not in interval:handle=plus([f't{i}' for i,k in zip([3,1,15,4,28],range(5)) if h>>k&1])
    else:handle=issue(h)
    section=bp.body()
    if mode!='live':
        assert h==3 and mode in ['sub','skip']
        old='cbActive2 = turn(cbPulse2,t2)\ncbSite2 = turn(cbPulse2,cbActive2)'
        assert section.count(old)==1
        new='cbActive2 = turn(cbPulse2,alias)\ncbSite2 = turn(cbPulse2,cbActive2)' if mode=='sub' else 'cbActive2 = other(t2,other(t2,t2))\ncbSite2 = cbActive2'
        section=section.replace(old,new)
    s+=f'handle = {handle}\n'+section
    j=chart[D[h]]&63
    actor=chart[D[h]]
    assert actor==tag(j)^(64 if h in (5,9) else 0) and b(actor,128)==(h not in (1,16))
    live=mode=='live'
    audit={}
    def expect(k,row):audit[k]=list(row)
    expect('cbLive',[int(i==j) for i in sites])
    for k in sites:
        expect(f'cbAt{k}',[int(i==j and k in (i,i^bp.axis(i))) for i in sites])
    x=[]; put=x.append
    put('# Observe the intended actual wire before repair, plus an untrusted forwarded tap.')
    taps=[f'cbActive{i}' if live or i!=2 else 't2' for i in sites]
    put('case designated = '+V(taps))
    put('case reported = '+V([f'cbActive{i}' for i in sites]))
    put('case resting = '+V([f't{i}' for i in sites]))
    shadow='cbActive2' if mode=='sub' else 'alias'
    put('case shadowDelta = [other(alias,'+shadow+')]')
    put('read shadowHit = compare(t2,shadowDelta)')
    expect('shadowHit',[int(mode=='sub')])
    for k in range(6):
        u=f't{1<<k}'
        for kind in ['designated','reported']:
            key=kind+str(k)
            put(f'read {key} = other(compare({u},{kind}),compare({u},resting))')
            expect(key,[int(i==j and (live or (kind=='reported' and mode=='sub')))*b(1<<k,bp.axis(j)) for i in sites])
    # Build the singular readers from the installation's value basis.
    def materialize(val):
        terms=[f't{i}' for i in axes(6) if i&val]
        if val>>7:terms.append('p1')
        if (val>>6^((val&63).bit_count()))&1:terms.append('cbE')
        return plus(terms)
    code=[]
    for k,r in enumerate(R):
        code.append(f'monitor{k} = {materialize(chart[r])}')
    for i,d in enumerate(taps,1):
        code.append(f'case delta{i} = [other({d},t{i})]')
        for k in range(4):code.append(f'read cap{i}b{k} = compare(monitor{k},delta{i})')
    for z in range(10):
        names=[f'cap{i}b{k}' for i in sites for k in range(4) if encode(i,1<<k)>>z&1]
        code.append(f'read wire{z} = '+plus(names))
        expect(f'wire{z}',[(encode(j,signature(bp.axis(j)))>>z&1)*live])
    for i in sites:
        for k in range(4):
            expect(f'cap{i}b{k}',[(signature(bp.axis(j))>>k&1)*live*(i==j)])
    put('# Begin syndrome');x.extend(code);put('# End syndrome')
    # These reference reads check all 63 pulse, active, restored and return profiles.
    cs=['handle','cbTag','cbReply','cbNext']
    vg=[actor,tag(j),tag(j)&64,j^bp.axis(j)]
    for i in sites:
        y=bp.axis(i) if i==j else 0
        cs.extend([f'cbPulse{i}',f'cbActive{i}',f'cbSite{i}',f'cbReturn{i}'])
        vg.extend([y,tag(i)^(y if mode!='skip' else 0),tag(i),tag(i) if i==j else 0])
    put('case verifyConsumer = '+V(cs))
    for k,(r,value) in enumerate(zip(['p1','cbE']+[f't{i}' for i in axes(6)],[128,64]+[tag(i) for i in axes(6)])):
        put(f'read proof{k} = compare({r},verifyConsumer)')
        expect('proof'+str(k),[b(value,u) for u in vg])
    put('driver = '+('other(cbTag,cbE)' if h in (5,9) else 'cbTag'))
    first=set(audit)
    offset=len(x)
    # r=f is frozen in the seven calls. Also run singleton probes and z.
    # For probes 1,16 use their common neighbor p? (separate matching pin).
    r,rv={1:('t1',tag(1)),16:('t4',tag(4))}.get(h,('p1',128))
    assert b(rv,actor)
    put(f'fixed = other({r},other(p1,p1))')
    put('carried = turn(driver,fixed)')
    proper=['u','v','w']
    results={}
    for nm,ports,real in [('cube',proper,[8,128,16]),('twin',['alt','v','w'],[41,128,16]),
                          ('copy',['copyU','v','w'],[8,128,16]),('omit',proper,[8,128,16])]:
        before=nm+'Before'; during=nm+'During'; after=nm+'After'
        hit=[b(actor,chart[a])*int(k!=0 or nm!='omit') for k,a in enumerate(real)]
        results[nm]=hit
        active=[];back=[]
        for k,p in enumerate(ports):
            a=nm+'X'+str(k)
            skip=nm=='omit' and not k
            put(a+' = '+(plus([p,'p1','p1']) if skip else f'turn(driver,{p})'))
            active.append(a)
            back.append(p if skip else f'turn(driver,{a})')
        put('case '+before+' = '+V(ports))
        put('case '+during+' = '+V(active))
        put('case '+after+' = '+V(back))
        for suf,rd,when,ans in [('Hit','fixed',during,hit),('Undo','fixed',after,[0]*3),
                                ('Moved','carried',during,[0]*3 if nm!='omit' else [results['cube'][0],0,0])]:
            put(f'read {nm}{suf} = other(compare(fixed,{before}),compare({rd},{when}))')
            expect(nm+suf,ans)
        scalar=[]
        for k,p in enumerate(ports):
            v=nm+'A'+str(k)
            put(f'case {v} = [{active[k]}]')
            put(f'read {v}h = compare({p},{v})')
            expect(v+'h',[hit[k]])
            scalar.append(v+'h')
        a,c,d=scalar
        put(f'read {nm}One = other(other({a},{c}),other({d},change({a},change({c},{d}))))')
        put(f'read {nm}Parity = other({a},other({c},{d}))')
        expect(nm+'Parity',[sum(hit)%2])
        expect(nm+'One',[int(sum(hit)==1)])
        actual=active[0] if nm!='copy' else 'u'
        put(f'case {nm}Actual = [{actual}]')
        put(f'read {nm}Trusted = compare(u,{nm}Actual)' if nm!='twin' else 'read twinTrusted = compare(alt,twinActual)')
        expect(nm+'Trusted',[hit[0] if nm!='copy' else 0])
        if nm in ['cube','twin']:
            put(f'prove force([0],0,other({nm}One,{V(audit[nm+"One"])}),0)')
    # Read the three possible internal contacts with the same actual endpoints.
    for k,(p,m) in enumerate([('u',8),('alt',41),('v',128)]):
        put(f'case peers{k} = [v,w]')
        put(f'read links{k} = compare({p},peers{k})')
        expect(f'links{k}',[polar(A,m,n) for n in (128,16)])
    return s+'\n'.join(x)+'\n',audit,results,price('\n'.join(code)),x[offset:],{k:r for k,r in audit.items() if k not in first}
def run(exe,path,expected=None,flip=False):
    raw=path.read_bytes()
    result=subprocess.run([exe,'run',str(path)],capture_output=True,text=True,timeout=90)
    assert (result.returncode!=0)==flip,(path,result.stderr[:250],result.stdout[:130])
    pay=json.loads(result.stdout)['payload']
    assert pay['input']['source_sha256']==hashlib.sha256(raw).hexdigest()
    d=pay['result']
    assert d['all_satisfied']!=flip and len(d['judgments'])
    for k,row in (expected or {}).items():
        assert d['values'][k]==row,(k,d['values'][k],row)
    return d
def store(path,raw,write):
    z=path.suffix=='.xz'
    if write:path.write_bytes(lzma.compress(raw) if z else raw)
    assert raw==(lzma.decompress(path.read_bytes()) if z else path.read_bytes())
def controls(B,tmp,write):
    dt=json.loads(subprocess.check_output([B,'dict']))['payload']['result']
    words='model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute'.split()
    assert dt['word_count']==32 and [a['token'] for a in dt['entries']]==words
    print('Dictionary',' '.join(words))
    err=subprocess.run([B,'run','native/Cast.obl.reject'],capture_output=True,text=True)
    assert err.returncode and 'cannot implicitly cast Profile to Port' in err.stderr
    print('Cast refused',err.stderr.strip())
    big=tmp/'Exceeded.obl'
    big.write_text(head(['p'+str(j) for j in range(65)],[128]+[tag(i) for i in sites]+[180]))
    err=subprocess.run([B,'run',big],capture_output=True,text=True)
    assert err.returncode and 'at most 64 ports' in err.stderr
    print('65th named port refused')
    for path in sorted(Path('native').glob('*.obl')):
        d=run(B,path)
        raw=path.read_text()
        n=0
        for m in re.finditer(r'^(prove|refute) ',raw,re.M):
            opp=tmp/'Negative.obl'
            opp.write_text(raw[:m.start()]+('refute ' if m[1]=='prove' else 'prove ')+raw[m.end():])
            f=run(B,opp,flip=True)
            assert not f['judgments'][n]['satisfied']
            n+=1
        assert n==len(d['judgments'])
        print(path,n,'judgments, all individually inverted and refused')
def main(B,write):
    record=[]
    print('Unmodified consumer',bp.price(bp.body()))
    with tempfile.TemporaryDirectory() as temp:
        tmp=Path(temp)
        controls(B,tmp,write)
        terminal=[]
        for h,mode in [(h,'live') for h in panels['unique']+[1,4,16,21,5,9]]+[(3,'skip'),(3,'sub')]:
            raw,expected,hits,ledger,tail,test=create(h,mode)
            if h==2:print('10-bit instrumentation',ledger)
            name=f'Contact{h:02d}{mode}.obl'
            store(Path('native/'+name+'.xz'),raw.encode(),write)
            f=tmp/name;f.write_text(raw)
            d=run(B,f,expected)
            v=d['values']
            # A separate model with the actual cbTag reconstructed from the
            # eight measured pairing bits. No target name is selected by this bridge.
            readback=[v[f'proof{k}'][1] for k in range(8)]
            probes=[128,64]+[tag(i) for i in axes(6)]
            packet,=[a for a in range(256) if [b(p,a) for p in probes]==readback]
            packet^=64 if h in (5,9) else 0
            assert packet==chart[D[h]]
            names=['p1','t1','t4','driver','u','v','w','alt','copyU']
            values=[128,tag(1),tag(4),packet]+[chart[a] for a in (8,128,16,41,8)]
            outer=head(names,values)+'\n'.join(tail)+'\n'
            g=tmp/'Bound.obl';g.write_text(outer)
            if mode=='live':store(Path('native'/Path(f'Bound{h:02d}.obl.xz')),outer.encode(),write)
            peer=run(B,g,test)
            assert all(peer['values'][k]==v[k] for k in test)
            code=sum(v[f'wire{k}'][0]<<k for k in range(10))
            row=dict(h=h,j=chart[D[h]]&63,mode=mode,actor=packet,hits=hits,syndrome=code,shadow=v['shadowHit'][0],
                     terminal=[v[k+'One'][0] for k in hits],ops=price(raw),bits=sum(map(len,expected.values())))
            print(name,row['j'],code,'E',row['terminal'],'checked bits',row['bits'])
            record.append(row)
            if h==3:
                terminal.append([v['cbLive']]+[v[f'cbAt{k}'] for k in sites]+[v[f'proof{k}'][:4] for k in range(8)]+row['terminal'])
        assert terminal[0]==terminal[1]==terminal[2]
    store(Path('data/trials.json'),(json.dumps(record,separators=(',',':'))+'\n').encode(),write)
    print('Three consumer terminal transcripts equal. Effective wires distinguished.')
if __name__=='__main__':main(sys.argv[1],'--write' in sys.argv)
