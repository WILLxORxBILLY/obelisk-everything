"""Replay the offline explorer using a Python oracle distinct from the page JS."""
from render import *
import shutil,os
from playwright.sync_api import sync_playwright

def check(p):
    def fit():
        bad=p.evaluate("""()=>[...document.querySelectorAll('main,header,body,footer,section,nav,.tools,.result')].filter(e=>e.scrollWidth>e.clientWidth+2).map(e=>[e.id,e.tagName,e.scrollWidth,e.clientWidth])""")
        clip=p.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{let r=t.getBBox(),s=t.ownerSVGElement.viewBox.baseVal;return r.x<0||r.y<0||r.x+r.width>s.width||r.y+r.height>s.height}).map(t=>t.textContent)""")
        assert not bad and not clip,(bad,clip)
    def capture(id,tag):
        fit()
        save('../evidence/pa-'+tag+'.svg',p.locator('#'+id+' svg').evaluate('s=>new XMLSerializer().serializeToString(s)')+'\n')
    ncuts=0
    for t,m,flip,hold in product(ROSTER,range(6),[False,True],[False,True]):
        r=p.evaluate("""([b,m,f,h])=>{
          el('bank').value=b;el('mode').selectedIndex=m;el('flip').checked=f;el('lock').checked=h;
          let r=init()
          r.answers=r.rows.map((_,i)=>{render(i);return [...document.querySelectorAll('#out strong')].map(x=>x.textContent==='Yes')})
          return r
        }""",[t,m,flip,hold])
        w=scripts[m]
        if hold:w=w[:next((i for i,e in enumerate(w) if e[1]==W),len(w))]
        rows,goal=example(t,w,flip)
        assert r['rows']==rows and r['goal']==goal and r['blocked']==(len(w)!=len(scripts[m]))
        for i,row in enumerate(rows):
            v=w[:i]
            assert r['answers'][i]==[any(b==A for b,c in v),incoming(v)[0],(A,X) in v,[x for x,g in row]==[x for x,g in goal],row==goal]
            ncuts+=1
        if t=='E'and not flip and not hold:capture('route',['direct','relay','exchange','exchange2','bypass','repeat'][m])
        if t=='E'and m==4 and flip and not hold:capture('route','flip')
        if t=='E'and m==4 and not flip and hold:capture('route','hold')
    count=0
    for t in ROSTER:
        actual=p.evaluate("""t=>{
          el('bank').value=t;let a=[]
          for(let w=0;w<data.words.length;w++)for(let i=0;i<8;i++){
            el('word').value=w;el('pos').value=i;gate(true)
            for(let j=0;j<el('helper').options.length;j++){
              el('helper').value=j;a.push(gate()[4])}}
          return a
        }""",t)
        want=[]
        for w in WIDE:
            v=start(t)
            actors=[pin(t)[0].index(h)for h in H]
            for n in w:
                a=actors[n]
                u=trace(v,[(a,X)])
                for j in actors:
                    if B[v[X][0]][v[j][0]] and a!=j:want.append([[u[i][0],u[i][1]&1]for i in [a,X,W,j]])
                v=u
        assert actual==want
        count+=len(want)
    capture('gate','gate')
    capture('plane','plane')
    for j in [1,2,1]:p.click(f'[data-t="{j}"]')
    assert 'Current target q.' in p.inner_text('#prefix')
    p.click('#clear')
    p.select_option('#mode',index=4)
    p.uncheck('#lock');p.uncheck('#flip')
    p.click('#run')
    p.wait_for_function("()=>+el('scrub').value>0")
    p.click('#run')
    p.click('#prev')
    assert p.input_value('#scrub')=='0'
    p.click('#next')
    assert p.input_value('#scrub')=='1'
    for w in [320,390,600,760,1010,1600]:
        p.set_viewport_size(dict(width=w,height=830));fit()
    print('Checked',ncuts,'cuts across 48 controls and',count,'signed relays. Plane, playback, 10 SVGs, 6 viewport widths passed.')
with sync_playwright() as pw:
    br=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=br.new_page(offline=True,viewport=dict(width=1100,height=960))
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_default_timeout(30000)
    p.set_content(Path('../passage.html').read_text())
    check(p)
    assert not errors,errors
    br.close()
