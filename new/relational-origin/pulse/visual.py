"""Verify every displayed run, age, scalar, causal price, and portable SVG plate."""
from prices import *
from playwright.sync_api import sync_playwright
import os,shutil

def check(p):
    def fit():
        err=p.evaluate("""()=>[...document.querySelectorAll('body,main,section,aside,figure,button,.row,.controls')].filter(t=>t.scrollWidth>t.clientWidth+2).map(t=>[t.nodeName,t.id,t.scrollWidth,t.clientWidth])""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{let r=t.getBBox(),s=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>s.width||r.y+r.height>s.height}).map(t=>t.textContent)""")
        assert not err and not clip,(err,clip)
    def select(k,x):p.select_option('#'+k,str(x))
    def export(k,name):
        fit()
        t=p.locator('#'+k+' svg').evaluate("s=>new XMLSerializer().serializeToString(s)")+'\n'
        save('../evidence/pu-'+name+'.svg',t)
    export('call','swap');export('risk','fixed');export('slots','full');export('scalar','read')
    p.click('#toggle');export('risk','later')
    p.click('#wrap');export('slots','wrap')
    select('rank',1);select('frame',1);p.click('#route');export('risk','cycle')
    select('trial','zero');export('call','zero')
    p.click('#silent');export('call','omit')
    p.click('#stale');export('call','stale')
    export('law','long');p.click('#change');export('law','short')
    assert p.evaluate('lengths()[1]===25 && lengths()[3]===0')
    p.click('#change');assert p.evaluate('lengths()[1]===35 && Math.abs(lengths()[3]-88/35433)<1e-12')
    print('Twelve portable mathematical plates and the exact overrun checked')
    ledger=json.loads(Path('cases.json').read_text())
    data=json.loads(Path('prices.json').read_text())
    calls=[json.loads(s)for s in Path('bridge.jsonl').read_text().splitlines()]
    S=W=T=0
    for k,D in enumerate(data):
        select('rank',k)
        for f,F in enumerate(D['frames']):
            select('frame',f)
            for r in ledger[k]:
                if r['frame']!='EU'[f]:continue
                select('trial',r['trial'])
                assert p.evaluate('call()')==r
                FOUT=p.locator('#call').inner_text()
                assert ('PASS' if r['accepted']else 'REJECT') in FOUT
                fit()
            for suffix in ['noisy','']:
                select('stream',suffix)
                rows=[r for r in calls if r[2]=='EU'[f]+str(D['rank'])+suffix]
                output=p.evaluate("()=>series().map((r,i)=>{el('index').value=i;return scalar()})")
                for r,y in zip(rows,output,strict=True):
                    _,_,_,a,b,c,o,e,t=r
                    assert y==[product(F,a,b),o,o,e]
                    S+=1
            for row in D['rows']:
                w=row['window']
                got=p.evaluate("""d=>{el('d').value=d;el('epoch').value=1;windowView();
                  return seq(+el('epoch').max).map(i=>{el('epoch').value=i+1;return windowView()})}""",row['d'])
                assert got==([[m[str(v)] for v in F]for m in w+w[:1]]if w else [[]])
                W+=len(got);fit()
                for mode in ['fixed','react','cycle','see']:
                    risk=p.evaluate("""([a,d])=>{el('attack').value=a;el('rd').value=d;return challenge()}""",[mode,row['d']])
                    assert risk==dict(fixed=row['K'],react=1,cycle=D['cycles'],see=1)[mode];T+=1
    print('68 declared root trials,',S,'native scalars,',W,'batch views and',T,'challenge choices checked')
    for width in (320,390,768,890,1180,1500):
        p.set_viewport_size(dict(width=width,height=920))
        select('trial','silentOp');select('stream','noisy');select('attack','fixed');fit()
        select('trial','relocate');select('attack','cycle');p.click('#wrap');fit()
    print('Six widths 320–1500 with no clipping or horizontal overflow')
    p.click('#run');p.wait_for_function("num('phase')===1");p.click('#run');assert p.evaluate("timer===null")
    p.click('#next');p.click('#see');assert p.evaluate("num('phase')===3")
    p.click('#next');assert p.evaluate("num('phase')===4")
    p.click('#flip');assert p.evaluate("scalar()[2]!==scalar()[3]")
    p.click('#reset');p.click('#inc');assert p.evaluate("num('epoch')===2")
    print('Playback, pause, capture, reverse cut, next error and batch reset passed')
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1180,height=920),reduced_motion='reduce')
    p.set_default_timeout(6000)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('../pulse.html').read_text())
    assert not errors,errors
    check(p)
    assert not errors,errors
    b.close()
