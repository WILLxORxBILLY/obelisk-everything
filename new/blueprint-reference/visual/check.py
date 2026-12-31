"""Rebuild the atlas and verify the finite model and the actual register tape."""
from pathlib import Path
import argparse,sys,shutil,xml.etree.ElementTree as ET
sys.dont_write_bytecode=True
from build import build,HERE
TEST=r"""async ()=>{
 need(live.j===26&&live.receipt===26&&live.o.t.y===11,'Starting example');
 const tape=await unpack();
 let routes=0,callbacks=0,traces=0,outputs=0;
 for(const x of names){
   const groups=routing(x);
   need(groups[0].length===0,'Nonzero stays nonzero');
   for(const j of names){
     need(groups[j].length===(x===j?1056:hit(x,j)?80:16),'Multiplicity');
     const silent=x!==j&&!hit(x,j);
     need(possibleFunctions(groups[j])===(x===j?417:silent?8:32),'Function count');
     for(const [a,b] of groups[j]){
       const F=routeFunction(a,b),r=recoverFunction(x,j,F);
       need(r.queries.length===(silent?1:5),'Probe cost');
       if(silent)need(r.pair.includes(a)&&r.pair.includes(b),'Unordered pair');
       for(const v of names){
         need(r.U(v)===turn(b,turn(a,v)),'Recovered destination');
         outputs++;
       }
     }
     routes+=groups[j].length;
   }
 }
 const lines=live.callback.lines;
 need(new Set(lines.map(({i,r})=>[Math.min(i,r),Math.max(i,r)].join())).size===42,'Lost columns');
 for(let j=0;j<64;j++)for(const delta of [0,64])for(const bit of [0,1]){
    const run=second(install(j,bit).tag,j^delta);
    need(run.j===j&&run.bit===(j?bit:0)&&run.z===(j^axis(j)),'Callback');
    const reads=names.flatMap(k=>names.filter(i=>run.at(k,i)).map(i=>[k,i]));
    need(reads.length===(j?2:0)&&reads.every(([k,i])=>i===j&&(k===j||k===run.z)),'Nominal readings');
    callbacks++
 }
 const cases=[[11089n,1,20,0,0],[11089n,1,20,1,0],[11089n,1,20,1,1],[11090n,1,20,1,0],[11089n,1,4,0,0],[literal.limit-1n,33,49,1,1],[0n,0,0,0,0],[11089n,1,20,0,1,true]];
 for(const [c,a,b,v,u,pad] of cases){
   const t=session(c,a,b,v,u,v,0),run=verifyRegisters(tape,t,!!pad);
   need(run.j===(pad?0:t.j),'Wrong registered site');traces++
 }
 need(evidence.kept.length===7&&evidence.counts.join()==='13888,7168,3712,1936,928,424','Law counts');
 const click=k=>$(k).click(),change=(k,v)=>{$(k).value=v;$(k).dispatchEvent(new Event('change'))};
 need($('probeTrace').textContent.includes('{1, 20}'),'Recovered pair');
 for(const [id,n] of [['fixedEnd','417'],['positiveEnd','32'],['silentEnd','8'],['liveEnd','8']]){
   click(id);need($('probeStats').querySelectorAll('b')[2].textContent===n,'Probe panel');
 }
 click('alternate');need(live.o.t.y===14&&live.j===26,'Other junction');
 click('bad');need(!$('notice').hidden&&live.o.t.y===14,'Padding refusal');
 click('reset');click('return');need(step===9,'Undo');
 click('begin');click('forward');need(step===1,'Forward');
 change('response',1);need(live.receipt===90,'Private installation');
 click('origin');need(live.receipt===218,'Other ingress');
 click('forge');need(matching,'Forged copy diagnosis');
 click('oldBit');need(live.callback.bit===0&&live.receipt===218,'Independent receiver');
 change('represent',1);need(live.h===90&&live.callback.j===26,'Two lifts');
 click('policy');need($('policyMsg').textContent.includes('16,897'),'Policy count');click('equations');
 $('prefix').value=24;originView();click('third');
 need($('twinTable').querySelectorAll('tr.diff').length===1,'Earliest divergence');
 document.querySelector('[data-dest="60"]').click();click('sample');need(live.j===60,'Actor choice');
 for(const [k,want] of [0,4,16].entries()){
   change('shape',k);need(landing().starts.length===want,'Bridge');
   for(const x of landing().starts)need(literal.openCode(landing().build(x)).x===x,'Literal build');
 }
 change('shape',1);click('emit');need(live.o.n===4,'Four leaves');
 reset();await audit(false);need($('traceNote').textContent.includes('Passed'),'UI tape');
 return {routes,outputs,callbacks,traces,stages:led.groups.length,packedUpdates:led.gates};
}"""
BOUNDS=r"""()=>{
 const errors=[];
 if(document.documentElement.scrollWidth>innerWidth)errors.push('overflow '+innerWidth);
 for(const svg of document.querySelectorAll('svg')){
   const rect=svg.viewBox.baseVal,texts=[...svg.querySelectorAll('text')];
   for(const [i,t] of texts.entries()){
     const a=t.getBBox();
     if(a.x<0||a.y<0||a.x+a.width>rect.width||a.y+a.height>rect.height)errors.push('outside '+t.textContent);
     for(const u of texts.slice(i+1)){
       const b=u.getBBox();
       if(a.x<b.x+b.width&&b.x<a.x+a.width&&a.y<b.y+b.height&&b.y<a.y+a.height)
         errors.push(t.textContent+' overlaps '+u.textContent);
     }
   }
 }
 return errors
}"""
def browser(html,dest):
    from playwright.sync_api import sync_playwright
    errors=[]
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        q=b.new_page(viewport={'width':1200,'height':850})
        q.on('pageerror',lambda e:errors.append(str(e)))
        q.on('request',lambda r:errors.append(r.url))
        q.set_content(html)
        assert not errors,errors
        print(q.evaluate(TEST))
        if dest:
            dest.mkdir(parents=True,exist_ok=True)
            for n in ['run','reuse','history','disclosure','limits','recovery']:
                q.locator('#'+n).screenshot(path=str(dest/(n+'.png')))
        for width in [320,360,390,575,762,820,1024,1280]:
            q.set_viewport_size({'width':width,'height':950})
            errors.extend(q.evaluate(BOUNDS))
        if dest:q.screenshot(path=str(dest/'overview.png'))
        b.close()
    assert not errors,errors[:8]
    print('Issuer replay, UI interactions, offline isolation, text checks and eight widths passed')
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--browser',action='store_true')
    p.add_argument('--snapshots',type=Path)
    a=p.parse_args()
    files=build(False)
    for path,s in files.items():
        assert (HERE/path).read_bytes()==s.encode(),path
        if path.endswith('.svg'):
            ET.fromstring(s)
            assert files['index.html'].count(s)==1
    print('Standalone HTML, embedded register tape and four SVG plates rebuilt')
    if a.browser or a.snapshots:browser(files['index.html'],a.snapshots)
