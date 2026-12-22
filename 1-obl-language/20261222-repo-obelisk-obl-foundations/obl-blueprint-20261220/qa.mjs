import {chromium} from '/Users/will/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright/index.mjs';
import {mkdtempSync,rmSync} from 'node:fs';
import {resolve} from 'node:path';
import {pathToFileURL} from 'node:url';
import assert from 'node:assert/strict';
assert.equal(process.env.HOME,'/Users/will');
const profile=mkdtempSync('/tmp/obl-blueprint-');
let c;
try{
 c=await chromium.launchPersistentContext(profile,{headless:true,executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',args:['--use-mock-keychain','--password-store=basic','--disable-background-networking','--disable-sync','--no-first-run'],viewport:{width:1280,height:800}});
 const p=c.pages()[0]||await c.newPage();p.setDefaultTimeout(3000);
 const errors=[];p.on('pageerror',e=>{console.log(e); errors.push(e.message)});
 await c.setOffline(true);
 await p.goto(pathToFileURL(resolve('index.html')).href);
 const counts=await p.evaluate(()=>({
   sections:document.querySelectorAll('section').length,
   inner:[...document.querySelectorAll('a[href^="#"]')].map(a=>a.hash.slice(1)).filter(h=>!document.getElementById(h)),
   blank:[...document.querySelectorAll('td')].filter(t=>!t.textContent.trim()).map(t=>t.parentElement.innerText.slice(0,80)),
   tables:document.querySelectorAll('table').length,
   unknown:[...new Set([...document.querySelectorAll('*')].filter(e=>e instanceof HTMLUnknownElement).map(e=>e.tagName))],
   decisions:[...document.querySelectorAll('#s12 table')].map(t=>t.rows.length-1),
   totalLinks:document.links.length,
   wide:document.body.scrollWidth,
   options:document.getElementById('unit').length
 }));
 console.log(counts);assert.deepEqual(counts.inner,[]);assert.equal(counts.options,124);
 assert.equal(counts.wide,1280);assert.deepEqual(counts.decisions,[8,7,5,9]);
 await p.click('.quick [href="#encounter"]');
 assert.equal(await p.innerText('#wire'),'Meet1 15 5 2 0 4 4 0 1 15 0');
 for(const [button,outcome] of [['priority','Reply accepted'],['contradiction','Contradiction refused'],['known','Reply accepted'],['cost','Reply accepted'],['sym','Tie left unresolved']]){
  await p.click('#'+button);assert.equal(await p.innerText('#decision'),outcome);
 }
 await p.click('#priority');await p.click('#again');assert.equal(await p.innerText('#wire'),'Meet1 10 5 2 1 4 2 2 4 2 0');
 assert.equal(await p.evaluate(()=>{
  let count=0;
  for(let s=1;s<16;s++)for(let a=0;a<9;a++)for(let b=0;b<9;b++)for(let m=0;m<5;m++){preset(s,a,b,m);count++}
  return count;
 }),6075);
 await p.click('.quick [href="#explore"]');
 assert.match(await p.innerText('#detail'),/Derivation\.obl/);
 for(const [v,n] of [['scoped',308],['partial',39],['none',60],['hermes',9]]){
  await p.selectOption('#state',v);assert.equal((await p.innerText('#found')).split(' of ')[1],String(n));
 }
 await p.click('#reset');await p.fill('#term','not_a_real_term_1721');assert.equal(await p.innerText('#found'),'No matches');
 await p.click('#reset');await p.click('#next');assert.equal(await p.innerText('#found'),'41–48 of 407');await p.click('#prev');
 await p.click('#rows button:first-child');assert.match(await p.innerText('#detail'),/#32 /);
 await p.click('#returnSample');assert.equal(await p.locator('#commands button').count(),5);assert.match(await p.innerText('#edgeInfo'),/refuted/);
 await p.click('#commands button:nth-child(2)');assert.match(await p.innerText('#edgeInfo'),/proved/);
 await p.click('#manySample');assert.equal(await p.locator('#conclusions button').count(),3);
 await p.click('#conclusions button:nth-child(2)');await p.click('#twoSample');let from=await p.inputValue('#unit');await p.click('#edgeInfo button');assert.notEqual(from,await p.inputValue('#unit'));
 console.log(await p.evaluate(()=>{
  let links=0,commands=0;
  for(const [h,u] of Object.entries(units)){
   trace(h);commands+=get('commands').children.length;
   for(const i of new Set(u.links.map(t=>t[0]))){trace(h,i);links+=get('conclusions').children.length}
  }
  return {commands,links}
 }));
 for(const width of [1000,820,390]){
  await p.setViewportSize({width,height:832});
  const measured=await p.evaluate(()=>[document.body.scrollWidth,document.querySelector('main').scrollWidth,document.querySelector('main').clientWidth]);
  console.log('width',width,...measured);assert.equal(measured[0],width)
 }
 assert.deepEqual(errors,[]);console.log('PASS reader actions and layout');
}finally{
 if(c)await c.close();
 rmSync(profile,{recursive:true,force:true});
}
