"""Offline functional checks for report 05. Run after build.py."""
import csv
from fractions import Fraction
from itertools import product
from pathlib import Path
import shutil
from xml.etree import ElementTree as ET

from playwright.sync_api import sync_playwright

HERE = Path(__file__).resolve().parent


def verify(page):
    errors = []
    page.on('request', lambda req: errors.append(req.url))
    page.on('pageerror', lambda e: errors.append(str(e)))
    html = (HERE/'index.html').read_text()
    assert '@@' not in html
    plates = sorted(HERE.glob('*.svg'))
    assert len(plates) == 11
    for svg in plates:
        fig = svg.read_text().strip()
        assert ET.fromstring(fig).tag.endswith('svg') and fig in html
    page.set_content(html)
    page.set_default_timeout(6000)
    run, loc = page.evaluate, page.locator
    assert not errors, errors
    run('document.querySelectorAll("details").forEach(e=>e.open=true)')
    for width in (1200, 960, 820, 705, 390, 320):
        page.set_viewport_size({'width': width, 'height': 960})
        assert run('document.documentElement.scrollWidth <= innerWidth'), width
        assert run("""[...document.querySelectorAll('svg text')].every(e=>{
            const b=e.getBBox(),v=e.ownerSVGElement.viewBox.baseVal;
            return b.x>=0 && b.y>=0 && b.x+b.width<=v.width && b.y+b.height<=v.height
        })"""), width
    page.set_viewport_size({'width': 1200, 'height': 960})
    for c in range(13):
        values = run('c=>{$("extra").value=c;bitBounds();return [...$("bound").rows].map(r=>r.cells[1].textContent)}',c)
        assert values == ['× '+format(2**c,','), format(2**(c+1),','), str(c+1), str(c+4), '≤ b₀ + '+str(c), '≥ b₀ + '+str(c+1)]
    test = run("""()=>Array.from({length:512},(_,i)=>{
        const s=[i>>6,(i>>3)&7,i&7];setTriple(s);
        const read=t=>+$(t).textContent.replaceAll(',','');
        return [calculate(s),read('ff'),read('rr'),read('paired'),read('excess'),+$('balance').disabled,+document.querySelector('.cursor').getAttribute('x')];
    })""")
    for s,(result,f,r,paired,excess,disabled,cursor) in zip(product(range(8),repeat=3),test,strict=True):
        y=result['y']
        assert 0<y<=16*17*19*23 and y%16==0
        for p,si,q in zip([17,19,23],s,result['sizes'],strict=True):
            assert p*q == y+si
        z=s[0]+s[1]-s[2]
        assert (f,r,paired,excess)==((-z)%16,z%16,16*(z!=0),16*(z!=0)+2*sum(s))
        assert disabled == (s[0]+s[1]>7)
        assert cursor==46+26*(z%16)
        for i,side in enumerate(result['sides']):
            expected=[1,3,9] if not i else [15,13,7]
            total=sum(u*v for u,v in zip(expected,result['sizes']))
            assert side == dict(input=total,take=expected,rounded=total+(f,r)[i],penalty=(f,r)[i])
    loc('#miss').click()
    assert loc('#paired').inner_text()=='16'
    loc('#balance').click()
    assert loc('#paired').inner_text()=='0'
    cases=run("""()=>Array.from({length:81},(_,i)=>{
        filters.forEach((id,j)=>$(id).selectedIndex=Math.floor(i/3**(3-j))%3);
        $('mass').selectedIndex=i%3;ledger();
        return ['count','weight','parity','support','fraction','answer'].map(k=>$(k).textContent);
    })""")
    for cfg,shown in zip(product('*01','*01','*01',[0,1,3]),cases,strict=True):
        *filters,w=cfg
        count=[0,0]
        weight=[0,0]
        for vals in product((0,1),repeat=3):
            if all(test in ('*',str(v)) for test,v in zip(filters,vals)):
                u,v,e=vals
                count[u^v^e]+=1
                weight[u^v^e]+=w if e else 3
        expected=[count,weight,[k%2 for k in count],[int(k>0) for k in count]]
        assert shown[:4]==[', '.join(map(str,x)) for x in expected]
        assert shown[4]==(str(Fraction(weight[1],sum(weight))) if sum(weight) else 'undefined')
        assert shown[5]==('Both values possible' if min(count) else 'Forced to '+str(int(count[1]>0)))
    loc('#clear').click()
    for expected in (8,4,2,1):
        assert loc('#historyRows tr.pos').count()==expected
        if expected>1:
            loc('#minority').click()
    assert loc('#minority').is_disabled()
    with (HERE.parent/'evidence/scaling.csv').open() as f:
        frozen=[{k:int(v) for k,v in r.items()} for r in csv.DictReader(f)]
    for i,r in enumerate(frozen):
        data,table,cost,xs=run("""i=>{$('row').value=i;measure();return [rows[i],
          [...$('costs').rows].map(q=>[1,2].map(j=>+q.cells[j].textContent.replaceAll(',',''))),
          +$('certified').textContent,[...document.querySelectorAll('#measure .cursor')].map(x=>+x.getAttribute('x1'))]}""",i)
        assert all(data[k]==v for k,v in r.items())
        assert table==[[r[k],r[k+'_bits']] for k in ('lower','optimal','guard','old')]
        assert cost==r['guard_bits']-r['lower_bits']
        assert xs==[62+360*r['delays']/32]*4
        assert r['optimal']==4096+1536*r['delays']
    trials=run("""()=>Array.from({length:512},(_,i)=>{
        offer(1+(i>>6),1+((i>>3)&7),1+(i&7));return $('verdict').textContent
    })""")
    for (x,y,z),verdict in zip(product(range(1,9),repeat=3),trials,strict=True):
        assert verdict.startswith('Accepted')==(x==y and z<=2*x)
        assert ('unique' in verdict)==(x==y==z==1)
    for button,phrase in [('least','unique minimum'),('other','4 codes · 2 live bits'),('reject','Rejected')]:
        loc('#'+button).click()
        assert phrase in loc('#verdict').inner_text()
    steps=run("""()=>Array.from({length:16},(_,i)=>{
        const p=shift(4,i>>1,i&1);
        return [p.next,p.d,back(4,p.next,i&1,p.d),back(4,p.next,1-(i&1),p.d)]
    })""")
    for (k,a),step in zip(product(range(8),range(2)),steps,strict=True):
        assert step==[4*a+k//2,k%2,k,None]
    for n in (2,4,20):
        k=2**(n-1)-1
        run('n=>{$("n").value=n;restart()}',n)
        loc('#last').click()
        old=loc('#active').inner_text()
        for a in (1,0,0,1):
            loc(f'[data-letter="{a}"]').click()
            loc('#advance').click()
            k=a*2**(n-2)+k//2
            assert loc('#active').inner_text().startswith(format(k,',')+' ·')
        for _ in range(4):
            loc('#undo').click()
        assert loc('#active').inner_text()==old and loc('#undo').is_disabled()
    assert not errors, errors


if __name__=='__main__':
    with sync_playwright() as pw:
        browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
        verify(browser.new_page(offline=True))
        browser.close()
    print('PASS · offline · 6 widths, 11 SVGs, 13 budgets, 512 paired tests, 81 conditioned ledgers, '
          '9 Rust measurements, 512 certificate proposals, 16 forward and 32 inverse checks, 3 stack replays')
