"""Byte-checked plates and independent DOM controls, including actual SAT models."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from build import artifact,c
from playwright.sync_api import sync_playwright
info=json.loads(Path('../controls.json').read_text())
body=Path('index.html').read_text()
# One bit per assignment to 12 variables. Compute each CNF's full support by bit operations.
pos={i:sum(1<<a for a in range(4096)if a>>(i-1)&1)for i in range(1,13)}
def solutions(C):
    q=(1<<4096)-1
    for row in C:
        m=0
        for a in row:m|=pos[a]if a>0 else ~pos[-a]
        q&=m
    u=[]
    while q:
        b=q&-q
        u.append(b.bit_length()-1)
        q-=b
    return u
with sync_playwright()as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium')
    print('Chromium',browser.version)
    p=browser.new_page(viewport=dict(width=1320,height=850))
    E=[]
    p.on('pageerror',lambda e:E.append(str(e)))
    p.set_content(body)
    f=p.evaluate
    assert not E,E
    for i,name in enumerate(['plate','fibre','sizes']):
        f(f'show({i})')
        artifact(name+'.png',p.screenshot(full_page=True))
    f('show(0)')
    for t in info['tariff']:
        p.select_option('#n',str(t['n']))
        values=f("""()=>D.cost[n-1].rows.map(([i])=>{
          pick(i)
          const z=[...document.querySelectorAll('#chart g[role]')][i-1]
          return [[...$('quote').querySelectorAll('strong')].map(k=>k.textContent),
            [...z.querySelectorAll('.data')].map(b=>[+b.getAttribute('y'),+b.getAttribute('height')])]
        })""")
        for (i,m,r),(labels,z) in zip(t['rows'],values,strict=True):
            assert labels==[str(m),str(r) if r is not None else 'Impossible',str(t['joint'])]
            for (y,h),v in zip(z,[a for a in (m,r)if a],strict=True):
                assert abs(y+h-254)<1e-8 and abs(h/224*t['joint']-v)<1e-8
    print('PASS 139 widths, exact labels and bar heights from zero')
    f('show(1);restore()')
    assert f('witness.bits')==info['fixture']['bits']
    for i,row in enumerate(info['fixture']['clauses']):
        f(f'cl={i+1};highlight()')
        h=f("""[document.querySelector('#tape mark').textContent,document.querySelector('#bodies .sel td:nth-child(2)').textContent]""")
        assert h==[format(len(row),'02b')+''.join(str(int(t<0))+format(abs(t)-1,'04b')for t in row),', '.join(map(str,row))]
    sols=f("""()=>readings.map(([u,s])=>{
      T=s;x=u;const z=inspect();return [z.bits,z.models.map(r=>r.reduce((a,y,i)=>a+y*(1<<i),0))]
    })""")
    inputs=[]
    for i,(bits,answers)in enumerate(sols):
        u=i&3;s=format(i>>2,'08b')
        inputs.append((u,s))
        v,C,_=c.layout(2,2,u,s)
        assert bits==c.serialize(v,C)and answers==solutions(C)and len(answers)==2
    print('PASS 30 selected clause fields, all 1024 strings and 2048 actual witnesses')
    for a in ('read','omit'):
        for w in range(2 if a=='read'else 1,11):
            p0=c.compile_bank(2,2,w,a)
            raw=f(f"""()=>{{goal='{a}';w={w};cases()
              return readings.map(([u,s])=>compute(D.nets[w][goal],u,s).slice(0,2))
            }}""")
            for (u,s),pair in zip(inputs,raw,strict=True):
                assert [''.join(map(str,g))for g in c.evaluate(p0,2,2,u,s)]==pair
    f('restore()')
    for i in [0,5,9,10,20,49,50,181,671,925,1001,1023]:
        u,s=inputs[i]
        for goal,w in [('read',3),('omit',5)]:
            q=c.compile_bank(2,2,w,goal)
            r=c.evaluate(q,2,2,u,s)[0]
            counts=[0]*4
            for j,d in inputs:
                if c.evaluate(q,2,2,j,d)[0]==r:counts[int(d[2*j:2*j+2],2)]+=1
            f(f"x={u};T='{s}';goal='{goal}';w={w};cases()")
            rows=f("""[...document.querySelectorAll('#distribution tbody tr')].map(r=>[+r.cells[2].textContent,r.querySelector('i').getBoundingClientRect().width,r.querySelector('.bar').getBoundingClientRect().width])""")
            assert [v for v,a,b in rows]==counts
            assert all(abs(a-b*v/sum(counts))<0.02 for v,a,b in rows)
    print('PASS all 19456 panel traces and 24 record distributions with measured bars')
    f('show(2)')
    for i,m in enumerate(info['sizes']):
        v=f(f"""()=>{{sz={m['n']};size()
             return [...document.querySelectorAll('#census .sel td,#breakdown tbody td:nth-child(2)')].map(r=>r.textContent.replaceAll(',',''))
             }}""")
        a=list(map(int,v))
        assert a[:6]==[m['n'],1<<m['n'],m['C'],m['V'],m['r'],m['L']]
        assert sum(a[6:10])==a[-1]==m['L']
    for width in [1320,970,768,420,360,320]:
        p.set_viewport_size(dict(width=width,height=940))
        for i in range(3):
            f('show('+str(i)+')')
            if i==0:f('n=5;pick(69)')
            if i==1:f('goal="read";w=10;cases()')
            if i==2:f('sz=64;size()')
            assert f('document.documentElement.scrollWidth<=innerWidth'),(width,i)
    assert not E,E
    p.set_content('<iframe id="embedded"></iframe>')
    p.evaluate("x=>document.querySelector('iframe').srcdoc=x",body)
    frame=p.frame_locator('#embedded')
    frame.get_by_text('CNF fibre',exact=True).click()
    assert frame.locator('#tape').text_content()==info['fixture']['bits']
    assert not E,E
    print('PASS all 15 length decompositions, six widths and offline srcdoc')
    browser.close()
