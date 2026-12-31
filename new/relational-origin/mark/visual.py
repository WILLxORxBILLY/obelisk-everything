"""Offline browser acceptance of numerical data and controls. Serialize vector plates."""
from fibres import *
from playwright.sync_api import sync_playwright
import os,shutil
def check(p):
    def fit():
        problem=p.evaluate("""()=>[...document.querySelectorAll('body,main,header,section,aside,nav,.row,.results')].filter(e=>e.scrollWidth>e.clientWidth+2).map(e=>e.id||e.tagName)""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{let r=t.getBBox(),s=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>s.width||r.y+r.height>s.height}).map(t=>t.textContent)""")
        assert not problem and not clip,(problem,clip)
    def export(id,name):
        fit()
        save('../evidence/mk-'+name+'.svg',p.locator('#'+id+' svg').evaluate("s=>new XMLSerializer().serializeToString(s)")+'\n')
    def choose(id,n):p.select_option('#'+id,str(n))
    export('deps','dependencies');export('graph','direct');export('signature','separated')
    export('live','contact');export('path','aux')
    p.click('#blind');export('graph','blind')
    p.click('#nest');export('graph','deeper')
    p.click('#extra');export('graph','synthesis')
    p.check('#erase');export('path','cleared')
    p.select_option('#word',index=1);export('path','commute')
    choose('pre',5);export('signature','threshold')
    p.select_option('#mode',index=6);export('live','switch')
    print('12 standalone SVG plates checked and compared')
    F=json.loads(Path('frames.json').read_text())
    panels=0
    for n in [2,4,6,8]:
        choose('mr',n)
        for i,t in enumerate(F[str(n)]['panels']):
            choose('pre',i)
            a,b,c=p.evaluate('mview()')
            assert (a,b)==(t['whole'],t['scalar'])
            assert (c==n)==(t['odd']==n)
            panels+=1
    p.click('#rival');fit()
    print(panels,'whole and scalar fibres match the frame census')
    T=json.loads(Path('twins.json').read_text())
    R=json.loads(Path('refine.json').read_text())
    for n in (6,8):
        choose('r',n);choose('cr',n)
        for t in [*R[str(n)]['samples'],R[str(n)]['success']]:
            assert p.evaluate('([n,X])=>partition(n,X)',[n,t['X']])==t['history']
        for off in (0,1):
            for m in range(8):
                actual=p.evaluate("""([d,m])=>{$('cf').selectedIndex=d;$('mode').selectedIndex=m;return contact()}""",[off,m])
                assert actual==json.loads(Path('controls.json').read_text())[str(n)][off*8+m][3:]
                fit()
        census=p.evaluate("""n=>{let J=data.twins[n].J,r={};for(let x=1;x<1<<n;x++){
         let h=mul(J,x);for(let y=1;y<1<<n;y++)if(dot(h,y)){
           let A=partition(n,[x,y]),k=A.findIndex(S=>S.some(v=>dot(v,v)))
           r[k]=(r[k]||0)+1
         }}return r}""",n)
        assert census==R[str(n)]['first'] and sum(census.values())==len(T[str(n)]['deck'])
        print(n,'all browser refinement counts',sorted(census.items()),'and 16 native controls matched')
    for i in range(3):
        result=p.evaluate("""i=>{$('word').selectedIndex=i;let n=i===0?6:8,t=data.wires[n][Math.max(0,i-1)],bad=0
         for(let x=0;x<t.paths.length;x++){let v=t.paths[x].at(-1)
          for(let a of t.actors.slice().reverse())v^=dot(mul(t.J,a),v)*a
          if(v!==x)throw Error('inverse')}
         for(let x=0;x<1<<n;x++){$('erase').checked=true;$('z').value=x;let P=transport(true);bad+=+(P.at(-1)!==x)
          if(!t.paths[x].every((z,j)=>P[j]===z))throw Error('forward')}
         return [t.paths.length,bad]}""",i)
        assert result==([1024,60] if i==0 else [256,0])
    print('Three words, 1536 full inverses, 576 cut traces matched')
    for width in [320,390,768,900,1180,1500]:
        p.set_viewport_size(dict(width=width,height=960))
        p.click('#extra');fit();p.click('#blind');fit()
        p.select_option('#word',index=0);p.check('#erase');p.select_option('#mode',index=7);fit()
    print('Six widths 320–1500. Plates scroll on narrow screens. All text in bounds')
    p.click('#last');p.click('#play');assert p.evaluate("val('stage')")==0
    p.wait_for_function("val('stage')===1");p.click('#play')
    p.click('#last');assert p.evaluate("val('stage')===H.length-1")
    p.click('#prev');p.click('#next');assert p.evaluate("val('stage')===H.length-1")
    p.click('#run');p.wait_for_function("val('tick')>14");p.click('#run')
    assert p.evaluate('timer===null')
    print('Split and transport playback, pause, step and stable controls passed')
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1180,height=920),reduced_motion='reduce')
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('../mark.html').read_text())
    assert not errors,errors
    if '--write' in sys.argv:p.screenshot(path='/workspace/scratch/a54/current.png',full_page=True)
    check(p)
    assert not errors,errors
    b.close()
