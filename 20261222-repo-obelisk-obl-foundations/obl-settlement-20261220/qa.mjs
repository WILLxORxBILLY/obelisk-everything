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
