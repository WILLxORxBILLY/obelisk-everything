"""Offline consistency checks for the HTML, SVG plates and embedded circuits."""
from pathlib import Path
from hashlib import sha256
from xml.etree import ElementTree as ET
import json, shutil, re
from playwright.sync_api import sync_playwright

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
TEST=r"""()=>{
  function chk(ok,msg){if(!ok)throw Error(msg)}
  chk(last.n===10&&last.l.n===5&&last.r.n===5,'initial tree');
  let trials=0;
  for(const m of [0,1]){
    for(const [,w,x,k] of examples){
      const z=make(m,w,x,k),u=inspect(m,z);
      chk(u.tag===base[w.length]+k&&arrayEq(u.word,w),'tree');
      chk(m?u.start===x:u.start===0&&u.end===0,'start');
      chk(m?u.end===w.reduce((p,a)=>p^a,x):true,'end');
      chk(!!split(m,z)===(w.length>=2),'cut');
    }
    // Every size, every root cut, first and last ordinal within that cut.
    for(let n=2;n<=10;n++){
      let rank=0;
      for(let k=1;k<n;k++){
        const sz=cat[k]*cat[n-k];
        for(const offset of new Set([0,sz-1])){
          const w=Array(n).fill(1),z=make(m,w,2,rank+offset);
          const v=split(m,z);
          chk(v&&join(m,v.left,v.right)===z,'inverse');
          chk(openPacket(m,v.left).length===BigInt(k),'left size');
          chk(openPacket(m,v.right).length===BigInt(n-k),'right size');
          trials++;
        }
        rank+=sz;
      }
      chk(rank===cat[n],'Catalan size');
    }
    chk(openPacket(m,LIMIT-1n)===null&&split(m,LIMIT-1n)===null,'padding');
    const a=load(m,m?2:0,1);
    chk(join(m,a,load(m,m?3:0,0))===null,'empty');
    chk(join(m,make(m,Array(10).fill(1),2,0),a)===null,'horizon');
  }
  const a=load(0,0,1),ab=join(0,a,load(0,0,4));
  chk(!join(0,ab,load(0,0,5)),'incompatible comparison');
  chk(join(1,load(1,2,1),load(1,2,1))===null,'incompatible starts');
  const unique=new Set();
  let loads=0,allowed=0;
  for(let x=0;x<64;x++)for(let a=0;a<64;a++){
    const z=load(1,x,a);
    const expected=x>0 && (a===0||hit(x,a)===1);
    chk((z!==null)===expected,'leaf legality');
    if(expected){
      unique.add(String(z));allowed++;
      const u=openPacket(1,z);
      chk(u.start===BigInt(x)&&u.end===BigInt(x^a)&&u.word===BigInt(a),'leaf open');
    }
    loads++;
  }
  chk(unique.size===2079&&allowed===2079,'pointed injectivity');
  chk(load(0,0,0)===0n&&openPacket(0,0n).length===0n,'unpointed empty');
  for(const a of all)chk(openPacket(0,load(0,0,a)).word===BigInt(a),'unpointed actor');
  const a0=inspect(1,make(1,[1,1,1],2,1)),a1=inspect(1,make(1,[1,1,1],2,0));
  chk(a0.code!==a1.code&&a0.end===a1.end&&a0.l.n!==a1.l.n,'chronology collision');
  chk(arrayEq(plane(a0,1),plane(a1,1)),'t1');
  chk(arrayEq(plane(a0,3),[1582095,1605501,29244])&&arrayEq(plane(a1,3),[9075,9153,84]),'t3');
  chk(peel(plane(a0,3)).join('')==='JLJLL'&&peel(plane(a1,3)).join('')==='JJLLL','peeling');
  const sets=Array.from({length:24},()=>new Set());
  for(let a=1;a<=2;a++)for(let b=1;b<=2;b++)for(let z=1;z<=2;z++){
    const w=trace(a,b,z,turns),back=trace(a,b,w.at(-1),[...turns].reverse().join(''));
    chk(w.at(-1)===(a===2&&b===2?3-z:z),'recipient');
    chk(arrayEq(w,[...back].reverse()),'reverse');
    w.forEach((v,i)=>sets[i].add(v));
  }
  chk(Math.max(...sets.map(s=>s.size))===4,'peak');
  return [trials,loads,allowed];
}"""
UI=r"""()=>{
  const click=id=>$(id).click(),read=id=>$(id).textContent,first=last.code;
  click('leftTake');ensure(last.n===5,'inspect child');
  $('raw').value=String(first);click('split');ensure(last.code===first,'typed packet');
  click('padding');ensure(last.code===first&&$('feedback').classList.contains('warn'),'refusal');
  click('clear');ensure(!last.n&&$('parts').hidden,'empty');
  click('match');ensure(last.n===2,'matching join');
  click('reject');ensure(read('feedback').includes('refused'),'mismatch');
  const seq=examples[0];
  const packetIn=make(1,seq[1],seq[2],0),p=split(1,packetIn);
  $('leftIn').value=String(p.left);$('rightIn').value=String(p.right);click('join');
  ensure(last.code===packetIn&&last.l.code===p.left&&last.r.code===p.right,'typed operands');
  click('word');ensure(mode===0&&last.start===0&&last.end===0,'drop start');
  click('reject');ensure(read('feedback').includes('refused'),'infeasible word');
  click('pointed');ensure($('install').open&&mode===0,'physical conversion');
  click('cancelStart');click('pointed');click('confirmStart');
  ensure(mode===1&&last.start===1,'fresh start selection');
  click('aaR');click('sendAA');ensure(last.n===3&&last.tag===3,'triple');
  $('shape').value=1;$('shape').dispatchEvent(new Event('input'));ensure(last.tag===4,'slider');
  click('s');ensure(read('forced')==='Undetermined'&&read('actual')==='No','port');
  click('reveal');ensure(read('forced')==='No','exposed');
  click('q');ensure(read('forced')==='Yes','junction');
  click('depth0');ensure(read('u')==='1 · 0 bits','root count');
  click('depth10');ensure(read('p')==='348,069,662,054,218,204,191 · 69 bits','capacity');
  click('reverse');click('x');ensure(read('final')==='0','controlled flip');
  for(let i=0;i<receipts.length;i++){
    $('batch').value=i;$('batch').dispatchEvent(new Event('change'));
    ensure($('receiptRows').children.length===receipts[i].inputs.length,'batch rows');
    const first=$('receiptRows').querySelector('button');
    if(first&&i<4){
      const j=Number(first.dataset.lane);
      first.click();
      ensure(last.code===BigInt(receipts[i].inputs[j].code??receipts[i].outputs[j].out),'recorded input');
    }
  }
  preset(0);
  return true;
}"""

def verify(q):
    html=(HERE/'index.html').read_text()
    d=json.loads(re.search(r'<script id="payload" type="application/json">(.*?)</script>',html,re.S)[1])
    for path in sorted(HERE.glob('*.svg')):
        svg=path.read_text().strip()
        ET.fromstring(svg)
        assert html.count(svg)==1
    assert len(list(HERE.glob('*.svg')))==6
    for key,net in d['nets'].items():
        raw=(ROOT/f'native/{key}.obl').read_bytes()
        assert net['sha']==sha256(raw).hexdigest()
        assert net['stats']['and']==raw.count(b'change(') and net['stats']['xor']==raw.count(b'other(')
    logs=[json.loads(s,parse_int=str) for s in (ROOT/'evidence/native.jsonl').read_text().splitlines()]
    assert d['receipts']==[{k:row[k] for k in ('op','inputs','outputs')} for row in logs]
    errors=[]
    q.on('pageerror',lambda ex:errors.append(str(ex)))
    q.set_content(html)
    assert not errors,errors
    loc=q.locator
    trials,loads,allowed=q.evaluate(TEST)
    assert q.evaluate(UI)
    with q.expect_download() as dl:
        loc('#save').click()
    snapshot=json.loads(Path(dl.value.path()).read_text())
    assert snapshot['n']==10 and snapshot['l']['n']==snapshot['r']['n']==5
    with q.expect_download() as dl:
        loc('#export').click()
    assert json.loads(Path(dl.value.path()).read_text())==d['receipts'][-1]
    widths=[1280,1024,980,950,760,420,320]
    for width in widths:
        q.set_viewport_size({'width':width,'height':850})
        assert q.evaluate('document.documentElement.scrollWidth<=innerWidth'),width
        assert q.evaluate("""()=>[...document.querySelectorAll('figure svg text')].every(e=>{
          const b=e.getBBox(),v=e.ownerSVGElement.viewBox.baseVal;
          return b.x>=0&&b.y>=0&&b.x+b.width<=v.width&&b.y+b.height<=v.height
        })"""),width
    loc('figure').first.click()
    assert loc('#large').is_visible()
    loc('#close').click()
    assert not loc('#large').is_visible() and not errors,errors
    print(loc('#boot').inner_text())
    print(f'{trials} shape boundary checks, {loads} pointed load probes, {allowed} distinct accepted records')
    print('PASS · typed packets, all root sizes, profile conversion, plane peeling, junction, 8 turn traces, 6 plates, 7 widths')

if __name__=='__main__':
    assert __debug__
    with sync_playwright() as p:
        b=p.chromium.launch(executable_path=shutil.which('chromium'))
        verify(b.new_page(offline=True))
        b.close()
