import {chromium} from '/Users/will/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright/index.mjs';
import {mkdtempSync,rmSync} from 'node:fs';
import {resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
import assert from 'node:assert/strict';
assert.equal(process.env.HOME,'/Users/will');
const profile=mkdtempSync('/tmp/obl-review-');
let c;
try{
 c=await chromium.launchPersistentContext(profile,{headless:true,executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',args:['--use-mock-keychain','--password-store=basic','--disable-background-networking','--disable-sync','--no-first-run'],viewport:{width:1280,height:800}});
 const p=c.pages()[0]||await c.newPage();p.setDefaultTimeout(3000);
 const errors=[];p.on('pageerror',e=>{console.log(e); errors.push(e.message)});
 await c.setOffline(true);
 await p.goto(pathToFileURL(resolve('index.html')).href);
 const inspect=await p.evaluate(()=>{
 const bad=[...document.querySelectorAll('a[href^="#"]')].filter(a=>!document.getElementById(a.hash.slice(1))).map(a=>a.hash)
 const n={};
 for(const k of ['both','strict','split','lack','all']){el('subset').value=k;subset();n[k]=el('study').length}
 let claims=0,demands=0,choices=0;
 for(let i=1;i<=62;i++){
  el('study').value=i;study();
  for(const d of el('demand').options){el('demand').value=d.value;demand();demands++}
  for(const d of el('theorem').options){el('theorem').value=d.value;readClaim();claims++}
 }
 for(const t of [15,27,23,17])for(const r of [0,1,2])for(const x of [0,1])for(const y of [0,1]){
  for(const [k,v]of Object.entries({worlds:t,rival:r,av:x,bv:y}))el(k).value=String(v);
  const [title,next,price]=auction();
  const pick=t===17?'none':t===27||r===0?'A':r===2?'tie':'B';
  const want=pick==='none'?'No progress':pick==='tie'?'Tie · abstain':'Choose '+pick;
  const set=Array.from({length:8},(_,i)=>i).filter(i=>t>>i&1).filter(i=>pick==='A'?i%2===x:pick==='B'?Math.floor(i/2)%2===y:true);
  if(want!==title||price!==+(pick==='A')||set.join()!=next.join())throw Error([t,r,x,y]);
  choices++
 }
 el('ownerExample').click()
 return {n,claims,demands,choices,bad}
 });
 console.log(inspect);
 assert.deepEqual(inspect,{n:{both:16,strict:5,split:27,lack:24,all:62},claims:766,demands:175,choices:48,bad:[]})

 const trail=await p.evaluate(()=>{const r=[];for(let j=0;j<11;j++){el('changed').value=j;r.push(traceLineage())}return r});
 assert.deepEqual(trail[4],[4,6,7,9,10]);assert.deepEqual(trail[8],[8]);console.log('Lineage',trail.length);
 const dg=await p.evaluate(()=>{let hits=0; for(let i=0;i<20;i++){el('decision').value=i;hits+=decisionView()}return hits});
 console.log('Decision grounds',dg);assert.ok(dg>80)
 const states=await p.evaluate(()=>{
 let n=0;
 for(const s of [1,-1])for(let a=0;a<3;a++)for(let c=0;c<2;c++)for(let b=0;b<2;b++){
  el('lift').value=String(s);el('experiment').selectedIndex=a;el('cohere').selectedIndex=c;el('axis').selectedIndex=b;reference();
  const expected=(b||c)?'½':(a===2||(a===0&&s===1))?'1':'0';
  if(!el('distribution').textContent.startsWith('P(0) = '+expected))throw Error('wrong reference');
  n++
 }
 return n
 });console.log('Reference combinations',states);
 const results=await p.evaluate(()=>{
 const bad=[...document.querySelectorAll('a[href^="#"]')].filter(a=>!document.getElementById(a.hash.slice(1))).map(a=>a.hash);
 const checks={};
 for(const x of ['open','none','partial','all']){el('filter').value=x;filter();checks[x]=el('result').options.length}
 for(const a of el('result').options){el('result').value=a.value;selectCase()}
 let items=0;
 for(const a of el('program').options){el('program').value=a.value;program();items+=el('command').options.length}
 let n=0,hit=0;
 for(let i=0;i<96;i++){
  el('task').value=i;loadTask();
  if(tree===null)continue;
  for(const w of el('world').options){
   el('world').value=w.value;reset();el('finish').click();n++;hit+=Number(tree===(world>>2&1))
  }
 }
 return {n,hit,items,bad,checks}
 });
 console.log(results);
 assert.deepEqual(results,{n:3648,hit:2880,items:3936,bad:[],checks:{open:99,none:60,partial:39,all:407}});
 for(const width of [1280,820,390]){
  await p.setViewportSize({width,height:810});
  const dims=await p.evaluate(()=>[document.body.scrollWidth,document.documentElement.scrollWidth]);console.log(width,dims);
  assert.deepEqual(dims,[width,width]);
 }
 assert.deepEqual(errors,[]);console.log('PASS');
}finally{
 if(c)await c.close();
 rmSync(profile,{recursive:true,force:true});
}
