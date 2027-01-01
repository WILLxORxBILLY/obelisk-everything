"""Offline browser replay. The same SVG primitives are composed into three proof plates."""
from pathlib import Path
import os,sys,shutil,json,html
from playwright.sync_api import sync_playwright
from network import edges,joint
import xml.etree.ElementTree as ET
ink='#152b35';sea='#006e67';lil='#623b9b';dim='#4b626b';rust='#a44b15';line='#c7d3d1';paper='#f5f5f0'
def text(x,y,s,size=17,color=ink,bold=False,a='start'):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{color}" font-weight="{700 if bold else 400}" text-anchor="{a}">{html.escape(str(s))}</text>'
def box(x,y,w,h,col='white',r=8):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{col}"/>'
def group(x,y,body,scale=1):return f'<g transform="translate({x} {y}) scale({scale})">{body}</g>'
def begin(no,title,deck):
    return (box(0,0,1280,810,paper,0)+text(42,46,'OBELISK    /    RELATIONAL ORIGIN      +      '+no,16,sea,True)
            +text(1238,46,'CONTACT EXPERIMENTS',15,dim,True,'end')
            +box(42,65,1196,1,ink,0)+text(42,117,title,37,ink,True)+text(42,155,deck,19,dim))
def plate(name,body):
    src='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1280 810" width="1280" height="810" font-family="DejaVu Sans, sans-serif">'+body+'</svg>\n'
    ET.fromstring(src);fn=Path('../evidence/ct-'+name+'.svg')
    if '--write' in sys.argv:fn.write_text(src)
    assert list(ET.fromstring(src).itertext())==list(ET.parse(fn).getroot().itertext())
    page=br.new_page(viewport=dict(width=1280,height=810),offline=True)
    page.set_content('<style>body{margin:0}</style>'+fn.read_text())
    assert page.evaluate("Array.from(document.querySelectorAll('text')).every(v=>v.getBoundingClientRect().right<=1280 && v.getBoundingClientRect().left>=0)")
    if '--screens' in sys.argv:page.screenshot(path='/workspace/scratch/p82/'+name+'.png')
    page.close()
def plates(p):
    h=begin('82','Six contacts open the same line on both banks.','Two original rosters  /  Seven permitted neighboring pairs  /  No new role  /  All six calls hit on both inputs')
    for j,(t,title)in enumerate([(0,'At entry'),(6,'After the six writes')]):
        x=42+j*609;h+=box(x,190,587,269)+text(x+18,225,title,20,ink,True)
        h+=group(x+11,242,p.evaluate('i=>lineSvg(i)',t),.61)
    h+=text(42,504,'The common program',21,ink,True)
    for i,z in enumerate(p.evaluate('lines.E.slice(1,7)')):
        a,b,_=z['cmd'];x=42+202*i;h+=box(x,527,186,84,'#e1eeeb')+text(x+14,551,'0'+str(i+1),14,dim,True)+text(x+96,587,f'{a} → {b}',28,sea,True,'middle')
    h+=text(42,667,'Shortest lengths by required input',21,ink,True)+text(42,708,'E alone takes 5 calls. U alone takes 2. No common program reaches the live line in fewer than 6.',20,dim)
    h+=text(42,764,'Inverse commands in reverse order restore both signed banks. The physical line is a supplied permission graph.',18,ink)
    plate('line',h)
    h=begin('84','A temporary comparison can make the decision.','Double hit  /  A = +96 offered to the packed E factors  /  Seven effective writes  /  Exact signed return')
    for j,(t,title)in enumerate([(0,'Both factors hit'),(1,'L and R now hit'),(8,'Rejection restored')]):
        x=42+j*403;h+=box(x,185,390,317)+text(x+16,222,title,22,ink,True)+group(x+8,234,p.evaluate("i=>triangle(rec,'bridge',i)",t),.72)
    h+=box(42,522,575,247)+group(54,538,p.evaluate("table('bridge','11',1)"),1.14)
    h+=text(648,552,'A fixed sequence, four outcomes',23,ink,True)
    for j,t in enumerate(['The first call transfers the conjunction to the','L–R comparison. The same word then uses it.','Filled circles mark hits. Empty circles mark misses.','The last row returns every signed operand.','The initial and final products cannot reveal the','temporary writes.']):h+=text(648,592+30*j,t,19,dim if j!=3 else sea,j==3)
    plate('gate',h)
    h=begin('83–84','Changing a control changes the cost of AND.','Same clean output, same input roles  /  Calls include misses  /  A source and its inverse are both available')
    h+=box(42,185,642,456)+text(63,225,'Attempted contacts  /  log scale',21,ink,True)+group(60,248,p.evaluate('priceSvg(12)'),1.16)
    h+=text(715,219,'TWELVE CONTROL INPUTS',16,sea,True)
    for i,(v,t,desc,c)in enumerate([('8,191','Fixed controls · lower bound','One changing destination',lil),('49','Restored controls · exact','One offer at the destination',sea),('48','Two destination offers · attained','Includes the inverse relay path',ink)]):
        y=279+i*139;h+=text(715,y,v,45,c,True)+text(715,y+34,t,21,ink,True)+text(715,y+62,desc,18,dim)
    h+=box(42,668,1196,1,line)+text(42,711,'Each successful handoff sends the inverse of the arriving actor into the next control.',21,ink,True)+text(42,755,'One cold comparison stops the transfer. The reverse pass restores every control, including its sign.',19,dim)
    plate('cost',h)
with sync_playwright() as pw:
    br=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=br.new_page(viewport=dict(width=1240,height=920),offline=True)
    problems=[];p.on('pageerror',lambda e:problems.append(str(e)))
    p.set_content(Path('../contact.html').read_text());assert not problems,problems
    plates(p)
    for w in (340,390,768,1024,1240):
        p.set_viewport_size(dict(width=w,height=920))
        assert p.evaluate('document.documentElement.scrollWidth')<=w
    print('Three plates rendered. No page overflow at five widths from 340 to 1240.')
    tot=p.evaluate("""()=>{
      let z=0;
      for(let t of ['E','U'])for(let v of G[t])for(let [key,q] of Object.entries(v.modes)){
        let out=q.at(-1);
        if(out.roles.join()!==v.wanted.roles.join())throw Error(key);
        let s=v.initial;
        for(let i=1;i<=q.length;i++){
          let y=q[i-1],j='ALR'.indexOf(y.cmd[1]);
          if((s.roles[j]!==y.roles[j])!==!!y.hit)throw Error('write');
          if(!triangle(v,key,i).includes('LR '+fmt(y.x)))throw Error('drawing');
          z++;s=y;
        }
      }return z}""")
    assert tot==480*38
    print('All signed programs checked in the browser, rendered intermediate cuts',tot)
    ans=p.evaluate("""()=>{n=4;edges=pairs(n);let a=[];
      for(let d=0;d<64;d++)for(let h=0;h<64;h++){
        let [w,num]=plan(d,h);let x=w.length?w.at(-1).g:h;
        if(count(join(x&d,x&d))!==count(join(d,h)))throw Error('comps');
        a.push(count(join(d,h)))
      }return a}""")
    assert ans==[len(joint(4,edges(4,d),edges(4,h)))for d in range(64)for h in range(64)]
    res=p.evaluate("""()=>{let affine=0;
      for(let m=0;m<256;m++){
        edit(m);affine+=+canReuse;for(let j=0;j<8;j++)if(walkT(m,j).at(-1)!==(m>>j&1))throw Error('eval')
      }return affine}""")
    assert res==16
    print('4096 four-role graph tests, 2048 compiled trit outputs, 16 affine tables')
    p.locator('#dead').click();assert p.evaluate('states.length===0&&count(predicted)===4')
    p.locator('#cycle').click();p.locator('#nn').click();assert p.evaluate('+$("nstep").value===1')
    p.locator('#five').click();p.locator('#compare button').first.click();p.locator('#empty').click();assert p.evaluate('count(predicted)===5')
    p.locator('#play').click();p.wait_for_function('k>=2');p.locator('#play').click()
    p.locator('#bank').select_option('U');p.locator('#mode').select_option('gate');p.locator('#end').click();assert p.evaluate('k===10')
    p.locator('#twelve').click();assert p.evaluate('+$("linecut").value===12')
    p.locator('#major').click();p.locator('#inputs button').first.click();p.locator('#scan').press('Home')
    p.locator('#tn').click();assert p.evaluate('+$("scan").value===1')
    p.locator('#size').press('End');p.locator('#failure').select_option('10');assert 'stops' in p.locator('#pass').text_content()
    with p.expect_download() as f:p.locator('#wordfile').click()
    assert len(json.loads(f.value.path().read_text())['commands'])>0
    with p.expect_download() as f:p.locator('#save').click()
    ET.parse(f.value.path())
    assert not problems,problems
    print('Playback, selectors, graph editor, line, blocked relay, JSON and SVG exports passed offline')
    br.close()
