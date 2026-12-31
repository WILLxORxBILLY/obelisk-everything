"""Check mathematical model, actual display interactions, print bounds and no network."""
from pathlib import Path
import argparse,json,re,shutil,sys,xml.etree.ElementTree as ET
sys.dont_write_bytecode=True
from build import HERE,build
TEST=r"""([source,native,terminal])=>{
 const modes={ok:'real',permute:'rotate',badFirst:'wrong',blankFirst:'silent',noMiddle:'middle',badLast:'last',blankLast:'absent'};
 for(let r of terminal){
   let j=unitTest(r.n,r.name[5],-1),a=runTest(j,modes[r.mode.slice(4)],0);
   hard(+a.accept===r.packet[0]&&a.values.every((v,i)=>v[2]===r.totals[i]),'terminal '+r.name);
 }
 hard(terminal.length===28,'terminal coverage');
 let aggregateCount=0;
 for(let n of [6,8])for(let f of frames){
  for(let d=-1;d<panels[n].length;d++){
   const j=unitTest(n,f,d),bad=d>=0;
   hard(bad===!!j.issue,'deletion witness');
   for(let k=0;k<n;k++)for(let mode of ['real','wrong','silent','middle','absent','copy','auto']){
    let r=runTest(j,mode,k);
    if(mode==='auto')hard(r.accept&&r.honest!==bad,'generated fault');
    if(!bad)hard(r.accept===['real','copy','auto'].includes(mode),'full sum panel');
    aggregateCount++;
   }
  }
 }
 $('omit').value='0';$('omit').onchange();$('bad').value='auto';$('bad').onchange();
 hard($('aggVerdict').textContent.startsWith('False acceptance'),'drop and retry');
 reset();
 let trialCount=0;
 for(let r of native){
  const b=banks[r.n],f=r.name[0];
  const {first,again,diag}=b.reuse(f,...r.samples.query.slice(0,2));
  hard(again.y===r.samples.reuse[1]&&diag.y===r.samples.diagonal[1],'reuse connection');
  for(let [key,[x,y,raw,out,flags]] of Object.entries(r.samples)){
   const a=b.trial(f,x,y);
   hard(raw===a.R&&(key.startsWith('pilot')?out===null:out===a.Y)&&flags.every((w,i)=>w===a.lanes[i].changes.join('')),'native tie '+r.name+' '+key);
   trialCount++;
  }
 }
 hard(JSON.stringify(source.queries)===JSON.stringify(queries),'queries');
 for(const {d,witness,valid} of source.rows){
  const a=corpus.find(r=>r.d===d);
  hard(valid===!a.mask&&JSON.stringify(witness)===JSON.stringify(a.witness),'bad witness '+d);
 }
 let count=0,num=0;
 for(let n of [6,8])for(let f of frames){
  let b=banks[n],g=b.reuse(f,16,32);
  hard(g.first.Y===(f==='E'?0:12)&&g.first.R===((n===6?0:97)^g.first.Y),'example');
  if(f==='U')hard(g.again.y===(n===6?60:207)&&b.trial(f,16,g.first.Y).Y===(n===6?2:65),'transport');
  for(let x of b.L)for(let y of b.L){ b.reuse(f,x,y);count++ }
  for(let pin of [false,true])for(let m in routes)for(let k=0;k<n;k++){
   const r=pilot(n,f,m,k,pin);
   hard(!!r.pass===['real','clone','drift'].includes(m),'route');
   if(m==='real')hard(r.both===3*n&&r.first<3*n,'coverage');
   num++;
  }
 }
 $('rank').value=6;$('rank').onchange();$('next').click();hard(val('stage')==='4','next');
 $('prev').click();hard(val('stage')==='3','prev');$('rank').value=8;reset();
 $('clear').click();hard(mask===0,'clear');$('minimal').click();hard(mask===7,'panel');
 return terminal.length+' native totals panels, '+aggregateCount+' sum-panel scenarios, '+trialCount+' matched native samples, '+count+' echo and reuse pairs, '+num+' pilot cases, 1024 forms, 32768 panels and 52 witnesses verified'
}"""
BOUNDS=r"""()=>{
 const errors=[];
 if(document.documentElement.scrollWidth>innerWidth)errors.push('page overflow '+innerWidth);
 for(const svg of document.querySelectorAll('svg')){
   if(!svg.getClientRects().length)continue;
   const rect=svg.viewBox.baseVal,texts=[...svg.querySelectorAll('text')];
   for(const [i,t] of texts.entries()){
     const a=t.getBBox();
     if(a.x<rect.x||a.y<rect.y||a.x+a.width>rect.x+rect.width||a.y+a.height>rect.y+rect.height)errors.push('outside '+t.textContent);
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
        records=map(json.loads,(HERE.parent/'evidence/native.jsonl').read_text().splitlines())
        native=[r for r in records if r['n'] in (6,8) and r['mode']=='ok']
        assert len(native)>=8
        terminal=[r for r in map(json.loads,(HERE.parent/'evidence/terminal.jsonl').read_text().splitlines()) if r['n']>2]
        print(q.evaluate(TEST,[json.loads((HERE.parent/"adversary/panel.json").read_text()),native,terminal]))
        if dest:
            dest.mkdir(parents=True,exist_ok=True)
            for n in ['echo','pilots','reuse','defects','aggregate']:
                q.evaluate('panel',n)
                q.locator('#'+n).screenshot(path=str(dest/(n+'.png')))
        for width in [320,360,390,580,750,840,1024,1280]:
            q.set_viewport_size({'width':width,'height':950})
            for n in ['pilots','reuse','defects','aggregate','echo']:
                q.evaluate('panel',n)
                errors.extend(q.evaluate(BOUNDS))
            if dest and width==390:q.screenshot(path=str(dest/'phone.png'))
        q.emulate_media(media="print")
        errors.extend(q.evaluate(BOUNDS))
        pdf=q.pdf(prefer_css_page_size=True,print_background=True)
        assert len(re.findall(rb"/Type\s*/Page\b",pdf))==5,'Expected five pages'
        if dest:(dest/'plates.pdf').write_bytes(pdf)
        b.close()
    assert not errors,errors[:12]
    print('Offline simulation, controls, eight widths and five print pages passed')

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
    print('Standalone HTML and five vector plates reproduced')
    if args.browser or args.snapshots:browser(files['index.html'],args.snapshots)
