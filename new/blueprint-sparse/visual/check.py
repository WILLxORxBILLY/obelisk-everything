"""Verify the offline atlas, embedded schedule, exhaustive code map and four plates."""
from pathlib import Path
import argparse,re,shutil,sys,xml.etree.ElementTree as ET
sys.dont_write_bytecode=True
from build import HERE,build
TEST=r"""()=>{
  const want=(v,k)=>demand(v,k);
  let active=0,idle=0,unused=0;
  for(const z of seq(1024)){
    const a=openReceipt(z);
    if(a.i){
        want(code(a.i,a.y)===z,"Code round trip");
        want(actors.filter(k=>k>>4===a.y).length===8,"Allowed changes");
        active++;
    }else if(!z)idle++;else unused++;
  }
  want(active===945&&unused===78&&idle===1,"Code population");
  want(nodes.filter(n=>n.tabIndex===0).length===1,"Keyboard grid entry");
  want(actors.length===120,"Actor count");
  let runs=0,taps=0;
  for(const j of seq(64))for(const b of [0,1]){
    const a=replay(bytes,j,83,b);runs++;taps+=a.tapped;
    const p=a.p;
    if(j&&B(83,site(j,b)))want(p.k===j&&p.reply===(site(j,b)>>1&1),"Live reply");
    else want(p.z===0&&p.next===0,"Silent request");
  }
  for(const a of seq(256)){
    const rr=replay(bytes,26,a,1);
    if(!q(a))want(!rr.p.z&&!rr.s.z,"Suppressed");
    taps+=rr.tapped;runs++;
  }
  want(moments([[26,5]],4).join()==='5,49,39,18','Plate 3 first row');
  want(moments([[27,5]],4).join()==='5,52,34,1','Plate 3 second row');
  want(moments([[26,5],[27,5]],4).join()==='0,5,5,19','Plate 3 combination');
  want(decode([0,5,5,19]).P.join()==='17,1,1','Two-root polynomial');
  const equal=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
  let pairs=0;
  for(const i of sites)for(let j=i+1;j<64;j++)for(const y of ys){
    const terms=[[i,y],[j,y]], d=decode(moments(terms,4));
    want(d&&equal(d.terms,terms),"Two equal weights at distinct sites");pairs++;
  }
  for(const t of [1,2,3,4])for(const k of seq(17)){
    const terms=seq(t).map(j=>[10*j+1+k,(3*k+j)%15+1]);
    want(equal(decode(moments(terms,2*t)).terms,terms),'Larger moments');
  }
  want(Object.keys(samples).length===10,"Native fixture count");
  for(const [name,expected] of Object.entries(samples)){
    loadSample(name);
    const {h,a,b,p,s,m,issue}=live;
    want(matches(name)&&equal([h,a,p.k,p.z,p.reply,p.next,s?s.k:0,s?s.z:0],expected),"Native record "+name);
    if(m==='live'&&issue){runs++;taps+=replay(bytes,h,a,b).tapped}
  }
  const click=k=>el(k).click(),change=(k,v)=>{el(k).value=v;el(k).dispatchEvent(new Event('change'))};
  click('reset');want(live.p.z===789&&live.s.z===789,"Initial example");
  click('twin');want(live.p.reply===1&&live.s.z===837,"Changed return");
  click('issue');want(!live.s&&live.p.next===27,'Unissued');
  want(el("snapshot").textContent.includes('0x03'),"No second pulse");
  click('issue');click('undo');want(value('cursor')===6,"Undo");
  click('back');click('forward');want(value('cursor')===6,"Step controls");
  change('wiring','bypass');want(!live.p.z&&live.s.z===0,"Bypass");
  change('wiring','wrong');want(live.p.k===27&&live.p.z===837,"Swap");
  change('wiring','shadow');want(!live.p.changed&&live.p.z===789,"Shadow");
  change('site',0);want(!live.p.z,"Off");
  change('actor',0);want(!live.s.z,"Nonpositive actor");
  click('reset');click('idle');want(currentCode===0,"Idle");
  click('unused');want(currentCode===16,"Unused code");
  el("bits").lastChild.click();want(currentCode===17,"Low bit");
  nodes[789].click();want(value('focus')===26,"Grid selection");
  change('focus',27);want(currentCode===837,"Site selection");
  change('weight',3);want(currentCode===code(27,3),"Weight selection");
  click('record');want(currentCode===789,"Current tap");
  click('cancel');want(el("reconstruction").textContent.includes("no net"),"Cancellation");
  click('overflow');want(el("momentNote").textContent.includes("identical"),"Overcapacity alias");
  click('duo');click('add');change('limit',3);
  want(el("reconstruction").textContent.includes('site 3 '),"Third term");
  click('duo');click('verify');want(el("tapeNote").textContent.includes("Passed"),"Tape control");
  return {active,idle,unused,pairs,runs,taps,commands:bytes.length/5};
}"""
BOUNDS=r"""()=>{
 const errors=[];
 if(document.documentElement.scrollWidth>innerWidth)errors.push('page overflow '+innerWidth);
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
        q=b.new_page(viewport={'width':1180,'height':960},offline=True)
        q.on('pageerror',lambda e:errors.append(str(e)))
        q.on('request',lambda r:errors.append(r.url))
        q.set_content(html)
        assert not errors,errors
        print(q.evaluate(TEST))
        if dest:
            dest.mkdir(parents=True,exist_ok=True)
            for n in ['contact','bank','moments','price']:
                q.locator('#'+n).screenshot(path=str(dest/(n+'.png')))
        for width in [320,360,390,580,750,840,1024,1280]:
            q.set_viewport_size({'width':width,'height':950})
            errors.extend(q.evaluate(BOUNDS))
            if dest and width==390:q.screenshot(path=str(dest/'phone.png'))
        q.emulate_media(media="print")
        errors.extend(q.evaluate(BOUNDS))
        pdf=q.pdf(prefer_css_page_size=True,print_background=True)
        assert len(re.findall(rb"/Type\s*/Page\b",pdf))==4,'Expected four pages'
        if dest:(dest/'plates.pdf').write_bytes(pdf)
        b.close()
    assert not errors,errors[:12]
    print('Offline register replay, controls, eight widths and four print pages passed')

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--browser',action='store_true')
    parser.add_argument('--snapshots',type=Path)
    args=parser.parse_args()
    files=build(False)
    for name,s in files.items():
        assert (HERE/name).read_bytes()==s.encode(),name
        if name.endswith('.svg'):
            ET.fromstring(s)
            assert files['index.html'].count(s)==1
    print('Tape, standalone HTML and four vector plates reproduced')
    if args.browser or args.snapshots:browser(files['index.html'],args.snapshots)
