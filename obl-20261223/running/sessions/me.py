#!/usr/bin/env python3
"""Agent-written, 2026-12-25. What one AI session holds: its private state, memory.obl, and one port.

  me.py force QUESTION        what your own state says of a question: 0, 1 or free. Private
  me.py know                  every one of the eight outputs, as your state has it. Private
  me.py holds                 what your state is made of, numbered: what you saw, were told, or kept. Private
LIMIT  me.py size                  how much your state holds, in bits, and the limit
LIMIT  me.py keep QUESTION         add to your state the answer it already forces. Costs nothing
LIMIT  me.py drop NUMBER           let go of one thing in your state (numbers as in holds). Only if nothing is erased:
LIMIT                              the rest of your state, with what you took or put at your ports, must still give it back
  me.py note TEXT             write down a guess or a reason. Private. It changes nothing in your state
  me.py look                  what has been put at the port so far
  me.py wait                  wait up to 60 seconds for something new at the port
  me.py ask QUESTION          put a question at the port
  me.py shows QUESTION        before you tell: what your answer would show to anyone who reads the port. Private
  me.py asking QUESTION       before you ask: what the question itself would show of you, and of the rule. Private
  me.py tell QUESTION         put your answer at the port. Only what your state forces can be told
  me.py free QUESTION         put at the port that the question is free for you
  me.py still QUESTION        can more come on this from those who answer here? What you have yet to ask, or that it is quiet. Private
  me.py take NUMBER           take the answer with that number from the port into your state. Refused if nothing would fit

A QUESTION is made of p000 p001 p010 p011 p100 p101 p110 p111 (the output for that input), one, other(a, b), change(a, b).
other is 1 when the two differ. change is 1 when both are 1. "not a" is other(one, a).
"""
import json,math,os,re,subprocess,sys,time
LIMIT=float(os.environ['LIMIT']) if os.environ.get('LIMIT') else None; H=os.environ['ME']; PORTS=dict(x.split('=') if '=' in x else ('',x) for x in os.environ['PORT'].split(',')); PORT=next(iter(PORTS.values())); AT=next(iter(PORTS)); EXE=os.environ['OBL']; K=[format(i,'03b') for i in range(8)]; M=H+'/memory.obl'
def birth(sees):
    s='model Possibilities { case 256 }\nread one = ['+','.join('1'*256)+']\n'+''.join(f'read p{k} = ['+','.join(str(m>>i&1) for m in range(256))+']\n' for i,k in enumerate(K))+'read m0 = one\n'
    for q,v in sees: s=narrow(s,q,v,'seen')
    return s
def last(s): return 'm'+str(s.count('\nread m')-1)
def narrow(s,q,v,how): n=s.count('\nread m'); return s+f'read {how}{n} = '+(q if v else f'other(one, {q})')+f'\nread m{n} = change({last(s)}, {how}{n})\n'
def good(q):
    if not re.fullmatch(r'(other|change|p[01]{3}|one|[(), ])+',q): sys.exit('not a question in this form. See: me.py')
    return q
def force(s,qs):
    p=H+'/query.obl'; open(p,'w').write(s+''.join(f'x{i} = force({last(s)}, 1, {q})\n' for i,q in enumerate(qs))); r=subprocess.run([EXE,'run',p],capture_output=True,text=True); os.remove(p)
    if r.returncode: sys.exit('the compiler refused: '+r.stderr.strip()[:300])
    v=json.loads(r.stdout)['payload']['result']['values']; return [int(a['value']) if a['status']=='forced' else 'free' if a['status']=='free' else 'none' for a in (v[f'x{i}'] for i in range(len(qs)))]
def ask_obl(s,lines):
    p=H+'/query.obl'; open(p,'w').write(s+'\n'.join(lines)+'\n'); r=subprocess.run([EXE,'run',p],capture_output=True,text=True); os.remove(p)
    if r.returncode: sys.exit('the compiler refused: '+r.stderr.strip()[:300])
    return json.loads(r.stdout)['payload']['result']['values']
def shows(mine,q):
    """The port, taken as a record of its own. The test is that of Release.lean (Dec 20): does what was asked give the answer back?"""
    v=force(mine,[q])[0]
    if v not in(0,1): print('you could not tell it: your state does not force it. It is',v); return
    pub=birth([]); asked=[]
    for x in puts():
        if x.get('is') in(0,1): pub=narrow(pub,x['of'],x['is'],'put')
        if 'ask' in x and x['ask'] not in asked: asked.append(x['ask'])
    after=narrow(pub,q,v,'put'); a,b=last(pub),last(after); P=['p'+k for k in K]
    same=ask_obl(pub,[f'same{i} = force({a}, 1, other({z}, {q}))' for i,z in enumerate(asked)]+[f"back = covers([{', '.join([a]+asked)}], change({a}, {q}))",f'was = force({a}, 1, {q})'])
    n=lambda s: sum(ask_obl(s,['read left = '+last(s)])['left']); was,now=force(pub,P),force(after,P)
    print('asked at the port:','yes' if any(same[f'same{i}']['status']=='forced' for i in range(len(asked))) else 'no')
    if same['was']['status']=='forced': print('the port shows this already. Telling it adds nothing'); return
    print('rules that fit what is at the port:',n(pub),'now,',n(after),'after')
    print('outputs it would settle for anyone who reads the port:',', '.join(p for p,x,y in zip(P,was,now) if x=='free' and y!='free') or 'none')
    print('it shows',"no more than what has been asked" if same['back'] else 'more than what has been asked')
def asking(mine,q):
    """To ask says 'this is free for me'. See ../../obl/26-Ask.obl and Ask.blind_iff in ../../checks/Ask.lean"""
    v=force(mine,[q])[0]
    if v!='free': print('it is not a question for you: your state forces it. It is',v); return
    P=['p'+k for k in K]; c=ask_obl(birth([]),[f"c{i} = covers([{', '.join(x for x in P if x!=p)}], {q})" for i,p in enumerate(P)]); on=[p for i,p in enumerate(P) if not c[f'c{i}']]
    print('it shows of you: that you do not have it. What you hold does not settle',', '.join(on))
    line='one'
    for p in on: line=f'other({line}, {p})'
    flat=ask_obl(birth([]),[f'f = force(one, 1, other({line}, {q}))'])['f']['status']=='forced'
    if flat: print('it shows of the rule: nothing, whatever you have seen. other alone makes this question'); return
    import itertools
    seen=[a or b for a,b in re.findall(r'^read seen\d+ = (?:other\(one, (.*)\)|(.*))$',mine,re.M)]; L=[]; ways=list(itertools.product((0,1),repeat=len(seen)))
    for i,b in enumerate(ways):
        m='one'
        for l,x in zip(seen,b): m=f"change({m}, {l if x else f'other(one, {l})'})"
        L.append(f'g{i} = force({m}, 1, {q})')
    g=ask_obl(birth([]),L); can=[b for i,b in enumerate(ways) if g[f'g{i}']['status']!='infeasible']; fits=[b for i,b in enumerate(ways) if g[f'g{i}']['status']=='free']
    if len(fits)==len(can): print('it shows of the rule: nothing')
    else: print(f'it shows of the rule, to one who knows what you have looked at: of the {len(can)} ways that '+', '.join(seen)+f' could be, only {len(fits)}: '+' or '.join(''.join(map(str,b)) for b in fits))
def flat(q):
    """can other alone make it? And which outputs does it hang on?"""
    P=['p'+k for k in K]; c=ask_obl(birth([]),[f"c{i} = covers([{', '.join(x for x in P if x!=p)}], {q})" for i,p in enumerate(P)]); on=[p for i,p in enumerate(P) if not c[f'c{i}']]
    line='one'
    for p in on: line=f'other({line}, {p})'
    return on,ask_obl(birth([]),[f'f = force(one, 1, other({line}, {q}))'])['f']['status']=='forced'
def still(mine,q):
    """../../obl/30-Versions.obl and Stop.enough in ../../checks/Stop.lean: more can come exactly when some version of q can be had"""
    v=force(mine,[q])[0]
    if v!='free': print('settled: your state has it. It is',v); return
    my=[l.split(' ',1) for l in open(H+'/mine'+AT)] if os.path.exists(H+'/mine'+AT) else []; my={int(a):json.loads(b) for a,b in my}
    pub=birth([]); last_told=0
    for x in puts():
        if x.get('is') in(0,1):
            if x['number'] in my and force(pub,[x['of']])[0]=='free': last_told=x['number']
            pub=narrow(pub,x['of'],x['is'],'put')
    kept=[]; p=pub
    for a,b in re.findall(r'^read (?:seen|told|kept)\d+ = (?:other\(one, (.*)\)|(.*))$',mine,re.M):
        l=a or b
        if force(p,[l])[0]=='free': kept.append(l); p=narrow(p,l,int(not a),'kept')
    if not flat(q)[1] or not all(flat(l)[1] for l in kept):
        if kept: print('this can not be told while you keep something back, because the question needs change. You keep:',', '.join(kept)); return
        print('note: the question needs change, so a "free" to it can itself show something. See if it settles anything for you')
    V=[q]
    for l in kept: V+=[f'other({v}, {l})' for v in V]
    here=[v for v,w in zip(V,force(pub,V)) if w in(0,1)]
    if here: print('an answer is at the port and you have not taken it in. It settles:',', '.join(here)); return
    frees=[x.get('ask') or x['of'] for x in puts() if x.get('is') not in(0,1) and x['number'] not in my and x['number']>last_told]   # to ask says the same: ../../obl/26-Ask.obl
    same=ask_obl(pub,[f's{i}_{j} = force({last(pub)}, 1, other({v}, {f}))' for i,v in enumerate(V) for j,f in enumerate(frees)]) if frees else {}
    todo=[v for i,v in enumerate(V) if not any(same[f's{i}_{j}']['status']=='forced' for j in range(len(frees)))]
    if kept: print(f'you keep back {len(kept)}: '+', '.join(kept)+f'. So your question has {len(V)} versions')
    if todo: print('not yet. Since you last told something, no one has said "free" to these, or asked them:'); print('\n'.join('  '+v for v in todo[:16])); return
    print('quiet: nothing more on this can come through this port, if the one who answers has taken what is there, and until something new is seen. One who holds other ports may say free only after passing the question on')
    print('what no port can tell you: if another holds it too, and has not spoken. So the question stays open. There is nothing for you to do on it until something comes')
FACT=re.compile(r'^read (seen|told|kept)\d+ = (?:other\(one, (.*)\)|(.*))$',re.M)
def facts(s): return [(k,a or b,0 if a else 1) for k,a,b in FACT.findall(s)]
def build(fs):
    s=birth([])
    for k,q,v in fs: s=narrow(s,q,v,k)
    return s
def bits(s):
    """how far the state narrows the 256 rules, in bits. For comparisons it is the number of directions held"""
    n=sum(ask_obl(s,['read left = '+last(s)])['left']); return math.log2(256/n) if n else float('inf')
def trusted():
    """what this session took from its ports or put there itself: what the ports still give back to it"""
    global PORT,AT
    out=[]; keep_=(PORT,AT)
    for AT,PORT in PORTS.items():
        mine={int(l.split(' ',1)[0]) for l in open(H+'/mine'+AT)} if os.path.exists(H+'/mine'+AT) else set()
        took={int(l) for l in open(H+'/taken'+AT)} if os.path.exists(H+'/taken'+AT) else set()
        out+=[(x['of'],x['is']) for x in puts() if x.get('is') in(0,1) and x['number'] in mine|took]
    PORT,AT=keep_; return out
def puts():
    """what is at the port that is meant now"""
    return [json.load(open(f'{PORT}/{f}')) for f in sorted(os.listdir(PORT),key=lambda f:int(f.split('.')[0])) if f.endswith('.put')]
def put(x):
    while True:
        n=len(puts())+1
        try: fd=os.open(f'{PORT}/{n}.w',os.O_CREAT|os.O_EXCL|os.O_WRONLY)
        except FileExistsError: time.sleep(.05); continue
        os.write(fd,json.dumps(dict(number=n,**x)).encode()); os.close(fd); os.link(f'{PORT}/{n}.w',f'{PORT}/{n}.put'); open(H+'/mine'+AT,'a').write(f'{n} {json.dumps(x)}\n'); print('put, number',AT+str(n)); return
def show(a):
    for x in a: print(AT+str(x['number']),'| question:' if 'ask' in x else '| answer:',x.get('ask') or f"{x['of']} is {x['is']}")
    if not a and not AT: print('nothing')
def refuse(m):
    open(H+'/refused','a').write(m+'\n'); sys.exit(m)
def main():
    global PORT,AT
    a=sys.argv[1:]; op=a[0] if a else ''; t=' '.join(a[1:]); s=open(M).read(); said=t
    if len(PORTS)>1:
        m=re.fullmatch(r'(.*\S)\s+at\s+(\w+)',t) if op in('shows','ask','tell','free','still') else re.fullmatch(r'(())?([a-z])(\d+)',t) if op=='take' else None
        if op in('shows','ask','tell','free','still','take'):
            AT=(m[2] if op!='take' else m[3]) if m else None
            if AT not in PORTS: sys.exit('say at which port: '+(' or '.join(f'me {op} QUESTION at {p}' if op!='take' else f'me take {p}NUMBER' for p in PORTS)))
            PORT=PORTS[AT]; t=m[1] if op!='take' else m[4]
    open(H+'/log','a').write(f'{time.time():.0f} {op} {said}\n')
    if op=='force': print(force(s,[good(t)])[0])
    elif op=='shows': shows(s,good(t))
    elif op=='asking': asking(s,good(t))
    elif op=='still': still(s,good(t))
    elif op=='know': print('\n'.join(f'p{k} {v}' for k,v in zip(K,force(s,['p'+k for k in K]))))
    elif op=='holds': print('\n'.join(f"{i}. {dict(seen='seen by you',told='taken from a port',kept='kept by you')[k]}: {q} is {v}" for i,(k,q,v) in enumerate(facts(s),1)) or 'nothing')
    elif op=='size': print(f'your state holds {bits(s):.2f} bits'+(f', and the limit is {LIMIT:g}' if LIMIT is not None else ''))
    elif op=='keep':
        v=force(s,[good(t)])[0]
        if v not in(0,1): refuse('not kept: your state does not force it. It is '+str(v))
        open(M+'.new','w').write(narrow(s,t,v,'kept')); os.replace(M+'.new',M); print('kept:',t,'is',v)
    elif op=='drop':
        fs=facts(s)
        if not t.isdigit() or not 1<=int(t)<=len(fs): sys.exit('say which, by its number in me holds')
        k,q,v=fs[int(t)-1]; rest=fs[:int(t)-1]+fs[int(t):]
        back=build(rest+[('told',a,b) for a,b in trusted()])
        if force(back,[q])[0]!=v: refuse('not let go: that would erase it. The rest of your state, with what you took or put at your ports, does not give it back. Tell it first, or keep it')
        n=build(rest); open(M+'.new','w').write(n); os.replace(M+'.new',M); print(f'let go: {q}. Your state now holds {bits(n):.2f} bits')
    elif op=='note': open(H+'/notes.txt','a').write(t+'\n'); print('noted')
    elif op in('look','wait'):
        end=time.time()+(60 if op=='wait' else 0); f=lambda p:H+'/seen'+p; old={p:int(open(f(p)).read()) if os.path.exists(f(p)) else 0 for p in PORTS}
        def all_():
            global PORT,AT
            out={}
            for AT,PORT in PORTS.items(): out[AT]=puts()
            return out
        while all(len(v)<=old[p] for p,v in all_().items()) and time.time()<end: time.sleep(.3)
        A=all_()
        for AT,v in A.items(): show(v if op=='look' else v[old[AT]:]); open(f(AT),'w').write(str(len(v)))
        if AT and not any(v if op=='look' else v[old[p]:] for p,v in A.items()): print('nothing')
    elif op=='ask':
        v=force(s,[good(t)])[0]
        if v in(0,1): refuse('not asked: it is not a question for you. Your state forces it: '+str(v))
        put({'ask':t})
    elif op=='tell':
        v=force(s,[good(t)])[0]
        if v not in(0,1): sys.exit('not told: your state does not force it. It is '+str(v))
        put({'of':t,'is':v})
    elif op=='free':
        if force(s,[good(t)])[0]!='free': sys.exit('not put: it is not free for you')
        if len(PORTS)>1:
            # Stop.carry: in a row, "free" says "nothing through here" only after the question was passed on
            here=(PORT,AT)
            for AT,PORT in PORTS.items():
                if AT==here[1]: continue
                es=[x for x in puts() if 'of' in x]
                v=force(s,[f"other({t}, {x['of']})" for x in es]) if es else []
                got=[x for x,w in zip(es,v) if w in(0,1)]
                if any(x['is'] in(0,1) for x in got): PORT,AT=here; refuse(f'not put: an answer to it, or to it turned by what you hold, is at port {[a for a,p in PORTS.items() if p!=here[0]][0]}. Take it first')
                if not got: missing=AT; PORT,AT=here; refuse(f'not put yet: first pass it on. Ask it at port {missing}, and wait for the answer there. Say free here only when it is free there too')
            PORT,AT=here
        put({'of':t,'is':'free'})
    elif op=='take':
        x=next((x for x in puts() if str(x['number'])==t),None)
        if not x or x.get('is') not in(0,1): sys.exit('there is no answer with that number')
        n=narrow(s,good(x['of']),x['is'],'told')
        if force(n,['one'])[0]=='none': refuse('refused: nothing would fit both this and what you have')
        if LIMIT is not None and bits(n)>LIMIT+1e-9: refuse(f'refused: your state would hold {bits(n):.2f} bits, and the limit is {LIMIT:g}. Let go of something first (me drop), or keep a smaller thing (me keep)')
        open(H+'/taken'+AT,'a').write(t+'\n')
        open(M+'.new','w').write(n); os.replace(M+'.new',M); print('taken')
    else: print((re.sub(r'^LIMIT','',__doc__,flags=re.M) if LIMIT is not None else re.sub(r'^LIMIT .*\n','',__doc__,flags=re.M))+(f"\nYou hold {len(PORTS)} ports: {' and '.join(PORTS)}. What is put at one is not seen at the other.\nSay which, for ask, tell, free, shows and still: me ask QUESTION at {next(iter(PORTS))}. Numbers begin with the port: me take {next(iter(PORTS))}1\n" if len(PORTS)>1 else ''))
if __name__=='__main__': main()
