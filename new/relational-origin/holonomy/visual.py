"""Offline proof inspection and interactive controls, including all charge masks."""
import os,sys,json,shutil,csv,tempfile
from pathlib import Path
from playwright.sync_api import sync_playwright
screens='--screens'in sys.argv
def fits():
    assert p.evaluate("document.documentElement.scrollWidth<=innerWidth+1")
    assert p.evaluate("""[...document.querySelectorAll('svg text')].every(t=>{
        let b=t.getBoundingClientRect(),r=t.ownerSVGElement.getBoundingClientRect();
        return b.left>=r.left-1&&b.right<=r.right+1&&b.bottom<=r.bottom+1&&b.top>=r.top-1})""")
def shot(name):
    if screens:p.screenshot(path='/workspace/scratch/p95/'+name+'.png',full_page=True)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1280,height=860),reduced_motion='reduce')
    p.set_default_timeout(5200)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    for k in ['diamond','sign']:
        p.set_content('<style>body{margin:0}</style>'+Path('../evidence/holonomy-'+k+'.svg').read_text())
        shot(k);fits()
        assert p.evaluate("""()=>{let a=[...document.querySelectorAll('text')].map(t=>t.getBoundingClientRect());return !a.some((s,i)=>a.slice(i+1).some(t=>s.right>t.left&&s.left<t.right&&s.bottom>t.top&&s.top<t.bottom))}"""),k
    p.set_content(Path('../holonomy.html').read_text())
    assert not errors,errors
    shot('lab');fits()
    for bank in 'EU':
        p.select_option('#bank',bank)
        data=json.load(open('relay.json'))[bank]
        for mode in ['guard','alternate']:
            p.select_option('#circuit',mode)
            assert p.evaluate('run.map((f,i)=>go(i))')==[[f['src'],f['dst']]for f in data]
        for i in range(10):
            p.click(f'button[data-i="{i}"]')
            assert p.evaluate("""()=>{
              let a=twins[pair], b=DATA.pentagons[bank].find(o=>o.step===a.twin);
              return a.bit!==b.bit&&a.gram.every((r,j)=>r===b.gram[j]&&Math.abs(a.word[j])===Math.abs(b.word[j])) &&
                 [a,b].every(z=>run.find(f=>f.stage==='move'&&f.n===z.step).reply===1-z.bit)}""")
            fits()
        p.locator('.follow').first.click()
        old=p.inner_text('#cards');signs=p.locator('#cards svg text').all_text_contents();p.check('#flip')
        assert p.inner_text('#cards')!=old
        p.click('#reverse');assert p.locator('#cards svg text').all_text_contents()[5::12]==signs[5::12]
        p.click('#reset');p.click('#start');p.click('#jump')
        assert p.evaluate("run[step].stage==='write'")
        with p.expect_download()as download:p.click('#save')
        with open(download.value.path())as f:
            rows=list(csv.DictReader(f))
            assert len(rows)==109 and all(int(r['cut'])==k and int(r['M'])==data[k]['word'][6]for k,r in enumerate(rows))
    p.evaluate('go(108)');p.click('#play');p.wait_for_function('step===9');p.click('#play')
    assert p.evaluate('timer===null')
    assert p.evaluate('Array.from({length:128},(_,i)=>mask(i)).every(([a,b,c,d])=>a===b&&c===d)')
    p.click('#none');assert p.input_value('#mask')=='0'
    p.click('#example');assert p.input_value('#mask')=='16'
    for m in json.load(open('unions.json')):
        p.select_option('#reporter',m);fits()
    p.select_option('#reporter','0011');p.select_option('#bank','E')
    for w in [768,390,320]:
        p.set_viewport_size(dict(width=w,height=780));fits()
        if w==390:shot('mobile')
    assert not errors,errors
    print('Offline E/U, 436 grants, 20 twin pairs, 128 masks, all reporters, playback, CSV, two plates and four viewport sizes OK')
    b.close()
