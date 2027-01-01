"""Replay all three rendered plates and check controls against exact fixtures."""
from pathlib import Path
import json,sys,re,hashlib,csv
from playwright.sync_api import sync_playwright
D=json.loads(Path('data.json').read_text())
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    p=b.new_page(viewport={'width':1280,'height':1000})
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    ev=p.evaluate
    assert ev('D')==D
    assert ev('coords.map(L=>L.length)')==[1,24,54,1521,2,78,1]
    assert ev('bill')==[0,0,54,1521,5,78,1]
    for i,s in enumerate(['price','live','sizes','answer']):
        ev(f'tab({i})')
        png=p.screenshot(full_page=True)
        path=Path(s+'.png')
        if '--write' in sys.argv:path.write_bytes(png)
        assert path.read_bytes()==png,path
        print(path,len(png),hashlib.sha256(png).hexdigest())
    for w in (1280,1024,880,720,390,320):
        p.set_viewport_size({'width':w,'height':850})
        for i in range(4):
            p.locator('nav button').nth(i).click()
            ev("document.querySelectorAll('details').forEach(e=>e.open=true)")
            assert ev('document.documentElement.scrollWidth')<=w,(w,i)
            if i==2:
                assert ev("$('sweep').scrollWidth<=$('sweep').parentElement.clientWidth")
            if i==0:
                box=p.locator('#canvas').bounding_box()
                assert abs(box['width']-box['height'])<.01
    V=ev('D.words.map((w,i)=>D.steps.map((s,j)=>calc(i,j)))')
    assert len(V)==44
    for h,row in enumerate(V):
        assert len(row)==60
        for j,v in enumerate(row):
            x=y=D['z'][h]
            for t in D['steps'][j]:y=D['acts'][t][y]
            u,z=D['q'][x],D['q'][y]
            assert v==[x,y,u^((x&1)&(x>>3)),u^z,u,z,[b>>x&1 for b in D['basis']]]
    sets=ev("""()=>{let a=[];for(let k=1;k<=16;k++)for(let l=1;l<=k;l++){
        sizes(k,l);a.push([k,l,$('headline').textContent,[...document.querySelectorAll('#code tr')].slice(1).map(x=>[x.cells[1].textContent,x.cells[2].textContent])])
        }sizes(3,3);return a}""")
    assert len(sets)==136
    sweep=ev("[...document.querySelectorAll('#sweep button')].map(b=>[b.id,+b.textContent])")
    assert len(sweep)==136
    widths=[n for _,n in sweep]
    assert [widths.count(i) for i in range(7)]==[58,23,19,15,11,7,3]
    assert ev("exact===58 && $('openCount').textContent.includes('58 of 136')")
    assert p.locator('#sizes a[href="../SLICE.md"]').count()==1
    assert p.locator('#sizes a[href="../EXACT.md"]').count()==1
    bounds=list(csv.reader(Path('bounds.csv').read_text().splitlines()))[1:]
    assert len(bounds)==len(sets)
    for (k,l,s,rows),line in zip(sets,bounds):
        L=(13*k+2)*(13*l+2)-1-4*(k+l)
        lo=L+(k if l>=3 else k-1)
        hi=L+k+(l+1)//2-2
        assert list(map(int,line))==[k,l,L+1+4*(k+l),L,lo,hi,hi-lo,hi-L+2]
        assert dict(sweep)[f'p{k-1}x{l-1}']==hi-lo
        assert s.startswith(f'{hi:,} products · exact' if lo==hi else f'{lo:,}–{hi:,} products · bounds')
        tags=[1]*(k-l//2)+[2]*(l//2)+[3]*((l+1)//2)
        for i,m in enumerate([k,l]):
            used=set()
            for j,row in enumerate(rows):
                if j>=m:
                    assert row[i]=='–'
                    continue
                v=0
                for pos in map(int,row[i].split(' + ')):
                    assert 1<=pos<=len(tags) and pos not in used
                    used.add(pos);v^=tags[pos-1]
                assert v==i+1
    assert ev('D.q[D.z[9]]===1&&D.q[D.z[14]]===0')
    corners=ev("""()=>range(64).map(x=>{range(6).forEach(i=>{$('h'+i).value=bit(x,i)?9:14});update();return $('answer').textContent})""")
    for x,s in enumerate(corners):
        r=' '.join(str(sum((x>>j)&(c>>i)&1 for j,c in enumerate(D['columns']))%2) for i in range(4))
        assert s.endswith('· '+r+'   (direct sign check '+r+')')
    assert ev("()=>{preset(1);let a=[X,Q];preset(2);return [...a,Y,F]}")==[[0,3,0,0,0,0],[0]*6,[0,2,0,0,0,0],[0,1,0,0,0,0]]
    native=Path('../TwoTriples.obl').read_text()
    raw=[json.loads(t) for t in re.findall(r'^read w\d+ = (\[.*\])$',native,re.M)]
    target=json.loads(re.search(r'read target = (\[.*\])',native)[1])
    assert len(raw)==24
    for j in [0,1,41,42,1679,1680]:
        row,val=ev("j=>{$('sample').value=j;sampleRow();pick(40,40);return [X,$('coordinate').textContent]}",j)
        assert row==[sum(raw[4*i+t][j]<<t for t in range(4))for i in range(6)]
        assert val.endswith(' = '+str(target[j])+'   /   y1679')
    assert ev('ax')==json.loads(Path('answers.json').read_text())
    ev('tab(3)')
    for m in range(1,16):
        p.select_option('#question',str(m))
        vals=ev("[...document.querySelectorAll('#patterns button')].map(b=>[+b.dataset.t,+b.textContent])")
        assert sorted(i for i,x in vals)==list(range(256))
        eq=ev("sample25.map(s=>xor(ax.lists[idx25-1].map(j=>s.y[j])))")
        for i,x in vals:
            a,b1=i%16,i//16
            a=D['acts'][2][D['acts'][1][a]]
            b1=D['acts'][2][b1]
            u,v=[int(z in [1,2,4,8,11,13]) for z in (a,b1)]
            assert x==eq[i]==int(all(bit for j,bit in enumerate([u,u^v,v,u^v]) if m>>j&1))
    p.select_option('#question','5')
    p.locator('[data-t="127"]').click()
    assert ev('who25')==127
    p.locator('#trace25 button').last.click()
    assert ev('term25')==219
    assert ev('sample25.every(s=>s.z.every(x=>ax.sign[ax.pi[x]]===ax.sign[x]))')
    assert ev('sample25.some(s=>s.f.some((x,k)=>ax.sign[x]!==ax.sign[s.p[k]]))')
    b.close()
    assert not errors,errors
print("PASS 4 PNGs, 3840 joint answers, 6 viewport widths, 2640 history/turn pairs, 136 codes (58 exact by endpoints), 64 corners, collision reversal and 6 native pivot probes")
