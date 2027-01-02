"""Exact vector plates and a self-contained question explorer, Python stdlib."""
from html import escape
from pathlib import Path
from itertools import combinations
import json
from check import signed,shared,turn

ink='#f1f6f8'; sub='#acc3d7'; mint='#6df2ca'; blue='#6ec4ff'; gold='#ffbb6d'; pink='#ff94b0'
o=[]
def put(s):o.append(s)
def text(x,y,s,n=23,c=ink,face='Helvetica Neue,Arial',weight=400,align='start'):
    put(f'<text xml:space="preserve" x="{x}" y="{y}" font-size="{n}" fill="{c}" font-family="{face}" font-weight="{weight}" text-anchor="{align}">{escape(s)}</text>')
def label(x,y,s,c=sub,n=18):text(x,y,s,n,c,'Menlo,monospace',600)
def line(a,b,c=sub,w=2,alpha=1,dash=''):
    put(f'<line x1="{a[0]}" y1="{a[1]}" x2="{b[0]}" y2="{b[1]}" stroke="{c}" stroke-width="{w}" opacity="{alpha}" stroke-dasharray="{dash}"/>')
def dot(x,y,r,c,mark=None):
    put(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/><circle cx="{x}" cy="{y}" r="{r}" fill="url(#orb)"/>')
    if mark is not None:text(x,y+7,str(mark),21,'#061029','Menlo',700,'middle')
def start(name,intro,num):
    o.clear()
    put(f'''<svg xmlns="http://www.w3.org/2000/svg" width="1800" height="1125" viewBox="0 0 1800 1125" role="img">
<title>{name}</title><defs>
<linearGradient id="back" x1="0" y1="0" x2="1" y2="1"><stop stop-color="#103148"/><stop offset=".53" stop-color="#0b1b31"/><stop offset="1" stop-color="#061225"/></linearGradient>
<radialGradient id="orb" cx=".31" cy=".21" r=".8"><stop stop-color="#fff" stop-opacity=".82"/><stop offset=".44" stop-color="#fff" stop-opacity="0"/><stop offset="1" stop-color="#030926" stop-opacity=".32"/></radialGradient>
</defs><rect width="1800" height="1125" fill="url(#back)"/>''')
    label(64,54,'OBELISK   /   COMPARISON                                         WITNESS OBSERVATION    •    '+num,mint)
    text(60,131,name,62,ink,'Georgia,serif')
    text(64,180,intro,27,sub)
    line((64,214),(1736,214),sub,1,.4)
def end():
    return '\n'.join(o)+'</svg>'
def plot(probe):
    start('The Single Question Theorem','Where was the quarter-turn applied? Compare the two possibilities, then advance the first constituent once.','01')
    for side,F,title,col in [(0,signed,'Local answers combined by disagreement',mint),(1,shared,'One shared phase with a carry',gold)]:
        left=64+side*870
        label(left,264,['01   /   SIGNED','02   /   SHARED'][side],col)
        text(left,311,title,32,ink,'Georgia')
        cx=left+396
        def pos(i,j):return cx+97*(i-j),562+52*(i+j-3)
        cells=[(i,j) for i in range(4) for j in range(4)]
        for k in range(4):
            for a,b in [((k,0),(k,3)),((0,k),(3,k))]:line(pos(*a),pos(*b),sub,2,.44)
            x,y=pos(k,3);text(x-29,y+27,str(k),21,sub,'Menlo',500,'middle')
            x,y=pos(3,k);text(x+29,y+27,str(k),21,sub,'Menlo',500,'middle')
        text(cx-233,732,'First phase',21,sub)
        text(cx+111,732,'Second phase',21,sub)
        def tip(t):
            x,y=pos(*t)
            return (x,y-55*F(t,probe))
        for t in cells:
            x,y=pos(*t)
            if F(t,probe):
                line((x,y),tip(t),col,6,.62)
                put(f'<ellipse cx="{x}" cy="{y}" rx="11" ry="6" fill="{col}" opacity=".3"/>')
        for k,color in enumerate([blue,pink]):
            a,b=(k+1,0),(k,1)
            line(tip(a),tip(b),color,4,.94,'8 6')
            for t in (a,b):
                x,y=tip(t)
                put(f'<circle cx="{x}" cy="{y}" r="23" fill="#0d1a2a" stroke="{color}" stroke-width="3.5"/>')
        for t in cells:dot(*tip(t),16,col if F(t,probe) else '#aac1d4',F(t,probe))
        for k,color in enumerate([blue,pink]):
            a,b=(k+1,0),(k,1)
            label(left,805+55*k,['BEFORE','AFTER'][k],color,19)
            label(left+120,805+55*k,f'{a} → {F(a,probe)}      {b} → {F(b,probe)}',ink,21)
            text(left+572,805+55*k,'Different' if F(a,probe)!=F(b,probe) else 'Same',25,color,weight=600)
    line((897,240),(897,878),sub,1,.3)
    line((64,909),(1736,909),sub,1,.4)
    label(64,957,'PROBE    '+str(probe)+'     /     FIXED DATA ADDRESS  00',mint)
    text(64,1011,'Each dot is a phase pair. Its height is the answer to the same probe. Rings connect the two candidates at each step.',25)
    text(64,1063,'At left, exactly one comparison distinguishes them. At right, moving the turn never changes the observed total.',25,sub)
    return end()
def names():
    start('The Independent Renaming Theorem','A local change of names that fixes one candidate can expose the other. Only equality of records must survive the change.','02')
    for i in range(2):
        left=74+i*850
        label(left,269,['01   /   INITIAL LABELS','02   /   SWAP B AND C IN THE FIRST SLOT'][i],mint)
        text(left,322,['A quarter-turn takes A to B.','A stays fixed. B moves to C.'][i],34,ink,'Georgia')
        pts=[(left+382,402),(left+119,666),(left+642,666),(left+415,565)]
        for a,b in combinations(range(4),2):line(pts[a],pts[b],sub if b==3 else blue,3,.54,'8 6' if b==3 else '')
        for k,(x,y) in enumerate(pts):
            dot(x,y,[35,36,36,26][k],[mint,gold if not i else sub,sub if not i else gold,'#899eb7'][k],'ABCD'[k])
        text(left+386,753,['( B , A )    ∼    ( A , B )','( C , A )    ∼    ( A , B )'][i],42,ink,'Georgia',400,'middle')
        text(left+386,806,['Suppose the two locations have the same record.','The same equality must hold after renaming.'][i],24,sub,align='middle')
    line((897,252),(897,836),sub,1,.29)
    line((64,868),(1736,868),sub,1,.4)
    label(64,917,'THE SECOND ENTRY IS NOW IDENTICAL',mint)
    text(64,989,'( B , A )  ∼  ( C , A )',45,gold,'Georgia')
    text(541,984,'This would erase the difference between B and C with A held fixed.',32)
    text(64,1060,'The tetrahedron shows all six inequalities. The eight witnesses consist of the four singletons and their four complements.',24,sub)
    return end()
if __name__=='__main__':
    figs=[plot((a,b)) for a in range(4) for b in range(4)]
    Path('question.svg').write_text(figs[0])
    second=names()
    Path('renaming.svg').write_text(second)
    data=[s.replace('width="1800" height="1125"','width="100%"') for s in figs+[second]]
    Path('explore.html').write_text('''<!DOCTYPE html><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Which constituent turned?</title>
<style>body{margin:auto;background:#061225;color:#ecf6fa;font:16px system-ui;max-width:1600px}header{display:flex;align-items:center;gap:14px;flex-wrap:wrap;padding:12px}select,button{font:inherit;color:#a2ffdf;background:#12334b;padding:7px 14px;border:1px solid #49718a;border-radius:7px;cursor:pointer}svg{vertical-align:top}main{overflow:auto}main svg{min-width:850px}</style>
<header><button id="view">Show renaming proof</button><label>First probe phase <select id="p"></select></label><label>Second probe phase <select id="q"></select></label></header>
<main id="plot"></main><script>
const plates='''+json.dumps(data)+''';
const [p,q,view,plot]=['p','q','view','plot'].map(x=>document.getElementById(x));
let proof=false;
function draw(){plot.innerHTML=plates[proof?16:4*Number(p.value)+Number(q.value)];view.textContent=proof?'Show turn test':'Show renaming proof';p.disabled=q.disabled=proof}
for(const el of [p,q]){for(let i=0;i<4;i++)el.add(new Option(i,i));el.onchange=draw}
view.onclick=()=>{proof=!proof;draw()};draw()
</script>''')
