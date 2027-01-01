"""Offline browser assertions, exhaust selectors and export deterministic SVG plates."""
from closure import *
from playwright.sync_api import sync_playwright
import shutil,os
def check(p):
    def fit():
        bad=p.evaluate("""()=>[...document.querySelectorAll('main,header,body,footer,section,nav,.row,.results,aside')].filter(e=>e.scrollWidth>e.clientWidth+2).map(e=>[e.id,e.tagName,e.scrollWidth,e.clientWidth])""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{let r=t.getBBox(),s=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>s.width||r.y+r.height>s.height}).map(t=>t.textContent)""")
        assert not bad and not clip,(bad,clip)
    def plate(name,tag):
        fit()
        save('../evidence/en-'+tag+'.svg',p.locator('#'+name+' svg').evaluate('s=>new XMLSerializer().serializeToString(s)')+'\n')
    def select(k,n):p.select_option('#'+k,index=n)
    def click(k):p.click('#'+k)
    plate('route','genuine');plate('graph','star');plate('bridge','volume');plate('tape','phase');plate('deps','ledger')
    select('event',2);plate('route','shadow');select('event',3);plate('route','lap')
    click('mix');plate('graph','mixed');click('quiet');plate('graph','silent')
    click('add4');plate('tape','four')
    plate('shiftd','shift');select('pairmode',1);plate('shiftd','shifted')
    for f,k,m in times(range(2),range(2),range(3)):
        data=p.evaluate("([f,k,m])=>{$('roster').selectedIndex=f;$('recoded').checked=!!k;$('pairmode').selectedIndex=m;return shifts()}",[f,k,m])
        assert data==[(100 if k else 3)^(9 if m==1 else 0),9 if m==1 else 0,int(m!=1)]
        fit()
    plate('pulse','pulse');select('source',1);plate('pulse','copied')
    for i,k,j in times(range(4),range(2),range(3)):
        v=p.evaluate("([i,k,j])=>{$('held').value=i;$('source').selectedIndex=k;$('stage').selectedIndex=j;return pulse()}",[i,k,j])
        x,y=ring[i],ring[(i+1)%4]
        d=x^y^32;u=35 if B[x][3]else 3
        assert v==[d,u,u^32,u^(d if j==1 else 0),int(d>0 and j==1)]
        fit()
    for i,j in times(range(4),range(5)):
        v=p.evaluate("([i,j])=>{$('edge').value=i;$('event').selectedIndex=j;return service()}",[i,j])
        assert v==[[64,32,64,32][i],1-i%2,(1-i%2)^(j in [1,2]),int(j in (1,3,4))]
        fit()
    for a,b,m,w in json.loads(Path('closure.json').read_text())['pairs']:
        v=p.evaluate("([a,b])=>{$('A').value=P.findIndex(r=>r.join()==a.join());$('V').value=Q.findIndex(r=>r.join()==b.join());return graph()}",[a,b])
        assert v==[m,w.bit_length()-1]
        fit()
    for l,k,j in times(range(2),range(2),range(4)):
        assert p.evaluate("([l,k,j])=>{$('bank').selectedIndex=l;$('path').selectedIndex=k;$('access').selectedIndex=j;return volume()}",[l,k,j])==[236,230,96,0][j]
        fit()
    for extra,n,m,bad in json.loads(Path('taps.json').read_text())['cuts']:
        assert p.evaluate("a=>{tapset(a);return archive()}",extra)==[n,m]
        fit()
    assert p.evaluate("""()=>seq(512).every(j=>{seek(j);return $('position').textContent===fmt(j)&&$('tape').textContent.includes('Volume 204'+D.bridge.joined[j])})""")
    print('Checked 12 shift cases, 24 pulse windows, 20 causal windows, 16 parent choices, 16 access modes, 32 tap sets and 512 phase selections')
    click('loop');assert p.evaluate("val('pos')===216");click('back');click('forth')
    for width in (320,390,768,885,1180,1500):
        p.set_viewport_size(dict(width=width,height=920))
        select('event',4);select('bank',0);click('one');click('bare');fit()
    select('edge',0);click('play');p.wait_for_function("val('edge')===1");click('play')
    assert p.evaluate("timer===null")
    print('Six layouts passed from 320 to 1500 px, playback, no offline errors, fourteen static plates')
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1180,height=920),reduced_motion='reduce')
    errors=[];p.on('pageerror',lambda err:errors.append(str(err)))
    p.set_default_timeout(6500)
    p.set_content(Path('../enable.html').read_text())
    assert not errors,errors
    if '--write' in sys.argv:p.screenshot(path='/workspace/scratch/a62/page.png',full_page=True)
    check(p)
    assert not errors,errors
    b.close()
