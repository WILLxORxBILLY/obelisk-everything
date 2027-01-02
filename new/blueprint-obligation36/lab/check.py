import json,os,sys,shutil
from pathlib import Path
root=Path(__file__).resolve().parent
G=root.parent/'generated'
d=json.loads((G/'context.json').read_text())
z=json.loads((G/'partitions.json').read_text())
for tag in 'EU':d[tag]['K']=z[tag]['K']
d.update(cases=z['E']['cases'],collision=z['E']['collision'],rows=[22,41,73,134,97,146,148,104])
page=(root/'page.html').read_text().replace('DATA_JSON',json.dumps(d,separators=(',',':')))
navy='#102e41';green='#066957';orange='#a53719';col=[green,orange,'#56549a']
def plate(which):
    a=['<svg xmlns="http://www.w3.org/2000/svg" width="1240" height="900" viewBox="0 0 1240 900"><rect width="1240" height="900" fill="#f7f6f0"/>']
    def rect(x,y,w,h,c):a.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="7"/>')
    def tx(x,y,s,k=23,c=navy,f='sans-serif',anchor='start'):a.append(f'<text x="{x}" y="{y}" font-size="{k}" fill="{c}" font-family="{f}" text-anchor="{anchor}">{s}</text>')
    def line(x,y,u,v,c):a.append(f'<path d="M{x} {y} L{u} {v}" stroke="{c}" stroke-width="3" fill="none"/>')
    def pt(x,y,s,c,r=24):
        a.append(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{c}"/>')
        tx(x,y+8,s,24,'white','monospace','middle')
    tx(50,50,'OBELISK  /  BLUEPRINT 36     ·     '+which.upper(),19,green)
    line(50,70,1190,70,'#bcd3cd')
    if which=='context':
        tx(50,133,'How much context must recur?',48,navy,'serif')
        tx(50,178,'Each recurring class owes all six directions. This is an explicit service requirement.')
        rect(50,211,1140,120,navy)
        for x,u,v in [(85,'15 classes','Repeats allowed'),(444,'3 classes','No immediate repeats'),(850,'3 products','Compute the trit')]:
            tx(x,266,u,34,'#85e7c5');tx(x,303,v,22,'white')
        tx(50,387,'Each circle represents eight charged grades. Its number is a nonzero four-bit label.')
        for j,S in enumerate(d['caps']):
            y=455+75*j
            tx(74,y+7,'Class '+str(j+1),24,col[j])
            for i,u in enumerate(S):pt(265+i*125,y,str(u),col[j],28)
        tx(887,458,'35 projected triangles',23)
        tx(887,501,'1,120 hot triangles',23)
        tx(887,544,'0 monochrome triples',23,green)
        tx(887,587,'960 same-colour edges',22,orange)
        tx(50,694,'Ordered openings admitting an evasion',34,navy,'serif')
        for j,(s,x) in enumerate([('One class',6720),('Three, repeats allowed',3840),('Three, no repeats',0),('Fifteen, repeats allowed',0)]):
            y=738+39*j;tx(52,y,s,21);rect(390,y-20,670,22,'#dce7e3')
            if x:rect(390,y-20,670*x/6720,22,orange)
            tx(1090,y,x,22)
    else:
        tx(50,133,'The receipt is the previous visit',46,navy,'serif')
        tx(50,180,'Six names, three actual residents. The program has the same shape on all 203 installations.')
        tx(50,245,'TWO TURNS PER VISIT',20,green)
        tx(50,300,'Old acts on tag   →   receipt acts on old   →   new grade equals tag',29,navy,'serif')
        ix=d['cases'].index([0,1,0,2,1,2]);p=d['cases'][ix];r=z['E']['predecessors'][ix]
        K=d['E']['K']
        X=lambda j:280+j*165
        for j in range(6):
            if r[j]:
                x=X(r[j]-1);y=X(j)
                a.append(f'<path d="M{x} 460 Q{(x+y)/2} {285-35*(j-r[j])} {y} 460" stroke="{col[p[j]]}" stroke-width="4" fill="none"/>')
        for j in range(6):
            x=X(j);pt(x,460,str(j+1),col[p[j]],28)
            for i,v in enumerate([p[j],K[(j+1)%6],r[j]]):
                tx(x,545+i*57,v,28,col[p[j]],'monospace','middle')
        for i,s in enumerate(['Visit','Resident','Tag grade','Predecessor']):tx(55,[469,545,602,659][i],s,23)
        rect(50,705,1140,105,navy)
        for x,u,v in [(85,'11 bits','individual probes'),(436,'10 bits','best affine output'),(845,'8 bits','packed partition')]:
            tx(x,753,u,32,'#85e7c5');tx(x,786,v,21,'white')
        tx(50,860,'Retain the actual six receipts through the 12 inverse turns. Packing the answer cannot undo the visits.',21)
    return '\n'.join(a)+'</svg>\n'
files={'index.html':page,'context.svg':plate('context'),'wiring.svg':plate('wiring')}
for k,v in files.items():
    if '--build' in sys.argv:(root/k).write_text(v)
    assert (root/k).read_text()==v
if '--browser' in sys.argv:
    from playwright.sync_api import sync_playwright
    shots=Path(sys.argv[sys.argv.index('--shots')+1]) if '--shots' in sys.argv else None
    with sync_playwright() as ps:
        browser=ps.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        q=browser.new_page()
        err=[]
        q.on('pageerror',lambda e:err.append(str(e)))
        q.set_content(page)
        for bank in 'EU':
            q.select_option('#bank',bank)
            assert q.evaluate("D.cases.map(x=>trial(x,false,data()).z)")==z[bank]['predecessors']
            assert q.evaluate("D.cases.every(x=>trial(x,false,data()).clean && trial(x,true,data()).clean)")
            for mode,series in [('fine',[0,0]),('coarse',[3840,0]),('none',[6720,6720])]:
                q.select_option('#scheme',mode)
                for i,n in enumerate(series):
                    q.select_option('#order',str(i));assert q.evaluate('pairs.filter(evade).length')==n
        for w in [320,390,768,1280]:
            q.set_viewport_size(dict(width=w,height=980));q.click('#law')
            q.select_option('#scheme','coarse');q.select_option('#order','0');q.click('#miss')
            assert q.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
            if shots and w==1280:q.screenshot(path=shots/'context-live.png',full_page=True)
            q.click('#wire');q.click('#repeat')
            t=q.inner_text('#receipts');q.click('#collision')
            assert q.inner_text('#receipts')==t
            q.click('#reset');q.click('#back');assert 'restored' in q.inner_text('#decoded')
            assert q.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
            if shots and w==1280:q.screenshot(path=shots/'wiring-live.png',full_page=True)
        q.set_viewport_size(dict(width=1240,height=900))
        for f in ['context.svg','wiring.svg']:
            q.set_content('<style>body{margin:0}</style>'+files[f])
            assert q.evaluate('Array.from(document.querySelectorAll("text")).every(t=>{let r=t.getBoundingClientRect();return r.x>=0&&r.right<=1240&&r.bottom<=900})')
            if shots:q.screenshot(path=shots/(f+'.png'))
        assert not err,err
        browser.close()
        print('All 6720 ordered openings under six regimes and 203 installations in both banks, four widths and two plates passed.')
