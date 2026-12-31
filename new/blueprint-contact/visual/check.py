"""Offline graphics and independent browser implementation checks."""
import sys
sys.dont_write_bytecode=True
from pathlib import Path
import argparse,shutil,xml.etree.ElementTree as ET
from build import build,HERE,G

def samples(law,q):
    t=G.Tree(law,q)
    def row(v):
        n,z,r,c=t.describe(v)
        return [n,z,r,c,*([t.code(k) for k in v] if n else [0,0]),str(G.interleave(v))]
    rows=[row(x) for x in t.fresh]+[row(t.ten())]
    for z in t.marks:
        for n in range(1,6):
            edges=[0,G.C[n]] if n==1 else [t.offset(n,i) for i in range(1,n+1)]
            for lo,hi in zip(edges,edges[1:]):
                for r in [lo,hi-1]:rows.append(row(t.unrank(n,z,r)))
    return [law,q,rows]
TEST=r"""rows=>{
 let cases=0,motions=0,contacts=0;
 for(const [law,chart,records] of rows){
   const U=buildLaw(law,chart);
   const V=install(U);
   for(const [n,z,r,c,l,b,slots] of records){
     const p=recover(U,BigInt(c));
     ensure(p.n===n&&p.z===z&&p.r===BigInt(r),'Open');
     if(n)ensure(p.l.c===BigInt(l)&&p.b.c===BigInt(b),'Split');
     const w=p.wide.reduceRight((a,x)=>(a<<6n)+BigInt(x),0n);
     ensure(w===BigInt(slots),'192-bit order');
     ensure(parseTree(U,p.word)===p.c,'Parse and join');
     cases++;
   }
   for(const w of U.Y){
     const list=stars(U,U.Y[0],w);
     ensure(list.length===16&&list.filter(d=>d.ok).length===(w===U.Y[0]?16:1),'Stars')
   }
   for(const a of names)for(const z of names){
     const r=move(U,z,a);
     ensure(r[0].q===U.Q(z)&&r[2].z===(U.B(a,z)?a^z:z),'Two recipients');motions++
   }
   for(let x=0;x<=63;x++)for(let i=0;i<4;i++){
     const v=respond(U,x,i);
     ensure(v.every(row=>row.changed===(row.x===x&&i>0&&i<3)&&row.ack===+row.changed),'Contact or ack');
     ensure(v.reduce((a,b)=>a^b.reply,0)===(x&&i===2?V.tag(x):0),'Reply');contacts++
   }
 }
 $('takeLiteral').click();const oldAnswer=$('echoInfo').textContent;$('flipEcho').click();
 ensure(oldAnswer!==$('echoInfo').textContent,'Independent reply');$('flipEcho').click();
 for(let h=0;h<499968;h+=499){
   const [m,v]=decodeContext(h);
   ensure(encodeContext(buildLaw(m,v))===h,'Context round trip')
 }
 $('ctx').value='499967';$('contextForm').requestSubmit();ensure(encodeContext(A)===499967,'Last context');
 $('ctx').value='499968';$('contextForm').requestSubmit();ensure(encodeContext(A)===499967,'Padded context');
 const click=id=>$(id).click();
 click('std');click('repeat');ensure($('residual').textContent.includes('16 remaining'),'Repeated star');
 for(let i=0;i<4;i++)click('carry');ensure(phase===4,'Transport');click('rewind');
 click('ten');ensure(tree.z===27,'Standard root');
 click('same');ensure(tree.z===24&&request===24,'Alternate root');
 click('bad');ensure($('acquired').classList.contains('bad')&&A.chart===12,'Reject degenerate');
 click('reset');click('shift');click('first');click('second');click('std');click('four');
 ensure(starts(A,tree).length===4&&lineCode(tree,10)===50724194n,'Shape bridge');
 click('lineout');ensure(request===4,'End request');
 click('mixed');ensure($('treeerror').textContent.includes('mixed'),'Mixed');
 click('padding');ensure($('treeerror').textContent.includes('Padding'),'Padding');
 click('trap');ensure(starts(A,tree).length===0,'No path');
 click('emit');ensure(request===tree.z,'Root request');
 click('takeLiteral');ensure(request===15&&literal.split(11089n).y===11,'First line');
 click('otherLiteral');ensure(request===15&&literal.split(11090n).y===14,'Second line');
 click('go');click('ack');ensure($('carryback').textContent.includes('79'),'Reply');
 click('undo');ensure(!document.querySelector('.changed'),'Undo');
 $('literal').value=String(1n<<68n);$('literalform').requestSubmit();ensure(!request,'No request');
 click('std');click('takeLiteral');
 return {cases,motions,contacts};
}"""
BOUNDS=r"""()=>{
 const failures=[];
 if(document.documentElement.scrollWidth>innerWidth)failures.push('page overflow');
 for(const svg of document.querySelectorAll("svg")){
   const v=svg.viewBox.baseVal,items=[...svg.querySelectorAll("text")];
   items.forEach((t,i)=>{
     const b=t.getBBox();
     if(b.x<0||b.y<0||b.x+b.width>v.width||b.y+b.height>v.height)failures.push('outside '+t.textContent);
     for(const u of items.slice(i+1)){
       const a=u.getBBox();
       if(a.x<b.x+b.width && b.x<a.x+a.width && a.y<b.y+b.height && b.y<a.y+a.height)
         failures.push(t.textContent+' overlaps '+u.textContent)
     }
   })
 }
 return failures
}"""

def browser(html,dest=None):
    from playwright.sync_api import sync_playwright
    errors=[]
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which("chromium"),args=['--no-sandbox'])
        q=b.new_page(viewport={'width':1200,'height':850})
        q.on('pageerror',lambda e:errors.append(str(e)))
        q.on('request',lambda req:errors.append(req.url))
        q.set_content(html)
        print(q.evaluate(TEST,[samples(*ctx) for ctx in [(G.STD,0),G.ALT,(G.STD,2)]]))
        if dest:
            dest.mkdir(parents=True,exist_ok=True)
            for tag in ['learn','move','trees','response','echoBox','price']:
                q.locator('#'+tag).screenshot(path=str(dest/(tag+'.png')))
        for width in [1280,1050,980,820,760,640,390,320]:
            q.set_viewport_size({'width':width,'height':850})
            errs=q.evaluate(BOUNDS)
            if errs:errors.append((width,errs))
        b.close()
    assert not errors,errors
    print("UI controls, independent codec, 8 viewport checks and offline isolation passed")

def main():
    cli=argparse.ArgumentParser()
    cli.add_argument('--browser',action='store_true')
    cli.add_argument('--snapshots',type=Path)
    flags=cli.parse_args()
    files=build(False)
    for name,s in files.items():
        assert (HERE/name).read_bytes()==s.encode(),name
        if name.endswith('.svg'):
            ET.fromstring(s)
            assert files['index.html'].count(s)==1,name
    print("Reproduced six static plates and standalone HTML byte for byte")
    if flags.browser or flags.snapshots:browser(files['index.html'],flags.snapshots)
if __name__=='__main__':main()
