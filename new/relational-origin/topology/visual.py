"""Offline regression of the interactive traversal, receipts and vector figures."""
from playwright.sync_api import sync_playwright
from pathlib import Path
from tours import make,repair,cycles,service
from bank import contact,site,start
import os,sys,shutil
root=Path('..').resolve()
def check(page):
    def fit():
        wide=page.evaluate("""() => [...document.querySelectorAll('body,main,section,.controls,.panel,button,select')].filter(x=>x.scrollWidth>x.clientWidth+2).map(x=>x.id||x.nodeName)""")
        assert not wide,wide
        clipped=page.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(x=>{
          const a=x.getBBox(),b=x.ownerSVGElement.viewBox.baseVal
          return a.x<0||a.y<0||a.x+a.width>b.width||a.y+a.height>b.height
        }).map(x=>x.textContent)""")
        assert not clipped,clipped
    def save(id,name):
        fig=page.locator('#'+id+' svg')
        doc=fig.evaluate('e=>new XMLSerializer().serializeToString(e)')+'\n'
        path=root/'evidence'/('top-'+name+'.svg')
        if '--write' in sys.argv:path.write_text(doc)
        assert path.read_text()==doc
        if os.environ.get('SPOT'):
            fig.screenshot(path=os.path.join(os.environ['SPOT'],'top-'+name+'.png'))
    assert page.locator('svg').count()==5
    fit()
    for name in ['graph','junction','rings']:
        save(name,name)
    page.click('#exchange')
    save('junction','split')
    save('rings','joined')
    page.click('#large')
    save('sites','bank')
    page.click('#full')
    save('sites','restored')
    page.select_option('#mode','sub')
    save('binding','shadow')
    print('Eight vector plates reproduced')
    for w in (320,768,1280):
        page.set_viewport_size(dict(width=w,height=930))
        page.select_option('#n','3')
        page.click('#orig')
        page.select_option('#orbit','1')
        page.click('#next')
        page.click('#prev')
        page.click('#jump')
        assert page.evaluate('walk[t%walk.length]')==[2,4,5]
        page.click('#fixed')
        assert page.evaluate('walk[t%walk.length]')==[2,4,2]
        page.click('#five')
        assert page.evaluate('walk[t%walk.length]')==[5,4,5]
        fit()
        page.click('#small')
        assert page.evaluate('payments().odd')==20
        page.click('#siteTwo')
        assert page.evaluate('payments().odd')==0
        page.click('#large')
        assert page.evaluate('payments().odd')==20
        page.click('#full')
        assert page.evaluate('[payments().odd,payments().touched]')==[0,63]
        page.click('#reset')
        page.click('#siteStep')
        assert page.evaluate('payments().last')==[0,1,2,2,99]
        page.select_option('#mode','sub')
        page.select_option('#tap','loose')
        page.select_option('#when','inside')
        assert '0001000001' in page.inner_text('#binding')
        page.select_option('#tap','true')
        assert '0000000000' in page.inner_text('#binding')
        page.select_option('#mode','show')
        page.select_option('#when','end')
        assert '0000000000' in page.inner_text('#binding')
        page.select_option('#mode','idle')
        assert 'No release' in page.inner_text('#binding')
        fit()
        print('Viewport',w,'controls and fit passed')
    k=0
    for n in range(3,7):
        b=make(n)
        for mode in (False,True):
            R={(v,a):x for v,a,x in b['local']}
            if mode:R=repair(R,b['swap'])
            cs=cycles(service(R))
            for j,c in enumerate(cs):
                path=page.evaluate('([n,f,o])=>{setBoard(n,f,o);return walk}',[n,mode,j])
                assert path==[[a,v,R[v,a]] for a,v in c]
                k+=len(path)
                fit()
                if n==6:
                    log=page.evaluate('()=>range(walk.length*2+1).map(i=>{t=i;return payments()})')
                    s=start()
                    counts=[0]*64
                    for i,row in enumerate(log):
                        assert row['counts']==counts
                        assert row['touched']==sum(z>0 for z in counts[1:])
                        assert row['odd']==sum(x!=y for x,y in zip(s,start()))
                        if i==len(log)-1:break
                        a,v,x=path[i%len(path)]
                        s,code=contact(s,v,x)
                        counts[site(v,x)]+=1
                        assert log[i+1]['last']==[a,v,x,site(v,x),code]
    for m in ('show','sub','skip','idle'):
        for loose in (True,False):
            for end in (True,False):
                answer=page.evaluate('args=>bindingState(...args)',[m,loose,end])
                code=None if m=='idle' else 65 if not end and (m=='show' or m=='sub' and loose) else 0
                assert answer==[24 if m=='show' else 9,24 if m=='sub' else 9,24 if m in ('show','sub') else 9,code]
    print(k,'directed steps across 12 orbits, 896 receipt windows, 16 binding and cut settings passed')
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    t=b.new_page(offline=True,reduced_motion='reduce',viewport=dict(width=1080,height=900))
    t.set_default_timeout(5000)
    errors=[]
    t.on('pageerror',lambda e:errors.append(str(e)))
    t.set_content((root/'topology.html').read_text())
    assert not errors,errors
    check(t)
    assert not errors,errors
    b.close()
