import re,os
os.chdir('/home/user/obelisk-everything/framework-20261223/checks')
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
strip=lambda s:re.sub(r"--[^\n]*","",re.sub(r"/-[-!].*?-/","",s,flags=re.S))
ID={'EllisJoin':{'toLine':'toEdge','two_planes_with_one_member_is_a_line':'two_planes_with_one_member_is_an_edge','two_lines_are_a_place':'two_edges_are_two_planes','again_a_place':'again_two_planes','only_three_gives_a_place':'only_three_gives_two_planes'},'EllisCube':{'three_lines_each':'three_edges_each'},'EllisGravity':{'full_set_is_one_line':'full_set_is_one_direction'},
'EllisPlaceWays':{},'EllisPlaceTime':{},'EllisNet':{},'EllisFire':{},'EllisLaw':{},'EllisOwnI':{},'EllisCubeLaw':{},'EllisFrameSign':{}}
def w(t): 
    t=re.sub(r"\bA line\b",'An edge',t); t=re.sub(r"\ba line\b",'an edge',t); t=re.sub(r"\blines\b",'edges',t); t=re.sub(r"\bline\b",'edge',t); t=re.sub(r"\bLines\b",'Edges',t); return re.sub(r"\bone edge of the four\b",'one line of the four',t)
for f,ids in ID.items():
    s=load(f+'.lean'); s0=s; toks=set(re.findall(r"[A-Za-z_][A-Za-z0-9_']*",strip(s)))
    for a,b in ids.items(): assert a in toks and b not in toks,(f,a)
    out=[];pos=0; ren=lambda c:re.sub(r"[A-Za-z_][A-Za-z0-9_']*",lambda k:ids.get(k.group(0),k.group(0)),c)
    for m in re.finditer(r"/-[-!].*?-/",s,re.S): out+=[ren(s[pos:m.start()]), w(m.group(0)) if f not in('EllisGravity','EllisFrameSign') else m.group(0)]; pos=m.end()
    out.append(ren(s[pos:])); t=''.join(out); back={b:a for a,b in ids.items()}
    assert re.sub(r"[A-Za-z_][A-Za-z0-9_']*",lambda k:back.get(k.group(0),k.group(0)),strip(t))==strip(s0)
    save(f+'.lean',t)
def ed(f,L):
    s=load(f)
    for a,b in L: assert s.count(a)==1,(f,s.count(a),a[:70]); s=s.replace(a,b)
    save(f,s)
ed('EllisCubeLaw.lean',[("**6. The law ties opposite places:** the three loops","**6. Opposite places have the same loops:** the three loops")])
ed('EllisJoin.lean',[("Call this a *edge*.","Call this an *edge* (`.obl` word 03, `line`, is another thing: it joins two ports).")] if "Call this a *edge*." in load('EllisJoin.lean') else [("Call this an *edge*.","Call this an *edge* (`.obl` word 03, `line`, is another thing: it joins two ports).")] if "Call this an *edge*." in load('EllisJoin.lean') else [("Call this a *line*.","Call this an *edge* (`.obl` word 03, `line`, is another thing: it joins two ports).")])
# .obl comments: H1-H3, I1-I3 (and the generator of I2, I3)
O='ellis/obl/'
for f in ('fifth/H1_join.obl','fifth/H2_net.obl','fifth/H3_from_inside.obl','sixth/I1_own_i.obl','sixth/I2_law_is_one_round.obl','sixth/I3_loop_with_a_place.obl'):
    s=load(O+f); s='\n'.join(w(l).replace('Line 1 has','Edge 1 has').replace('Every edge below is one firing','Every row below is one firing') if l.startswith('#') else l for l in s.split('\n')); save(O+f,s)
g=O+'sixth/gen.sh'; s=load(g); s='\n'.join(re.sub(r'echo "#[^"]*"',lambda m:w(m.group(0)).replace('Every edge below is one firing','Every row below is one firing'),l) for l in s.split('\n')); save(g,s)
