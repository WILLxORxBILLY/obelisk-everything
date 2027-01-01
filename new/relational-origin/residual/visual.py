"""Offline interaction checks and deterministic SVG proofs from live states."""
from pathlib import Path
import json,os,shutil,sys
from playwright.sync_api import sync_playwright
import xml.etree.ElementTree as ET
import html
ink='#132d35';sea='#006f68';lil='#693fa3';dim='#48616a';rust='#a84816';line='#c8d4d1';paper='#f7f6f1'
def text(x,y,s,size=17,color=ink,bold=False,a='start'):
    return f'<text x="{x}" y="{y}" font-size="{size}" fill="{color}" font-weight="{700 if bold else 400}" text-anchor="{a}">{html.escape(str(s))}</text>'
def box(x,y,w,h,col='white',r=8):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{col}"/>'
def group(x,y,body,scale=1):return f'<g transform="translate({x} {y}) scale({scale})">{body}</g>'
def begin(no,title,deck):
    return (box(0,0,1280,810,paper,0)+text(46,48,'OBELISK    /    RELATIONAL ORIGIN      +      '+no,16,sea,True)
            +text(1234,48,'E    /    INITIAL REPRESENTATIVES  +',15,dim,True,'end')
            +box(46,67,1188,1,ink,0)+text(46,120,title,38,ink,True)+text(46,158,deck,20,dim))
def plate(name,body):
    src='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1280 810" width="1280" height="810" font-family="DejaVu Sans, sans-serif">'+body+'</svg>\n'
    ET.fromstring(src);fn=Path('../evidence/rs-'+name+'.svg')
    if '--write' in sys.argv:fn.write_text(src)
    assert list(ET.fromstring(src).itertext())==list(ET.parse(fn).getroot().itertext())
    page=br.new_page(viewport=dict(width=1280,height=810),offline=True)
    page.set_content('<style>body{margin:0}</style>'+fn.read_text())
    assert page.evaluate("Array.from(document.querySelectorAll('text')).every(v=>v.getBoundingClientRect().right<=1280 && v.getBoundingClientRect().left>=0)")
    if '--screens' in sys.argv:page.screenshot(path='/workspace/scratch/p80/'+name+'.png')
    page.close()
def fmt(n):return ('+' if n>=0 else '−')+str(abs(n))
def plates(p):
    h=begin('80','Same signed return. Different working actors.','Each path uses all four actors twice. The choice of where transport begins changes what comes home.')
    for i,(key,title) in enumerate([('early','Start at 128'),('late','Restart at the middle refusal')]):
        x=46+603*i
        h+=box(x,197,584,367)+text(x+22,240,title,23,ink,True)
        h+=group(x+23,257,p.evaluate("id=>$(id).innerHTML",key),1.12)
    h+=text(46,615,'How many distinct continuation states can a service test reveal?',23,ink,True)
    for i,(v,t) in enumerate([(20,'Signed X'),(48,'Plus one routing reply'),(60,'Plus a second reply')]):
        x=46+402*i;h+=text(x,681,v,42,lil,True)+text(x+74,676,t,19,dim)+box(x,705,370,9,line)+box(x,705,round(370*v/60),9,lil)
    h+=text(46,768,'Each signed target admits three actors. At most two effective offers separate any specified pair.',19,ink)
    plate('returns',h)
    h=begin('81','One positive write carries the relationship.','Mirror gate   /   ABCD [ Q ] DCBA      ·      Pack with DABC      ·      Signed X is the ordered product LR.')
    d=p.evaluate("seq.map(id=>graph[id])")
    for i,(n,title) in enumerate([(0,'01   After packing'),(1,'02   D moves L'),(4,'03   Four calls later')]):
        x=46+401*i;s=d[n];h+=box(x,187,386,348)+text(x+16,222,title,21,ink,True)
        h+=group(x+9,229,p.evaluate("i=>star(graph[seq[i]],i===4?-1:A.indexOf(word[i+4]))",n),.735)
        for j,(label,c) in enumerate([('l',lil),('r',rust),('x',sea)]):
            h+=text(x+16+123*j,514,label.upper()+' '+fmt(s[label]),18,c,True)
    h+=text(46,583,'CALL',15,dim,True)+text(163,583,'REPLIES',15,dim,True)+text(313,583,'WRITE',15,dim,True)+text(443,583,'L',15,lil,True)+text(535,583,'R',15,rust,True)+text(640,583,'X',15,sea,True)
    for j,s in enumerate(d[1:]):
        y=622+j*40;l,r,_=d[j]['o'][3-j]
        for x,v,c in [(46,'DCBA'[j],ink),(163,f'{l}   {r}',dim),(313,'L' if l else 'R',ink),(443,fmt(s['l']),lil),(535,fmt(s['r']),rust),(640,fmt(s['x']),sea)]:
            h+=text(x,y,v,19,c,True)
    h+=box(766,561,468,205,'#e2efeb')+text(789,601,'Exposure is a separate operation',20,sea,True)
    for j,s in enumerate(['CBA into R exposes +128 and retains −7.','D into L restores −100 and gives up the','transported distinction. The same zero','alone cannot recover the released actor.']):h+=text(789,642+j*31,s,17)
    plate('route',h)
with sync_playwright() as pw:
    br=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=br.new_page(viewport=dict(width=1320,height=920),offline=True)
    problems=[];p.on('pageerror',lambda e:problems.append(str(e)))
    p.set_content(Path('../residual.html').read_text())
    assert not problems,problems
    plates(p)
    for width in (340,390,768,1024,1320):
        p.set_viewport_size(dict(width=width,height=920))
        assert p.evaluate('document.documentElement.scrollWidth')<=width
        if '--screens' in sys.argv and width in (340,1320):p.screenshot(path=f'/workspace/scratch/p80/ui{width}.png',full_page=True)
    print('Two SVG plates parsed and rendered, five viewport widths 340 to 1320')
    result=p.evaluate("""()=>{
      let cuts=0,offers=0,seen=new Set();
      function ok(v){if(!v)throw Error('failed at '+word+' '+idx)}
      for(let t of ['E','U']){
       $('bank').value=t;
       for(let w of Object.keys(data.H[t]))for(let o of [0,4]){
        $('hist').value=w;$('origin').value=o;load();
        let ref=data.H[t][w];
        for(let i=0;i<seq.length;i++){
          goto(i);let s=current();cuts++;
          ok($('L').textContent===fmt(s.l)&&$('R').textContent===fmt(s.r)&&$('X').textContent===fmt(s.x));
          if(o===4)ok(['l','r','x','k'].every(v=>ref.cuts[i][v]===s[v]));
          for(let j=0;j<4;j++){
           let [l,r,id]=s.o[j];seen.add(''+l+r);
           $('offers').children[j].click();let v=current();offers++;
           ok(v===graph[id]&&((s.x!==v.x)===(l!==r)));
           ok((s.l!==v.l)===!!(l&&!r)&&(s.r!==v.r)===!!(r&&!l));
           $('undo').click();ok(s===current())
          }
        }
       }
       for(let [id,s] of Object.entries(graph))for(let j=0;j<4;j++){
         let [l,r,end]=s.o[j];ok(graph[end].o[j][2]===id)
       }
      }
      $('reset').click();return [cuts,offers,seen.size]
    }""")
    assert result==[1232,4928,4];print('Two origins, both banks, 44 words per bank, cuts / branch offers / guard rows',result)
    p.locator('#strict').check();assert p.locator('#matrix button:disabled').count()==2
    p.locator('#matrix button:enabled').first.click();assert p.evaluate('idx')==4
    p.locator('#reset').click();p.locator('#play').click()
    p.wait_for_function('idx===2');p.locator('#play').click();assert p.evaluate('timer===null')
    p.locator('#back').click();assert p.evaluate('idx')==1
    p.locator('#next').click();assert p.evaluate('idx')==2
    p.locator('#count').press('End');assert p.locator('#n').text_content()=='15'
    p.locator('#examples button').nth(1).click();assert p.evaluate("current().l")==4
    with p.expect_download() as f:p.locator('#download').click()
    ET.parse(f.value.path())
    assert not problems,problems
    print('Signed involutions, playback, navigation, strict filter, pressure, example and SVG download passed offline')
    br.close()
