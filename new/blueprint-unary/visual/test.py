"""Rebuild the two plates and the interactive page and check the exact samples."""
from extract import read,obtain,s
import subprocess as sp
import sys,shutil,json,os,math
from pathlib import Path
from itertools import combinations

def render():
    data=(s/'samples.json').read_text()
    page=(s/'view.in').read_text().replace('__SAMPLES__',data).replace('__PLOTS__',(s/'plots.js').read_text())
    out={'index.html':page}
    for fn,expr in [('collision','E.collision(D)'),('difference','E.difference(D.wide)')]:
        out[fn+'.svg']=sp.check_output(['node','-e',"const E=require('./plots.js'),D=require('./samples.json');console.log("+expr+")"],cwd=s,text=True)
    return out
def check():
    if '--cargo' in sys.argv:assert obtain()==(s/'samples.json').read_text()
    data=json.loads((s/'samples.json').read_text())
    assert list(data)==list(read())
    for name,obj in data.items():
        v=read()[name]
        c=list(map(int,obj['C']))
        assert {k:w for k,w in obj.items() if k!='C'}==v
        p=v['p'];r=len(v['q'])//3;l=r*p
        assert v['res']==[c[p*j]%p for j in range(r+1)]
        d=sum((-1)**(l-j)*math.comb(l,j)*c[j] for j in range(l+1))
        assert d%p==v['z']
        if 'exact' in v:assert d==int(v['exact'])
        if name=='seed':
            for m in range(6,11):
                f=math.factorial(m-6)*math.factorial(m-3)
                assert f'bank=[3,3,3] pairs={m} C={c[m]} direct={c[m]*f}' in (s.parent/'rust/panel.log').read_text()
        assert math.factorial(r)*pow(3*pow(4,-1,p),r,p)*v['count']%p==v['z']
        print(name,'order',l,'C residues',v['res'],'difference',v['z'],'partitions',v['count'])
    for f,t in render().items():
        if '--record' in sys.argv:(s/f).write_text(t)
        assert (s/f).read_text()==t
    code="""
    const E=require('./plots.js'),D=require('./samples.json')
    for(let v of Object.values(D)){
      let list=E.partition(v);
      if(list.length!=v.count||new Set(list.map(a=>JSON.stringify(a))).size!=v.count)throw Error('count');
      for(let t of list){
        if(new Set(t.flat()).size!==v.q.length || t.some(a=>a.reduce((x,j)=>x+v.q[j],0)!==v.p+2))throw Error('group')
      }
      if(E.cells(v).reduce((s,t)=>s+t.contribution,0)%v.p!==v.z)throw Error('Lucas');
    }
    if([D.yes,D.no].some(v=>E.sample(v,38).u!==0))throw Error('collision');
    """
    sp.run(['node','-e',code],cwd=s,check=True)
    print('HTML, two SVGs, integer differences, normalized residues and labelled enumerations agree')
def browser():
    from playwright.sync_api import sync_playwright
    with sync_playwright() as a:
        b=a.chromium.launch(executable_path=os.getenv('CHROMIUM') or shutil.which('chromium'),args=['--no-sandbox'])
        q=b.new_page(offline=True)
        bad=[];q.on('request',lambda r:bad.append(r.url));q.on('pageerror',lambda e:bad.append(str(e)))
        q.set_content((s/'index.html').read_text())
        q.set_default_timeout(5000)
        for width in [320,390,768,1280]:
            q.set_viewport_size(dict(width=width,height=1000))
            for key in read():
                q.click('#'+key)
                v=read()[key]
                assert q.locator('#metrics strong').all_inner_texts()[-2:]==[str(v['z']),str(v['count'])]
                q.locator('#points button').first.click()
                assert 'Insufficient' in q.inner_text('#allocation')
                q.click('#last')
                assert 'Fresh' in q.inner_text('#allocation')
                if v['count']>1:
                    q.click('#next')
                    assert q.inner_text('#position').startswith('2 of ')
                    q.click('#prev')
                assert q.evaluate('''document.documentElement.scrollWidth<=innerWidth&&[...document.querySelectorAll('svg text')].every(t=>{let b=t.getBBox(),v=t.ownerSVGElement.viewBox.baseVal;return b.x>=0&&b.y>=0&&b.x+b.width<=v.width&&b.y+b.height<=v.height})'''), (width,key)
        assert not bad,bad
        if '--snapshot' in sys.argv:
            dest=Path(sys.argv[sys.argv.index('--snapshot')+1]);dest.mkdir(exist_ok=True)
            q.click('#wide')
            for item in ['collision','fig']:
                q.locator('#'+item+' svg').screenshot(path=str(dest/(item+'.png')))
            q.click('#yes');q.evaluate("window.scrollTo(0,0)");q.screenshot(path=str(dest/'start.png'))
        print('Offline Chromium passed 320, 390, 768 and 1280 px on all five fixtures')
        b.close()
if __name__=='__main__':
    check()
    if '--browser' in sys.argv:browser()
