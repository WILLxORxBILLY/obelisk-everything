const {chromium}=require('playwright');
const path=require('path'), {pathToFileURL}=require('url');
const file=pathToFileURL(path.resolve(__dirname,'..','Sourcebook.html')).href;
const eq=require('assert/strict');
(async()=>{
const b=await chromium.launch({headless:true,channel:'chrome'});
try{
const ctx=await b.newContext({viewport:{width:1490,height:950},offline:true});
const p=await ctx.newPage(),errors=[],requests=[];
p.on('request',r=>{if(r.url()!==file)requests.push(r.url())});
p.on('pageerror',e=>{errors.push(e.message);console.log('ERR',e.message)});
p.on('console',m=>{if(m.type()==='error')console.log('console',m.text())});
const settled=async()=>p.waitForFunction(()=>document.querySelector('#progress')?.innerText.endsWith(' rows'),null,{timeout:16000});
await p.goto(file);await settled();console.log('Open',await p.locator('#progress').innerText(),await p.locator('#article h2').innerText());
console.log('MathML',await p.locator('math').count());eq.ok(await p.evaluate(()=>!!window.katex));eq.equal(await p.locator('.card').count(),32);
await p.locator('#next').click();await p.waitForSelector('.card[aria-current]');console.log('Next',await p.locator('#range').innerText());await p.locator('#prev').click();
let t=Date.now();await p.locator('#q').fill('"the dualities emerge"');await p.waitForTimeout(350);await settled();console.log('Query',Date.now()-t,await p.locator('#progress').innerText(),await p.locator('#article h2').innerText());eq.ok(await p.locator('.card').count()>0);
await p.locator('[data-name=questions]').click();await settled();eq.ok(await p.locator('#article').innerText().then(t=>t.includes('01a267c5')));console.log('Questions',await p.locator('#progress').innerText());
await p.getByRole('button',{name:'This turn'}).click();await settled();console.log('turn',await p.locator('#progress').innerText());
await p.locator('#examples button').first().click();await settled();
for(const [id,term] of [['later_commits','MemoryBisectorEdge'],['later_wall','bisector_regular_of_le'],['bm_reports','BM-019'],['bm_math','BM-002'],['bm_members','CHECKPOINT'],['bm_claims','lemma'],['progress','Petersen'],['inherited','otherness'],['formulas','lambda'],['wall','isCell_nonempty'],['register','Petersen'],['lean','chiB'],['artifacts','Obelisk-Exchange'],['messages','01a267ee'],['tools','01a267ee'],['outside','Causal-Boundary-Rigidity-Foundations.docx'],['outside_links','petersen-certificate'],['outside_members','rigidity.md'],['outside_math','boundary-composition-theorems']]){
 await p.locator('[data-name='+id+']').click();await settled();await p.locator('#q').fill(term);await p.waitForTimeout(280);await settled();console.log(id,await p.locator('#progress').innerText(),await p.locator('#article h2').innerText());eq.ok(await p.locator('.card').count()>0);await p.locator('#examples button').first().click();await settled()
}
await p.locator('[data-name=inherited]').click();await settled();eq.equal(await p.locator('#progress').innerText(),'264 rows');
await p.locator('#article').getByRole('button',{name:'Same text'}).click();await settled();await p.waitForFunction(()=>!!document.querySelector('#article section .body')&&document.querySelector('#article section .body').innerText!=='Reading…');
console.log('Copies',await p.locator('#progress').innerText());eq.ok((await p.locator('#article section .body').innerText())!=='Location only');
await p.locator('#examples button').first().click();await settled();
await p.locator('[data-name=progress]').click();await settled();eq.equal(await p.locator('#progress').innerText(),'1,913 rows');
await p.locator('#article').getByRole('button',{name:'Same text'}).click();await settled();await p.waitForFunction(()=>!!document.querySelector('#article section .body')&&document.querySelector('#article section .body').innerText!=='Reading…');
eq.ok((await p.locator('#article section .body').innerText()).length>20);
await p.locator('#examples button').first().click();await settled();
await p.locator('[data-name=outside]').click();await settled();await p.locator('#q').fill('Causal-Boundary-Rigidity-Foundations.docx');await p.waitForTimeout(250);await settled();await p.locator('#article').getByRole('button',{name:'Linked formulas'}).click();await settled();eq.equal(await p.locator('#progress').innerText(),'83 rows');await p.locator('#examples button').first().click();await settled();
await p.locator('[data-name=answers]').click();await settled();await p.setViewportSize({width:390,height:844});await p.locator('.card').first().click();await p.waitForSelector('#article h2');await p.locator('#back').click();await p.waitForSelector('.card');await p.locator('#guide').click();await p.waitForSelector('dialog[open]');await p.locator('#close').click();console.log('Render errors',errors,'other requests',requests);
eq.deepStrictEqual(errors,[]);eq.deepStrictEqual(requests,[]);console.log('PASS');
}finally{await b.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
