"""Offline proof inspection and interactive controls, including all omission masks."""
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
    if screens:p.screenshot(path='/workspace/scratch/p92/'+name+'.png',full_page=True)
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1280,height=860),reduced_motion='reduce')
    p.set_default_timeout(5200)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    for k in ['roles','maps']:
        p.set_content('<style>body{margin:0}</style>'+Path('../evidence/bearing-'+k+'.svg').read_text())
        shot(k);fits()
        assert p.evaluate("""()=>{let a=[...document.querySelectorAll('text')].map(t=>t.getBoundingClientRect());return !a.some((s,i)=>a.slice(i+1).some(t=>s.right>t.left&&s.left<t.right&&s.bottom>t.top&&s.top<t.bottom))}"""),k
    p.set_content(Path('../bearing.html').read_text())
    shot('lab');assert not errors,errors
    for t in 'EU':
        p.select_option('#bank',t)
        for mode in ['orbit','fork','untyped']:
            data=json.load(open(mode+'.json'))[t];L=data['open']+data['work']
            p.select_option('#route',mode)
            assert p.evaluate("""()=>run.map((a,k)=>{go(k);return [a.at,a.src,a.dst,a.h,a.g,$('facts').innerText.includes(A[a.src]+' → '+A[a.dst])]})""")==[[a['at'],a['actor'],a['owner']+7,a['h'],a['g'],True]for a in L]
            assert len(set(p.evaluate("()=>range(7).map(()=>{$('diag').click();return run[i].at})")))==7
            p.click('#swap');fits()
            with p.expect_download()as dl:p.click('#csv')
            with dl.value.path().open() as f:
                rows=list(csv.DictReader(f));assert len(rows)==len(L)
                assert [int(r['x'])for r in rows]==[a['x']for a in L]
            print(t,mode,len(L),'calls, seven diagonals and CSV OK')
        assert p.evaluate("""()=>[...$('pair').children].map((v,k)=>{let q=$('pair').children[k];q.click();let u=run[i];$('hide').click();let bad=$('facts').innerText.includes('withheld');$('twin').click();let a=run[i];$('hide').click();return bad&&a.scalar!==u.scalar&&a.gram.join()==u.gram.join()&&(a.src!==u.src||a.dst!==u.dst)})""")==[True]*10
    masks=p.evaluate("""()=>range(128).map(k=>{document.querySelectorAll('#toggles input').forEach((c,j)=>c.checked=bit(k,j));repair();return [...$('repair').querySelectorAll('b')].map(v=>v.textContent)})""")
    for k,v in enumerate(masks):assert v==[str(88+k.bit_count()),'49 / 49','yes'if k&1 else'no','yes'if k&126==126 else'no'],(k,v)
    p.click('#none');p.click('#all');p.click('#launch');p.click('#next');p.click('#prev')
    p.select_option('#speed','130');p.click('#play');p.wait_for_function('i>0');p.click('#play')
    for w in (768,390,320):
        p.set_viewport_size(dict(width=w,height=780));p.click('#diag');fits()
        if w==390:shot('mobile')
    assert not errors,errors
    print('Both vector plates, all 20 matched pairs, 128 silent subsets, player and responsive layouts OK')
    b.close()
