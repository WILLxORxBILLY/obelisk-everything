const {chromium}=require('playwright'), assert=require('node:assert/strict'),{pathToFileURL}=require('url'),fs=require('fs'),path=require('path');
(async()=>{
 const br=await chromium.launch({channel:'chrome',headless:true});
 try{
  const t=await br.newPage(),errors=[];
  t.on('pageerror', e=>errors.push(e.message)); t.on('request',r=>{if(!r.url().startsWith('file:'))errors.push(r.url())});
  await t.goto(pathToFileURL(path.resolve('Index.html')).href);
  const text=s=>t.innerText(s), count=async()=>parseInt((await text('#count')).replaceAll(',',''));
  const check=async s=>{for (let width of [1260,810,600,385,320]){await t.setViewportSize({width,height:850});let w=await t.evaluate(()=>document.documentElement.scrollWidth);assert(w<=width,'overflow '+s+' '+w+' vs '+width)}};
  assert.deepEqual(errors,[]);console.log(await text('#summary'));assert.equal(await count(),603);await check('threads');
  await t.setViewportSize({width:1130,height:770});
  await t.selectOption('#lane','main');assert.equal(await count(),114);
  await t.selectOption('#lane','delegated');assert.equal(await count(),488);
  await t.selectOption('#lane','');assert.equal(await count(),603);
  for(const [group,n] of Object.entries({v2:85,v3:94,v5:129,v6:279,reference:16})){
   await t.selectOption('#group',group);assert.equal(await count(),n);
  }
  await t.click('#reset');await t.fill('#query','01a267c5');await t.fill('#line','L243');assert.equal(await count(),1);
  await t.click('#items button');assert.equal(await count(),1);assert.match(await text('#items'),/L243/);
  assert.equal(await t.getAttribute('#items a','href'),'codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca');
  await t.click('#reset');assert.equal(await count(),11733);await check('messages');
  await t.selectOption('#window','in_window');assert.equal(await count(),132);
  await t.selectOption('#window','prior_hash');assert.equal(await count(),12);
  await t.selectOption('#window','new_hash');assert.equal(await count(),120);
  await t.selectOption('#day','2026-12-12');assert.equal(await count(),120);
  await t.selectOption('#group','v2');assert.equal(await count(),0);
  await t.click('#reset');await t.fill('#query','01a26d7e-82b8');await t.fill('#line','380-418');await t.selectOption('#tag','formal');await t.selectOption('#role','final_answer');
  assert.match(await text('#items'),/L418/);
  await t.click('#tabs button:nth-child(3)');await check('lean');
  await t.fill('#query','signBlind');assert.equal(await count(),1);
  assert.equal(await t.getAttribute('#items a','href'),'input/Quotient/RegisterCuts.lean');
  await t.click('#reset');assert.equal(await count(),(await t.evaluate(()=>L.length)));
  await t.click('#next');assert.match(await text('#where'),/31–60/);await t.click('#prev');assert.match(await text('#where'),/1–30/);
  await t.fill('#query','nonsensicalName12345');assert.equal(await count(),0);
  await t.click('#tabs button:last-child');
  assert.equal(await count(),20907);await check('formulas');
  for(const [g,n] of Object.entries({v2:1818,v3:9417,v5:2633,v6:7039})){
   await t.selectOption('#group',g);assert.equal(await count(),n);
  }
  await t.click('#reset');await t.selectOption('#atom','simple_atom');assert.equal(await count(),5293);
  await t.selectOption('#atom','compound');assert.equal(await count(),15614);
  await t.click('#reset');await t.selectOption('#notation','inline');assert.equal(await count(),16668);
  await t.click('#reset');await t.selectOption('#role','user');assert.equal(await count(),747);
  await t.click('#reset');await t.selectOption('#group','v6');await t.fill('#query','01a26d68-e982');
  await t.fill('#line','L411');await t.fill('#expression','\\sqrt 2 / 8');await t.selectOption('#match','exact');
  assert.equal(await count(),1);assert.equal(await t.innerText('#items code'),'\\sqrt2/8');
  assert.equal(await t.getAttribute('#items a','href'),'codex://threads/01a26d68-e982-7f63-8f1c-ea5579926faf');
  assert.match(await text('#items'),/L411/);assert.match(await text('#items'),/2026-12-12 21:47:27/);
  await t.click('#reset');await t.fill('#expression','<');assert.equal(await count(),498);
  assert.equal(await t.locator('#items code *').count(),0);await check('formula content');
  await t.evaluate(()=>{F[0][6]='</script><img src=x onerror=alert(1)>';choose(3)});
  assert.equal(await t.locator('#items code').first().innerText(),'</script><img src=x onerror=alert(1)>');
  assert.equal(await t.locator('img').count(),0);
  assert.deepEqual(errors,[]);console.log('PASS. Four tabs, formula counts, character escaping, exact TeX filtering, filters, reference counts, joins, links, pagination, empty results, no remote requests and no overflow down to 320px.');
 }finally{await br.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
