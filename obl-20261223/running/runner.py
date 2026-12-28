#!/usr/bin/env python3
"""Agent-written, 2026-12-25. One running thing. One launch, one process, one private folder.

Its whole state is an .obl program, memory.obl, in the form of the Dec 20 room (house-29203/network/sovereign). In that
room an operator asked for each step. Here nobody does: what it does next is read from memory.obl by the .obl compiler.

    runner.py COMPILER FOLDER own|all|turn|pass PORT [PORT ...]

own: it asks only its own question, the whole first, then the parts it turns on. When that is settled it takes no more.
all: it also asks on, at its other ports, what is asked of it, with all the parts, and takes every answer to what it asked.
turn: as all, and it asks each question also turned by each combination of what it has seen (../obl/30-Versions.obl).
pass: as turn, and it keeps nothing it was told but the answer to its own question. What others ask it passes on, turned, and
when an answer is at a port it turns that back and tells it (../obl/36-PassOn.obl).

A port is a folder that others may hold too. What is put there is only: a question, or an answer that is forced here,
or that the question is free here. No name is put, and nothing says who else is there.
It is not an LLM session. It is the smallest thing that has a private state, acts by itself, and stays one.
"""
import json,os,random,re,subprocess,sys,time
P=['p0','p1','p2','p3']; OK=re.compile(r'(other|change|p[0-3]|unit|[(), ])+')

def first(sees,need):
    """memory.obl at launch: the sixteen rules on two bits, what it has seen itself, and its own question."""
    s='model Possibilities {\n case ['+','.join(f'f{i}' for i in range(16))+']\n}\nread unit = ['+','.join('1'*16)+']\n'
    for i in range(4): s+=f'read p{i} = ['+','.join(str(m>>i&1) for m in range(16))+']\n'
    s+=f'read need = {need}\nread m0 = unit\n'
    for q,v in sees: s=narrow(s,q,v,'seen')
    return s
def last(s): return 'm'+str(s.count('\nread m')-1)
def narrow(s,q,v,how): n=s.count('\nread m'); return s+f'read {how}{n} = '+(q if v else f'other(unit, {q})')+f'\nread m{n} = change({last(s)}, {how}{n})\n'

def form(q):
    """the readings that other puts together in q, or None if q needs change"""
    if 'change' in q: return None
    f=frozenset()
    for p in re.findall('p[0-3]',q): f^={p}
    return f
def write(f):
    out=''
    for p in sorted(f): out=f'other({out}, {p})' if out else p
    return out
def turned(q,seen):
    """the versions of q: turned by each combination of what was seen"""
    v={form(q)}
    for l in seen:
        if None in v or form(l) is None: continue
        v|={x^form(l) for x in v}
    return [write(f) for f in sorted(v-{None},key=sorted) if f]
class Obl:
    def __init__(s,exe,folder): s.exe,s.f,s.done=exe,folder,{}
    def ask(s,memory,lines):
        k=(memory,tuple(lines))                                   # the same question of the same memory has the same answer
        if k not in s.done: s.done[k]=s.run(memory,lines)
        return s.done[k]
    def run(s,memory,lines):
        p=f'{s.f}/query.obl'; open(p,'w').write(memory+'\n'.join(lines)+'\n'); r=subprocess.run([s.exe,'run',p],capture_output=True,text=True)
        if r.returncode: raise SystemExit(r.stderr)
        return json.loads(r.stdout)['payload']['result']['values']
    def force(s,memory,qs):
        """what this state says of each question: 0, 1, free, or none if nothing fits"""
        v=s.ask(memory,[f'x{i} = force({last(memory)}, 1, {q})' for i,q in enumerate(qs)])
        return [int(a['value']) if a['status']=='forced' else 'free' if a['status']=='free' else 'none' for a in (v[f'x{i}'] for i in range(len(qs)))]
    def parts(s,memory,q):
        """the readings that q still turns on, in the cases that are left"""
        m=last(memory); v=s.ask(memory,[f'c{i} = covers([{m}, '+', '.join(x for x in P if x!=f"p{i}")+f'], change({m}, {q}))' for i in range(4)])
        return [f'p{i}' for i in range(4) if not v[f'c{i}']]

def main():
    exe,home,way,*ports=sys.argv[1:]; mem=home+'/memory.obl'; o=Obl(exe,home); read=set(); asked=set(); told=set(); open_=set(); heard=[]; there={}; saw=re.findall(r'^read seen\d+ = (?:other\(unit, (.*)\)|(.*))$',open(mem).read(),re.M); saw=[a or b for a,b in saw]; rnd=random.Random(int.from_bytes(os.urandom(8),'big'))
    need=re.search(r'read need = (.*)',open(mem).read())[1]
    def keep(s): open(mem+'.new','w').write(s); os.replace(mem+'.new',mem)
    def put(port,x):
        t=json.dumps(x,sort_keys=True)
        if (port,t) in told: return
        told.add((port,t)); n=f'{port}/{os.urandom(6).hex()}'; open(n+'.w','w').write(t); os.replace(n+'.w',n+'.put')
    def want(p,q):
        asked.add((p,q)); put(p,{'ask':q})
        for f in there.get((p,q),()): read.discard(f)             # an answer may be at the port already. Then look at it again
    def pass_on(s):
        """one step of the way 'pass'. What is in memory.obl: what it saw, and at the end the answer to its own question"""
        moved=False; new=[(p,f) for p in ports for f in os.listdir(p) if f.endswith('.put') and (p,f) not in read]; rnd.shuffle(new)
        for p,f in new[:3]:
            moved=True; read.add((p,f)); x=json.load(open(f'{p}/{f}')); q=x.get('ask') or x['of']
            if not OK.fullmatch(q): continue
            if 'ask' in x: open_.add((p,q))
            elif x['is'] in (0,1): there[(q,x['is'])]=True            # it is at the port, and stays there. This is only where to look
        mine=o.force(s,[need])[0]=='free'; qs=sorted({q for _,q in open_}|({need} if mine else set()))
        for q in qs:                                                  # ask on, turned by what it saw
            for v in turned(q,saw):
                for p in ports:
                    if (p,v) not in asked: asked.add((p,v)); put(p,{'ask':v}); moved=True
        for a in [None]+sorted(there):                                # what it saw, with one answer at a time
            t=s if a is None else narrow(s,a[0],a[1],'taken'); vs=o.force(t,qs) if qs else []
            for q,v in zip(qs,vs):
                if v not in (0,1): continue
                for p,x in sorted(open_):
                    if x==q: open_.discard((p,x)); put(p,{'of':q,'is':v}); moved=True
                if q==need and mine: s=narrow(s,need,v,'told'); keep(s); mine=False; moved=True
        if not moved: open(home+'/still.new','w').write(str(len(read))); os.replace(home+'/still.new',home+'/still')
        return moved
    while True:
        s=open(mem).read(); moved=False
        if way=='pass':
            moved=pass_on(s); time.sleep(rnd.random()*.02 if moved else .02); continue
        # 1. its own question. While it is free, ask it at every port it holds: nothing here prefers one
        if way=='own': mind=[need] if o.force(s,[need])[0]=='free' else []
        else: mind=[need]+heard; mind+=[a for a in P if any(a in q for q in mind) and a not in mind]
        if way=='turn': mind+=[v for v in dict.fromkeys(v for q in mind for v in turned(q,saw)) if v not in mind]
        for q in mind:
            for p in ports:
                if (p,q) not in asked: want(p,q); moved=True
        # 2. what others have asked, and what has become forced here since: tell it. "Any order, same end" needs this
        qs=sorted({q for _,q in open_})
        for q,v in zip(qs,o.force(s,qs) if qs else []):
            if v in (0,1):
                for p,x in sorted(open_):
                    if x==q: open_.discard((p,x)); put(p,{'of':q,'is':v}); moved=True
        # 3. take what is at the ports, in whatever order it comes
        new=[(p,f) for p in ports for f in os.listdir(p) if f.endswith('.put') and (p,f) not in read]; rnd.shuffle(new)
        for p,f in new[:1]:
            read.add((p,f)); x=json.load(open(f'{p}/{f}')); q=x.get('ask') or x['of']; moved=True
            if not OK.fullmatch(q): continue
            if 'of' in x: there.setdefault((p,q),set()).add((p,f))
            here,mine=o.force(s,[q,need])
            if 'ask' in x:
                if here=='free': open_.add((p,q))                 # a question stays open at the port
                if q not in heard: heard.append(q)
                if q==need and here=='free': continue             # its own question, or the same one from another. Nothing to say yet
                put(p,{'of':q,'is':here})                         # only what is forced here, or that it is free here
            elif x['is']=='free':
                if way=='own' and q==need and mine=='free':                      # not to be had whole at this port: ask for what it turns on
                    for a in o.parts(s,need):
                        if o.force(s,[a])[0]=='free' and (p,a) not in asked: want(p,a)
            elif here=='free' and (p,q) in asked and (way!='own' or mine=='free'): keep(narrow(s,q,x['is'],'told'))
            elif here!='free' and here!=x['is']: open(home+'/refused','a').write(json.dumps(x)+'\n')   # nothing would fit. Keep what it has
        if not moved: open(home+'/still.new','w').write(str(len(read))); os.replace(home+'/still.new',home+'/still')   # it has read this many, and has nothing to put
        time.sleep(rnd.random()*.02 if moved else .02)
if __name__=='__main__': main()
