"""Independent DOM and protocol checks. Rebuild the combined explorer in memory."""
from pathlib import Path
import sys,hashlib,json
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from stream import *
from graph import columns_to_set
pin='https://github.com/WILLxORxBILLY/obelisk-everything/blob/ca128d845bb90b6501b22f995d8882876e66628a/new/fork-beal/after/dynamic23/'
def store(name,b):
    if '--write' in sys.argv:Path(name).write_bytes(b)
    assert Path(name).read_bytes()==b
    print(name,len(b),hashlib.sha256(b).hexdigest())
def js(o):return json.dumps(o,separators=(',',':')).replace('</','<\\/')
G=json.load(open('graph.json'))['cut']
A=json.load(open('contacts.json'))
records=dict(words=W,bits=A['one'],raw=[[row['profile'] for row in A['walks'][w]if row['letter']!='E']for w in W],
             graph=G,levels=json.load(open('stream.json'))['levels'])
M=json.load(open('moving.json'))
records.update(flags=json.load(open('flags.json')),moving={k:M[k] for k in ('probes','P','F','q','L','inc','N','h')})
frame=Path('atlas/index.html').read_text().replace('<meta charset','<base target="_blank" href="'+pin+'atlas/"><meta charset',1)
body=Path('views.template').read_text().replace('@ROOT@',pin).replace('@DATA@',js(records)).replace('@FINITE@',js(frame))
store('explorer.html',body.encode())
with sync_playwright()as pw:
    browser=pw.chromium.launch(executable_path='/usr/bin/chromium')
    p=browser.new_page(viewport=dict(width=1320,height=930))
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(body)
    f=p.evaluate
    assert not errors,errors
    assert f('F.contentDocument.body.innerText.includes("AACB")')
    f('view(1)')
    for i in range(3,9):
        p.select_option('#b',str(i))
        assert f('b')==i
        for v in [6,3,1,0,(1<<i)-1]:
            f('x='+str(v)+';draw()')
            raw=f('[...document.querySelectorAll("#gain tr")].slice(1).map(r=>[...r.cells].slice(1).map(e=>+e.innerText))')
            for scale in [0,1]:
                B=Span(cols(0,i+1,scale)+cols(3,i+1,scale)+cols(5,i+1,scale))
                assert raw[scale]==[int(B.add(h))for h in cols(v,i+1,scale)]+[len(B)]
            assert f('[...document.querySelectorAll("#full tr")].slice(1).map(r=>[...r.cells].slice(1).map(e=>+e.textContent))')==[records['raw'][v>>k&1]for k in range(i+1)]
    p.select_option('#b','3');p.click('#lanes button')
    assert f('x')==7
    store('growth.png',p.screenshot(full_page=True))
    f('commit()');assert 'already' in p.inner_text('#symbol')
    p.click('#undo');assert 'new direction' in p.inner_text('#symbol')
    f('view(2)')
    store('pairs.png',p.screenshot(full_page=True))
    vs=[columns_to_set(c)for c in G['choices']]
    assert len(vs)==52
    tests=f('''()=>G.choices.map((c,i)=>G.choices.map((d,j)=>{
      document.getElementById('l').value=i;document.getElementById('r').value=j
      return [split(),...[...document.querySelectorAll('#part tr.s td')].slice(3).map(e=>+e.textContent)]
    }))''')
    for i,row in enumerate(tests):
        for j,w in enumerate(row):
            expected=next((e for e in G['edges'][G['cut']:]if (e in vs[i])!=(e in vs[j])),0)
            assert w==([expected,int(expected not in vs[i]),int(expected not in vs[j])]if expected else [0])
    f('view(3)')
    store('moving.png',p.screenshot(full_page=True))
    q=f("""()=>seq(256).map(i=>{$('probe').value=i;probeCase();return [...document.querySelectorAll('#counts tr')].slice(1).map(r=>+r.cells[1].textContent)})""")
    assert q==[v+[(v[-1]-1).bit_length()]for v in M['probes']]
    for i,(js0,seq0) in enumerate([([27,41],'CDC'),([6,20],'DDC'),([7,21,157],'DC')]):
        p.select_option('#example',index=i)
        hist=f("""[...document.querySelectorAll('#paths table:nth-of-type(2) tr')].slice(1).map(r=>[...r.cells].map(c=>c.textContent))""")
        for a,r in zip(seq0,hist,strict=True):
            l='ABCDE'.index(a)
            nxt=[M['N'][j][l]for j in js0]
            assert r==[a,'Denied' if nxt==js0 else str(M['h'][nxt[0]])]+[str(M['inc'][j][l])for j in js0]
            js0=nxt
    for b0,counts in records['flags'].items():
        p.select_option('#chain',b0)
        graph=f("""[...document.querySelectorAll('#chart tr')].slice(1).map(r=>[r.cells[0].textContent,+r.cells[2].textContent,r.querySelector('i').getBoundingClientRect().width,r.querySelector('.bar').getBoundingClientRect().width])""")
        assert {w:m for w,m,a,c in graph}==counts
        assert all(abs(a-c*m/max(counts.values()))<0.02 for w,m,a,c in graph)
    print('PASS 256 turning profiles, 3 installed scenarios, 126 mandatory patterns and bar lengths')
    for width in [1320,960,768,360,320]:
        p.set_viewport_size(dict(width=width,height=940))
        for j in [0,1,2,3]:
            f('view('+str(j)+')')
            if j==1:p.select_option('#b','8')
            assert f('document.documentElement.scrollWidth<=innerWidth'),(width,j)
    assert not errors,errors
    print('PASS all 2704 partition comparisons, 60 gain rows, root masks and feedback, five widths')
    browser.close()
