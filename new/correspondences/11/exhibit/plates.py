"""Typeset from the same scene graph as the interactive atlas."""
from pathlib import Path
import base64,shutil,json
from playwright.sync_api import sync_playwright
d=json.loads(Path('tables.json').read_text())
def img(data):return '<img src="data:image/png;base64,'+base64.b64encode(data).decode()+'">'
style="""<style>
@page{size:1240px 860px;margin:0}*{box-sizing:border-box}body{margin:0;color:#132e36;font:20px/1.46 Arial}section{position:relative;break-after:page;background:#faf9f4;width:1240px;height:860px;padding:48px 56px}header,footer{display:flex;justify-content:space-between;align-items:center;font:15px monospace;letter-spacing:1.5px}header{border-bottom:1px solid #79908e;padding-bottom:16px;color:#00665e}footer{position:absolute;bottom:35px;left:56px;right:56px;color:#48605f;letter-spacing:.5px;border-top:1px solid #a1b3ac;padding-top:13px;font-size:14px}h1,h2{font:normal 49px/1.08 Georgia,serif;letter-spacing:-1.4px;margin:30px 0 22px}h2{font-size:34px;margin:0 0 18px}b,em{font-style:normal;color:#00685f}em{color:#ac4218}figure,p{margin:0}p{margin-bottom:15px}main{display:grid;grid-template-columns:625px 1fr;gap:40px;align-items:center;height:570px}figure{background:#e8eeea;width:625px;height:558px;display:grid;place-items:center;overflow:hidden}figure>svg,figure>img{height:524px;width:94%;object-fit:contain}aside{max-height:556px}aside>div{font:18px/1.6 monospace;border-top:1px solid #b3c2bf;margin:18px 0 0;padding-top:13px}table{width:100%;border-collapse:collapse;font:16px/1.5 monospace;margin-bottom:19px}td,th{border-bottom:1px solid #c8d5cf;text-align:left;padding:6px 4px}th{color:#00685f}a{text-decoration:none;color:#00685f}section:first-of-type{background:#132e36;color:#fbfaf6}section:first-of-type header,section:first-of-type footer{color:#9ad8ca}section:first-of-type main{grid-template-columns:408px 1fr;gap:28px;height:678px}section:first-of-type img{width:100%}.cover{font-size:77px;line-height:.99;margin:0 0 42px}.sub{font:16px monospace;color:#9ad8ca;letter-spacing:1px;margin-top:44px}.grid{display:grid;grid-template-columns:repeat(4,1fr);gap:7px;width:100%;padding:16px}.grid>div{display:grid;justify-items:center;align-content:center;gap:7px;padding:8px;font:15px monospace;height:123px;background:#f9faf6}.grid>div.live{background:#cce6dd}.mat{display:grid;grid-template-columns:repeat(2,24px);gap:2px}.mat span{background:#e0e5e2;text-align:center;font:16px/24px monospace}.mat .yes{background:#193841;color:white}.live strong{color:#a43d10}strong{font-weight:normal}.twin{font-size:17px}.twin td{font-size:14px}
</style>"""
base='https://github.com/WILLxORxBILLY/obelisk-everything/blob/1bf0a661dee7c8644ffff73bb9ca1530dcb3c9ad/new/correspondences/11/'
pages=[]
def plate(topic,title,fig,article,ref):
    n=len(pages)
    pages.append(f'<section><header><span>OBELISK  /  CORRESPONDENCES 11</span><span>{topic.upper()}</span></header><h1>{title}</h1><main><figure>{fig}</figure><aside>{article}</aside></main><footer><span>1bf0a661 &nbsp; / &nbsp; <a href="{base+ref}">{ref} ↗</a></span><span>PLATE &nbsp; {n:02d}</span></footer></section>')
def table(a):
    return '<table>'+''.join('<tr>'+''.join('<{0}>{1}</{0}>'.format('td' if j else 'th',k) for k in row)+'</tr>'for j,row in enumerate(a))+'</table>'
def matrix(m):
    return '<div class="mat">'+''.join('<span class="yes">1</span>'if m>>j&1 else '<span>0</span>'for j in range(4))+'</div>'
pages.append('<section><header><span>OBELISK  /  CORRESPONDENCES 11</span><span>FIELD ATLAS &nbsp; • &nbsp; PAPERS</span></header><main><div><h1 class="cover">The contact<br>atlas</h1><p>When two actions agree, what can their order still reveal?</p><p style="color:#bfd3cd">Follow four parents from a binary comparison through a signed product, a retained record and the limits of physical attribution.</p><div class="sub">10 PLATES &nbsp; / &nbsp; RANK 4–8 &nbsp; / &nbsp; 512 PHASES</div></div>'+img(Path('Studio.png').read_bytes())+'</main><footer><span>Analytic CAD model · Five complementary axes and ten profile edges</span><span>1bf0a661</span></footer></section>')
with sync_playwright() as pw:
 b=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox','--enable-unsafe-swiftshader'])
 p=b.new_page(viewport={'width':1300,'height':970},device_scale_factor=2)
 p.context.set_offline(True)
 p.set_content(Path('Obelisk.html').read_text())
 p.add_style_tag(content='.tool,.stamp{display:none!important}#stage{height:550px!important;min-height:550px!important;flex:none!important;width:610px!important}')
 def graphic(i,**cfg):
    p.evaluate('([i,c])=>{Object.assign(atlas.S,c);atlas.change("page",i)}',[i,cfg])
    if p.locator('#graphic').is_visible():return p.locator('#graphic').inner_html()
    p.wait_for_timeout(180)
    return img(p.locator('#stage').screenshot())
 plate('assembly • T7','One node explains all four comparisons',graphic(0),"""
 <h2>Follow the gold joint.</h2><p>The five nodes are the complementary axes. Each strut has the binary XOR of its two endpoints as its profile. Two distinct struts hit exactly when they share a node.</p>
 <p>Both <b>teal struts</b> and both <em>copper struts</em> meet at 96. All four cross comparisons hit. The paired outputs are themselves edges between the two remaining endpoints on each path.</p>
 <div>3 ⊕ 35 = 32 &nbsp; / &nbsp; 4 ⊕ 68 = 64<br>7 → 39 → 103 → 71 → 7</div>
 <p>Node placement is illustrative. The five axes are excluded from internal positive production.</p>""",'Square.md')
 masks='<div class="grid">'
 for m in range(16):
    q=[2,6,6,4,6,4,4,6,6,4,4,6,4,6,6,2][m]
    rank=0 if not m else 1+int(m in [6,9,7,11,13,14])
    masks+=f'<div class="{"live" if rank==1 else ""}"><span>M{m:02d} · r{rank}</span>{matrix(m)}<strong>R^{q} = {"−" if rank==1 else "+"}1</strong></div>'
 plate('cross matrix • T1','Exactly nine patterns reverse the sign',masks+'</div>',"""
 <h2>Read each tile by rows.</h2><p>The rows are p, q. The columns are r, s. A dark cell is a hit. The number r beside each mask is its binary rank. The bottom line gives the first scalar power of R = UV.</p>
 <p><b>Rank one</b> means the two routes with alternating calls are opposite as literal words. Both induce the same full conjugation. The exponent is the shortest number of calls per route.</p>
 <p>All fourteen mixed masks fail at two calls. Eight recover a minus at four or six.</p>
 <div>Required: independent grades, positive pairs, fixed involutory lifts and a scalar ambient centre.</div>""",'Cross.md')
 plate('relative readout • F09','A matched action can hide a literal minus',graphic(1,route=1,m=1,power=6),"""
 <h2>One cross hit. Six calls.</h2><p>For mask 1, the first three powers have not reached a scalar. In fact R³ = xz. Since x and z anticommute, R⁶ = −1.</p>
 <p>Let A = R³ and B = R⁻³. These products use the same calls in opposite orders. Common generator phases cancel. A balanced comparator would route the result to the difference output.</p>
 <p><em>Conditional readout.</em> Only the action is visible on a sealed channel. Coherent routing and recombination must be supplied.</p><div>For symmetric projection P and relative sign T, PTP = 0 while PT(I − P)TP = P.</div>""",'Cross.md')
 plate('acquisition • T5','Fixed actors do not identify the parents',graphic(0,pick=2),"""
 <h2>Change just the second pair.</h2><p>Keep 3 and 35. Each alternative below still produces 64. The first two use positive closure. The last requires two complementary axes.</p>"""+table([['Parents','Mask','Calls'],['4, 68','15','2'],['39, 103','12','4'],['36, 100','0','none']])+"""
 <p>The row and column parities recover three independent bits. The missing bit is complementation of the whole matrix. With both actual parents retained, one corner resolves it.</p>
 <p>Across all 1,080 ordered internal trees the shortest lengths 2, 4 and 6 occur 120, 480 and 480 times.</p>""",'Controls.md')
 plate('paired translations • T8','Seven tests isolate one numerical chart',graphic(2,shield=1,paid=6),"""
 <h2>Four candidates after six.</h2><p>Shift both ends of one contact by x and the other by y. Each belongs to a four-dimensional perpendicular space. The actors and every reading against the original four-space survive.</p>
 <p>Rows and columns index sixteen choices each. A slash marks B(x,y) = 1. Dark cells still agree with the clean chart. The copper outline is a rival that passes six checks.</p>
 <div>256 → 136 → 72 → 40 → 20 → 10 → 4 → 1</div>
 <p>Cost for dimension d &gt; 0 is 2d − 1 binary comparisons. An identical replacement of the original source still passes.</p>""",'Square.md')
 plate('timing • T6','An adjacent pair needs one more production',graphic(3,phase=0,lag=0),"""
 <h2>Read clockwise from zero.</h2><p>Outer ring, public trace. Middle, actor 5. Inner, the positive product of actors 3 and 0. The 32-position strip enlarges the two marked ticks.</p>
 <p>The two raw hit strings are 10 and 01 at these positions. Their XOR is 11. Actor 5 also hits both, and hits their sum.</p>
 <p>No positive pair of raw advance actors hits both adjacent profiles. The table checks a one-production repair at every start.</p>
 <div>527 turns per advance · 526 raw edges<br>One indexed lap, no issuance rule.</div>""",'Controls.md')
 L=list(map(len,d['lag']))
 z='<svg viewBox="0 0 640 520">'
 for i in range(4):
    Y=101+128*i
    z+=f'<text x="10" y="{Y-72}" font-size="14" fill="#315359">74</text><path d="M36 {Y}h572 M36 {Y-74}h572" stroke="#b3c4c1"/>'
    for j in range(128):
        k=i*128+j
        z+=f'<rect x="{36+j*4.47}" y="{Y-L[k]}" width="3.8" height="{L[k]}" fill="{"#ac4218" if k in [57,89] else "#00776e"}"/>'
        if j%32==0:z+=f'<text x="{36+j*4.47}" y="{Y+20}" font-size="15" font-family="monospace">{k}</text>'
    z+=f'<text x="18" y="{Y}" font-size="14">0</text>'
 plate('raw alternatives • T6','The same lag has very different support',z+'</svg>',"""
 <h2>10,780 edge–start pairs.</h2><p>Each bar counts the raw positive edges that hit both versions at a cyclic lag of three. Read each row left to right, then continue below. All four share the same zero and maximum.</p>"""+table([['Start','Other phase','Raw edges'],['57','60','74'],['89','92','2']])+"""
 <p>All 512 starts have at least one option. Exactly 432 of 526 edges work at some start. Waiting three advances costs 1,581 turns before reversal, readout or phase identification.</p>
 <p>The counts describe the installed word. They give no probability of encountering a phase.</p>""",'checks.py')
 plate('central character • T2–4','One zero grade, two possible signs',graphic(4,centre=0,rel=240,flip=0),"""
 <h2>Reverse four contacts.</h2><p>The coloured indices are even and odd phases. Each ordered pair specifies an allowed contact under the expanded menu. Negate phase 0 relative to the positive baseline. The grade still cancels, while the relative scalar flips.</p>
 <p>There are 510 endpoint degrees with even parity on both sides. The central grades span 263 dimensions, leaving 247 independent sign relations. This example is number 241.</p>
 <div>247 reversal tests + 263 sector bits<br> = 510 joint character bits</div><p>Free, stable signs and a lawful relative test are additional assumptions.</p>""",'Orbit.md')
 plate('two banks • native controls','One comparison separates the two pools',graphic(5,rank=2,mode=0),"""
 <h2>Rank eight, E bank.</h2><p>Lines mark positive comparisons. Teal marks a first hit alone. Copper marks hits in both passes. XOR the first changes at 7, then use them as actors at 39 and XOR the resulting changes.</p>"""+table([['Bank','Edges','Pools','Bit']]+[[n,len(r['edges']),str(r['p'])+', '+str(r['q']),r['bit']]for n,r in zip(['E6','U6','E8','U8'],d['racks'])])+"""
 <p>PairFold separately receives two committed bits a,b. At cut three it gives 3+a paths of 96 after two steps and 21−3b of 384 after three.</p>""",'native.txt')
 plate('primitive closure • countermodels','A correct numerical receiver can still refuse',graphic(5,mode=2,third=1),"""
 <h2>Three distinct obligations.</h2><p><b>Progress.</b> Up to the pending cut the stopped world shares every observation with a world that continues.</p>
 <p><b>Source.</b> An isomorphic replacement preserves every numerical reply, even under an adaptive strategy.</p>
 <p><b>Relative sign.</b> A and −A yield identical conjugation. Extra joint control would change what can be observed.</p>
 <div>Numerical evidence does not establish any of these physical premises. The proof links below refer to the pinned research checkout.</div>""",'Ledger.md')
 p.set_content('<!doctype html><meta charset=utf-8><title>Obelisk · The contact atlas</title>'+style+''.join(pages))
 assert p.evaluate('''()=>Array.from(document.querySelectorAll("aside")).every(e=>e.scrollHeight<=e.clientHeight+2)''')
 assert p.evaluate('''()=>Array.from(document.querySelectorAll("main")).every(e=>e.getBoundingClientRect().bottom<e.nextElementSibling.getBoundingClientRect().top)''')
 p.pdf(path='Plates.pdf',print_background=True,prefer_css_page_size=True)
 b.close()
