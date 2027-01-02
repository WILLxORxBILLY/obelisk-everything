"""Rebuild the standalone chart and reuse the count controls from REACH."""
from pathlib import Path
from shared import price

def plate():
    data=['''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1080 498" role="img" aria-labelledby="title">
<title id="title">A disclosure deadline can force an extra free choice. At k=100 the necessary counts are 301 unrestricted and 400 with compulsory cost and immediate disclosure. The new schedule uses 1238 reads.</title>
<style>text{font:18px Arial,sans-serif;fill:#163a48}.h{font-size:29px;font-weight:bold}.s{font-size:15px;fill:#476473}.a{font-weight:bold;fill:#006c60}</style>
<rect width="1080" height="498" fill="#fafaf6"/><text x="34" y="41" class="a">OBELISK    /    F18     •     SHARING WORK</text>
<text x="34" y="87" class="h">When does disclosure force another choice?</text>
<path d="M34 109H1046M542 130V472" stroke="#a9bfbe"/>
<text x="34" y="145" class="a">A    From first release to first use</text>
<text x="570" y="145" class="a">B    Required and sufficient reads at rank 201</text>''']
    for i in range(10):
        x=93+43*i
        data.append(f'<path d="M{x} 172V370" stroke="#d9e2de"/><text x="{x}" y="393" text-anchor="middle" class="s">{i+1}</text>')
    for i,(start,end) in enumerate([(1,3),(2,4),(4,6),(6,7),(8,10)]):
        x=50+43*start
        y=189+i*41
        data.append(f'<text x="38" y="{y+6}">y{i+1}</text><path d="M{x} {y}h{(end-start)*43}" stroke="#167e73" stroke-width="8" stroke-linecap="round"/><circle cx="{50+43*end}" cy="{y}" r="7" fill="#153847"/>')
    for i in (3,6,10):
        data.append(f'<path d="M{50+43*i} 170v199" stroke="#ab4913" stroke-width="3" stroke-dasharray="5,4"/>')
    data.append('<text x="35" y="432">Five intervals need at least three free choices.</text><text x="35" y="461" class="s">Orange lines give one minimum cover of these intervals.</text>')
    for i,(t,n,color) in enumerate([('Unrestricted lower bound',301,'#173848'),('Lead ≤ 1, compulsory cost',350,'#ac581b'),('No lead, compulsory cost',400,'#ac581b'),('Four-read openings',price(100)['observations'],'#057368')]):
        y=188+i*62
        data.append(f'<text x="570" y="{y}">{t}</text><text x="1035" y="{y}" text-anchor="end">{n:,}</text><rect x="570" y="{y+10}" width="{460*n/1250:.2f}" height="13" fill="{color}"/>')
    data.append('<text x="570" y="437" class="s">Orange bounds require the stated release and cost rules.</text><text x="570" y="461" class="s">The green bar is a construction. Global optimality is open.</text></svg>')
    return ''.join(data)

fig=plate()
Path('shared.svg').write_text(fig+'\n')
src=Path('reach.html').read_text()
src=src[:src.index('<section><h2>Try')] + '''<section><h2>How far ahead can a label be announced?</h2>
<label>Maximum lead in observations <input type="range" id="lag" min="0" max="25" value="0"></label>
<output id="lagtext"></output><div id="status" aria-live="polite"></div>
<p>The additional bound applies to menus with compulsory narrow cost. Advance disclosures can share a free choice for closure. The example below shows why overlapping deadlines matter.</p></section>
'''+fig+src[src.index('<p>The chart'):]
src=src.replace('Reachable F18 frames','Shared work in F18').replace('Each round protects one input.', 'Each block opens with a four-read test.').replace('6*rounds-a;', '6*rounds-a-1;').replace("+' load + '+fmt(a)", "+' load + 4 + '+fmt(a-1)").replace('show(0);return n','show(0);lead();return n').replace("if(!ok)return","if(!ok){$('status').textContent='';return}")
src=src[:src.index('function test()')]+'''function lead(){
 let d=$('lag').valueAsNumber,k=$('k').valueAsNumber
 $('lagtext').textContent=d
 if(!Number.isInteger(k)||k<1||k>1000000)return
 let p=Math.ceil(k/(1+d)),n=Math.max(3*k+2,3*k+p)
 $('status').textContent='At least '+fmt(p)+' independent choices in the suffix. At least '+fmt(n)+' observations at compulsory narrow cost.'
 return n
}
$('lag').oninput=lead;$('k').oninput=calc;calc()
</script></html>'''
Path('shared.html').write_text(src)

curve=['''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1080 470" role="img" aria-labelledby="s-title"><title id="s-title">Projection losses for a pool of 100 rows and the numerical schedule frontier from eight to nine</title>
<style>text{font:17px Arial,sans-serif;fill:#163a48}.hd{font-weight:bold;font-size:22px}.tt{font-weight:bold;font-size:32px}</style>
<rect width="1080" height="470" fill="#fafaf6"/><text x="40" y="52" class="tt">The price of choosing reuse rows early</text>
<text x="40" y="100" class="hd">A    Inverse rank on 50 selected rows</text>
<text x="565" y="100" class="hd">B    Numerical leading coefficient</text>
<text x="40" y="130">100 rows in the pool</text><text x="565" y="130">5 + 12 / (4 − α)   ·   restricted model</text>''']
for j in range(2):
    x=85+520*j
    for i in range(5):
        y=350-45*i
        curve.append(f'<path d="M{x} {y}h400" stroke="#c2d1cc"/><text x="{x-7}" y="{y+5}" text-anchor="end">{8+i/4 if j else i*12.5:g}</text><text x="{x+100*i}" y="378" text-anchor="middle">{i*25}{"%" if j else ""}</text>')
    curve.append(f'<text x="{x+200}" y="412" text-anchor="middle">{"Guaranteed visible fraction α" if j else "Visible inverse rank before the sweep"}</text>')
for x,fn,color in [(85,lambda t: min(1,2*t),'#ab4913'),(85,lambda t:max(0,2*t-1),'#007362'),(605,lambda t:12/(4-t)-3,'#173848')]:
    points=' '.join(f'{x+i} {350-180*fn(i/400):.3f}' for i in range(401))
    curve.append(f'<polyline stroke-width="4" fill="none" stroke="{color}" points="{points}"/>')
curve.append('''<text x="343" y="163" style="fill:#ab4913">Early choice</text><text x="136" y="335" style="fill:#007362">Late choice</text>
<text x="40" y="455">A is an exact move theorem. B optimizes inequalities. Only the right endpoint of B has a matching menu here.</text></svg>''')
chart=''.join(curve)
Path('sweep.svg').write_text(chart+'\n')
extra='''<section><h2>Decide which rows to reuse</h2><p>The pool has 100 rows. The mover sees the target in the early case. In the late case you choose it after the sweep.</p>
<label>Target size <input id="size" type="range" min="0" max="100" value="50"></label>
<label>Visible rank <input id="vis" type="range" min="0" max="100" value="50"></label>
<p id="loss" aria-live="polite"></p>
<label>Separate budget model · visible fraction <input id="alpha" type="range" min="0" max="100" value="50"></label>
<p id="budget" aria-live="polite"></p>'''+chart+'''</section>'''
js='''function budget(){
 let s=$('size').valueAsNumber,h=$('vis').valueAsNumber,t=$('alpha').valueAsNumber
 let e=Math.min(s,h),l=Math.max(0,s+h-100)
 $('loss').textContent='Of '+s+' rows at rank '+h+', early choice guarantees '+(s-e)+' clean rows and late choice gives '+(s-l)+'. Gain of '+(e-l)+'.'
 let c=5+1200/(400-t)
 $('budget').textContent='At '+t+'% guaranteed visibility the numerical coefficient is '+c.toFixed(4)+'. This is a restricted scheduling bound. A matching menu is shown here only for 100%.'
 return [e,l,c]
}
for(let id of ['size','vis','alpha'])$(id).oninput=budget
budget()
'''
Path('shared.html').write_text(src.replace('</main>',extra+'</main>').replace('</script>',js+'</script>'))
