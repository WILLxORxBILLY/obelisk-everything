"""Rebuild the linked explorer and verify displayed numbers and witnesses."""
import sys,json,hashlib
from pathlib import Path
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bank import *
def save0(name,b):
    if '--write'in sys.argv:Path(name).write_bytes(b)
    assert Path(name).read_bytes()==b
    print(name,len(b),hashlib.sha256(b).hexdigest())
def js(v):return json.dumps(v,separators=(',',':')).replace('</','<\\/')
cases=json.loads(Path('data.json').read_text())['cases']
four=json.loads(Path('four.json').read_text())['bills']
early=json.loads(Path("early.json").read_text())
D=dict(cases=cases,q=cell["signs"],test=json.loads(Path('defect.json').read_text()),words=[[words[cell['representatives'][cell['signs'].index(i)]],cell['signs'].index(i)]for i in range(2)])
for k,v in cases.items():
    m,ops,cuts=parse(v['path'])
    v.update(early={j:early[k][j]for j in ['classes','span','one','any']},four=four[k],ops=ops,cuts=cuts,h=sum(cuts)+1)
    assert all(d==columns(v['path'])[i]for i,d in enumerate(v['C']))
src=Path('screen.html').read_text().replace('@ROOT@','https://github.com/WILLxORxBILLY/obelisk-everything/blob/3855086150b8a7738077efa751aa5163097daaee/new/fork-beal/after/bank24/').replace('@DATA@',js(D))
for k,s in [('CELLS','core'),('CHARTS','encoding')]:
    src=src.replace('@'+k+'@',js(Path(s+'/atlas/index.html').read_text()))
save0('explorer.html',src.encode())
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium')
    p=browser.new_page(viewport={'width':1300,'height':980});errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(src);f=p.evaluate
    assert not errors,errors
    p.click('#flip');assert f('z.price[1]')==20
    p.fill('#early','3');p.fill('#late','1')
    p.locator('details').filter(has_text='Check every late response').locator('summary').click()
    f('scrollTo(0,0)')
    save0('parallel.png',p.screenshot(full_page=True))
    p.locator('details').filter(has_text='Check every late response').locator('summary').click()
    p.fill('#early','0');p.fill('#late','0');f('scrollTo(0,0)')
    p.click('#flip');save0('path.png',p.screenshot(full_page=True))
    p.select_option('#case','square');save0('square.png',p.screenshot(full_page=True))
    p.select_option('#case','triple');assert '28 products' in p.inner_text('#floor') and 'forcing 2 more' in p.inner_text('#floor')
    p.click('#weights summary')
    sums=f('''()=>{let a=[],e=document.getElementById('mask');for(let i=0;i<8192;i++){e.value=i;inspect();let r=document.querySelector('#example tr:last-child');a.push([+r.cells[2].textContent,+r.cells[3].textContent])}return a}''')
    for i,k in enumerate(['free','shifted']):
        assert sorted(Counter(a[i]for a in sums).items())==list(map(tuple,D['test'][k]))
    p.fill('#mask','0');f('scrollTo(0,0)')
    save0('triple.png',p.screenshot(full_page=True))
    print('PASS 8192 contrast masks and terminal translates')
    checks=corners=0
    for k,v in cases.items():
        p.select_option('#case',k);m=v['m'];r=v['r']
        assert f('''[...document.querySelectorAll('#site tr')].slice(1,-1).map(x=>[...x.cells].slice(1).map(c=>+c.innerText))''')==[[c>>j&1 for c in v['C']]for j in range(v['h'])]
        res=f('''[...document.querySelectorAll('#order tr')].slice(1).map(x=>[...x.cells].slice(2).map(c=>+c.innerText))''')
        assert res==[z[1:]for z in v['profile']]+[[0,0]]*(m-r)
        e=early[k]
        assert f("[...document.querySelectorAll('#prices tr')].slice(1).map(x=>[+x.cells[1].textContent,+x.cells[2].textContent])")==[[e['span'],e['one']],[e['classes'],e['any']]]
        for x in (range(4**m)if m<=2 else [0,4**m-1]):
            data=f("""(()=>{document.getElementById('early').value=String("""+str(x)+""");sample();return [...document.querySelectorAll('#responses tr')].slice(1).map(x=>x.cells[1].textContent)})()""")
            assert [int(t[::-1],2)for t in data]==[pack(exchange(v['path'],[effective((x>>(2*i)&3)+4*(y>>(2*i)&3))for i in range(m)],xor))for y in range(4**m)]
        bars=f("""[...document.querySelectorAll('.bars')].map(e=>[e.getBoundingClientRect().width,e.firstChild.getBoundingClientRect().width,e.parentElement.nextElementSibling.innerText])""")
        for i,(a,b,z)in enumerate(bars):
            c=[v['price'][0],four[k][-1],*v['price'][1:]][i]
            assert abs(b-a*c/v['price'][2])<.025 and int(z.split('–')[-1])==c
        assert sum(t[1]for t in v['counts'])==8**m
        stat=f("""[...document.querySelectorAll('#mass tr')].slice(1).map(r=>[...r.cells].map(c=>c.textContent))""")
        assert stat==[[format(a,'0%db'%v['h'])[::-1],str(t<<m),str(t>>(m-r))+' / '+str(1<<(2*m+r))]for a,t in v['counts']]
        for mask in range(1<<m):
            f('choose('+str(mask)+')')
            obs=f("""[...document.querySelectorAll('#cube tr')].slice(1).map(r=>[...r.cells].map(c=>c.textContent))""")
            ids0=list(indices(mask));ind=rank([v['C'][i]for i in ids0])==len(ids0)
            assert len(obs)==1<<len(ids0)
            answer=control(v['path'])
            for x,y,t in obs:
                u=int(x[::-1],2);a=int(y[::-1],2)
                assert u&mask==u and answer[u]==a
                if not ind:
                    b=int(t[::-1],2)
                    assert b!=u and b&mask==b and answer[b]==a
            if ind:assert sum(int(row[-1])for row in obs)==1
            checks+=1;corners+=len(obs)
    for w in [1300,1024,800,600,390,320]:
        p.set_viewport_size(dict(width=w,height=950))
        for j in [1,2,0]:
            f('view('+str(j)+')')
            if j:assert f('P['+str(j)+'] && document.getElementById(P['+str(j)+']).contentDocument.body.innerText.length>250')
            else:
                for k in cases:
                    p.select_option('#case',k)
                    assert f('document.documentElement.scrollWidth<=innerWidth'),(w,k)
    assert not errors,errors
    print('PASS',checks,'subsets',corners,'corners, 36 bar lengths, all row masses, six viewport widths and linked subviews')
    browser.close()
