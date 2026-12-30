"""Regenerate the offline explorer and verify it against the pinned finite audits."""
from pathlib import Path
from playwright.sync_api import sync_playwright
from pypdf import PdfWriter,PdfReader
from io import BytesIO
from itertools import combinations
import json, re
ev=Path('evidence')
ev.mkdir(exist_ok=True)
load=lambda path: json.loads(Path(path).read_text())
choices=load('spine/data.json')['choices']
switches=load('closure/switch.json')
data=dict(switches=switches,slots=choices)
text=Path('template.html').read_text().replace('__DATA__',json.dumps(data,separators=(',',':')))
Path('index.html').write_text(text)
formulas=[
 ('The condition at the interface','One stable relation must contain a permitted initial code throughout each cell of one finite read panel.'),
 ('Σₓ (2<sup>kₓ</sup> bₓ − aₓ) = 0  ⇔  finite closure','k is the binary rank loss, a counts neighboring rows and b counts their restrictions to probes missed by x.'),
 ('W = span {u + v  |  Du = Dv,  u and v attainable}','A probe column c preserves every old positive term identity exactly when c annihilates W.'),
 ('Fₐ(x) = B(a,x) (x + a)','A fixed word survives on an affine flat C. Outside C every possible future demand on the old input must be constant for the live profile to suffice.'),
 ('⋂ₑ closure {r(x)  |  code e fails on x} = ∅','Test the whole binary cube for finite expressions. Test only attained streams for unrestricted prefix tables that must stop on every real input.'),
 ('3d + 2 codes   ·   3ᵈ requests','d independent triples give a sharp obstruction for this comparison interface. Every proper set of requests succeeds.'),
 ('S(a,b) = 1  ⇔  some input survives a, then the word, then b','Equality of these bits for every pair of actors is equivalent to equality under arbitrary composition.')]
def setup(p,i):
    p.evaluate('(i)=>{mode=i;sw=1;col=1;mask=8;fut=3;n=8;tail=0;requests=511;slot1=1;slot2=4;draw()}',i)
def all_checked(p):
    # Ground-truth minimum from independent affine-flat certificates.
    flats=load('dictionary/evidence/data.json')['spaces'][0]['flats']
    mins=p.evaluate('pool.map(x=>x.map(y=>y===null?-1:y.w.length))')
    for mask in range(16):
        for fut in range(4):
            ans=[]
            for f in [dict(mask=15,codim=0)]+flats:
                C=f['mask']
                if mask&~C:continue
                if any((i^j)&fut for i,j in combinations(range(4),2) if not (C>>i&1 or C>>j&1)):continue
                if any(all(not (C>>i&1) or (a&i).bit_count()%2==mask>>i&1 for i in range(4)) for a in range(4)):
                    ans.append(f['codim'])
            assert mins[mask][fut]==min(ans,default=-1),(mask,fut)
    # Verify every rendered assignment count, not only the endpoints.
    setup(p,5)
    z=p.evaluate("""()=>Array.from({length:512},(_,i)=>{requests=i;draw();return parseInt(document.querySelector('.rule').textContent.replaceAll(',',''))})""")
    assert z==choices['solutions']
    setup(p,2)
    for col in range(8):
        out=p.evaluate("""c=>{col=c;draw();return [...document.querySelectorAll('tbody tr')].map(row=>row.lastElementChild.textContent)}""",col)
        assert out==[' / '.join(str((m&col).bit_count()%2) for m in ab) for ab in ((1,4),(2,7),(3,6))]
    setup(p,1)
    for s,key in enumerate(('Original','Switched')):
        v=p.evaluate("""s=>{sw=s;draw();return [...document.querySelectorAll('svg rect')].map(r=>+r.textContent.slice(-1))}""",s)
        assert v==[(m>>j)&1 for m in switches[key]['row_masks'] for j in range(28)]
    setup(p,4)
    for t in (0,1):
        for n in range(1,19):
            u=p.evaluate("""([t,v])=>{tail=t;draw();shift(v);return [...document.querySelectorAll('tbody tr')].map(r=>[...r.children].map(d=>d.textContent))}""",[t,n])
            assert {v[2] for v in u}=={'1','0'}
            for x,r,k in u:
                assert int(x)%2==int(k)
                assert r==''.join(str(int((int(x)==i) if not t else (int(x)<=i and int(x)%2==1))) for i in range(n))
with sync_playwright() as pl:
    b=pl.chromium.launch(executable_path='/usr/bin/chromium',args=['--no-sandbox'])
    p=b.new_page(viewport=dict(width=1240,height=930))
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.route('**/*',lambda r:r.abort())
    p.set_content(text)
    p.locator('#tab1').click()
    p.locator('#after').click()
    assert 'Both inputs agree' in p.locator('.note').inner_text()
    p.locator('#tab2').click()
    p.locator('#edge2').click()
    assert 'survives' in p.locator('.note').inner_text()
    p.locator('#tab3').click()
    p.locator('#or').click()
    assert 'No word' in p.locator('.note').inner_text()
    p.locator('#and').click()
    p.locator('#future3').click()
    assert 'in isolation' in p.locator('.note').inner_text()
    p.locator('#tab4').click()
    p.locator('#tail').click()
    p.locator('#depth').press('ArrowRight')
    assert p.locator('#depthval').inner_text()=='6'
    p.locator('#tab5').click()
    p.locator('#drop').click()
    assert 'choice is 11' in p.locator('.note').inner_text()
    p.mouse.move(1,1)
    all_checked(p)
    p.locator('#tab6').click()
    p.locator('#select1').select_option('0')
    assert p.locator('#select1').input_value()=='0'
    p.locator('#swap').click()
    assert p.locator('#select2').input_value()=='4'
    marks=p.evaluate("""()=>bank.map((x,i)=>[x.name,x.v,stamp(i).flat()])""")
    assert len(marks)==len({tuple(s) for _,_,s in marks})==17
    assert marks[1][0]=='A' and marks[4][0]=='AA'
    for name,v,stamp in marks:
        def run(x,word):
            for a in word:
                x=0 if x==a or not x else x^a
            return x
        word=[] if name=="id" else [' ABC'.index(a) for a in name]
        assert v==[run(x,word) for x in range(4)]
        assert stamp==[any(run(x,[a]+word+[b]) for x in range(1,4)) for a in range(1,4) for b in range(1,4)]
    cells=p.evaluate("""()=>bank.flatMap((_,i)=>bank.map((_,j)=>{slot1=i;slot2=j;draw();return [...document.querySelectorAll(".answer")].map(x=>x.textContent)}))""")
    assert cells==[[str(a)+' / '+str(b) for a,b in zip(u,v)] for _,_,u in marks for _,_,v in marks]
    print('All 289 pairs checked against direct action on every initial profile.')
    print(b.version,'offline. Two matrices, 8 probe vectors, 64 production settings, 36 finite inspections and 512 request families verified.')
    for w in (1240,970,810,790,390,320):
        p.set_viewport_size(dict(width=w,height=850))
        for i in range(7):
            setup(p,i)
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),(w,i)
            if w in (390,1240):
                p.screenshot(path=str(ev/f'view-{w}-{i}.png'),full_page=True)
    p.set_viewport_size(dict(width=1240,height=1050))
    p.add_style_tag(content="""nav{display:none} .meta{border-bottom:1px solid #648188;padding-bottom:14px}
      h1{font-size:34px;margin:12px 0}.hero{margin-top:10px}#plate{min-height:0}
      #theorem {padding:15px 22px;background:#173846;color:white;border-radius:10px;margin:14px 0;}
      #theorem strong{font:24px/1.3 Georgia,serif}#theorem div{font-size:15px;color:#e0f6ed;margin-top:5px}
      .dep button{padding:12px 16px}svg{max-height:260px}""")
    p.evaluate("document.querySelector('footer').insertAdjacentHTML('beforebegin','<div id=theorem></div>')")
    pdf=PdfWriter()
    for i,(f,g) in enumerate(formulas):
        setup(p,i)
        p.evaluate("([f,g])=>{document.getElementById('theorem').innerHTML='<strong>'+f+'</strong><div>'+g+'</div>'}",[f,g])
        h=p.evaluate("Math.ceil(document.querySelector('main').getBoundingClientRect().height)")
        assert h<=1050,(i,h)
        p.screenshot(path=str(ev/f'plate-{i+1}.png'),clip=dict(x=0,y=0,width=1240,height=h))
        page=PdfReader(BytesIO(p.pdf(width='1240px',height='1050px',print_background=True)))
        assert len(page.pages)==1
        pdf.add_page(page.pages[0])
    pdf.add_metadata({'/Title':'Obelisk | When a question can run'})
    pdf.write(ev/'plates.pdf')
    assert len(PdfReader(ev/'plates.pdf').pages)==7
    assert not errors,errors
    print('Controls and widths 320, 390, 790, 810, 970, 1240 passed. Seven static plates and one seven-page PDF.')
    b.close()
