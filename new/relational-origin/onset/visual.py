"""Render offline, exercise every circuit and compare all displayed cuts to JSON."""
import os,sys,json,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
screens='--screens' in sys.argv
def snap(tag):
    if screens:p.screenshot(path='/workspace/scratch/p85/'+tag+'.png')
def fits():
    assert p.evaluate('document.documentElement.scrollWidth<=innerWidth+1')
    assert p.evaluate("""[...document.querySelectorAll('svg text')].every(t=>{
        let box=t.getBoundingClientRect(), r=t.ownerSVGElement.getBoundingClientRect();
        return box.left>=r.left-1&&box.right<=r.right+1&&box.bottom<=r.bottom+1&&box.top>=r.top-1})""")
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1360,height=868),reduced_motion='reduce')
    p.set_default_timeout(4500)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    for k in ['ring','choice']:
        p.set_content('<style>body{margin:0}</style>'+Path('../evidence/on-'+k+'.svg').read_text())
        fits();snap(k)
        assert p.evaluate("""()=>{let a=[...document.querySelectorAll('text')].map(t=>t.getBoundingClientRect());return !a.some((s,i)=>a.slice(i+1).some(t=>s.right>t.left&&s.left<t.right&&s.bottom>t.top&&s.top<t.bottom))}""")
    p.set_content(Path('../onset.html').read_text())
    assert not errors,errors
    p.click('#next');p.click('#next');fits();snap('lab')
    assert '−5' in p.inner_text('#graph')
    p.click('#play');p.wait_for_function('timer===null');assert p.input_value('#time')=='3'
    p.click('#prev');p.click('#home');p.click('#path button:nth-child(1)')
    assert '7' in p.inner_text('#graph')
    for bank in 'EU':
        p.select_option('#bank',bank);p.click('#tab1')
        expected=json.loads(Path('traces.json').read_text())[bank]['cycles']
        found=p.evaluate("""()=>Array.from({length:104},(_,i)=>{
           $('circuit').children[i].click();
           return [...$('trace').rows].map(r=>Array.from(r.cells,c=>c.textContent))
        })""")
        for path,rows in zip(expected,found,strict=True):
            assert len(rows)==len(path['frames'])
            for k,(f,row) in enumerate(zip(path['frames'],rows)):
                assert [int(s.replace('−','-'))for s in row[2:6]]==f['z']
                assert row[1]==(path['word'][k-1]if k else '—')
                assert row[-1]==['AB','AC','AT','BC','BT','CT'][((~f['g'])&63).bit_length()-1]
        with p.expect_download()as csv:p.click('#csv')
        assert len(csv.value.path().read_text().strip().splitlines())==105
        p.click('#tab0')
        p.set_viewport_size(dict(width=360,height=800))
        for mode in ['exact','short','grade','two','feed','relax','macro','stop']:
            p.select_option('#mode',mode)
            for j in range(p.locator('#alt option').count()):
                if p.is_visible('#alt'):p.select_option('#alt',str(j))
                p.evaluate('()=>{pos=current.word.length;paint()}')
                fits()
            if mode=='macro':
                p.click('#path button:nth-child(3)')
                assert 'misses' in p.inner_text('#message')
        p.click('#tab1');fits();p.click('#tab0')
    p.click('#tab2');fits()
    assert p.evaluate("""()=>{for(let m=3;m<=24;m++)for(let s of [1,-1])for(let d of [1,-1]){
        $('size').value=m;$('size').oninput();$('sign').value=s;$('direction').value=d;
        $('phase').value=m;ring();
        if(+$('viable').rows[0].cells[2].textContent!==(m%2?1:1+s))return false
        if($('ringtext').textContent.includes('Exact')!==(s*(d**m)===1))return false
        if($('ringboard').querySelectorAll('circle').length!==m+1)return false
    }return true}""")
    fits()
    for key in ['rexport','json']:
        with p.expect_download()as x:p.click('#'+key)
        assert x.value.path().stat().st_size>1000
    assert not errors,errors
    print('Offline Chromium, both banks, 208 complete circuit rows checked at every cut, 8 modes, 88 ring tests, SVG/CSV/JSON downloads, 360 px and desktop, 2 plates OK')
    b.close()
