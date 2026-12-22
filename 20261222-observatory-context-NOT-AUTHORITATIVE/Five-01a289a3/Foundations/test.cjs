const {chromium}=require(process.env.HOME+'/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules/playwright'),assert=require('node:assert/strict')
;(async()=>{const profile=require('fs').mkdtempSync('/tmp/obelisk-private-');let browser=await chromium.launchPersistentContext(profile,{channel:'chrome',headless:true,args:['--use-mock-keychain','--password-store=basic']})
try{for(let width of [1280,390]){
 let p=await browser.newPage(),err=[];await p.setViewportSize({width,height:870})
 p.on('pageerror',e=>err.push(e.message))
 await p.goto('file://'+process.cwd()+'/Book.html')
 let res=await p.evaluate(()=>{
 let out={}
 for(let k in D.docs){
  book(k)
  let bad=[...document.querySelectorAll('.katex-error')].map(e=>e.innerText.slice(0,125))
  out[k]=[page.innerText.length,document.querySelectorAll('.katex').length,document.documentElement.scrollWidth,bad.length,bad.slice(0,10)]
 }
 go(); return out
 })
 console.log(width,JSON.stringify(res))
 await p.screenshot({path:'layout-'+width+'.png'})
 for(let [k,n] of Object.entries({J:65,O:60,C:34,B:14,P:36,X:38})){
  await p.locator('header a[href="#turns"]').click()
  await p.locator('#thread').selectOption(k);assert.equal(await p.locator('#items>a').count(),n)
  let id=k+String(n).padStart(3,'0')
  await p.locator('#items>a').last().click();await p.waitForSelector('.source')
  assert(await p.evaluate(x=>location.hash.includes(x)&&document.documentElement.scrollWidth<=innerWidth+2,id))
 }
 await p.locator('header a[href="#decls"]').click();await p.locator('#find').fill('sixty_necessary')
 await p.locator('#items a').first().click();await p.waitForSelector('#line')
 assert((await p.locator('#line').innerText()).includes('sixty_necessary'))
 await p.locator('header a[href="#library"]').click();await p.locator('#find').fill('J001');assert(await p.locator('#items>a').count())
 assert.deepEqual(err,[]);console.log(width,'passed');await p.close()
}}finally{await browser.close();require('fs').rmSync(profile,{recursive:true,force:true})}})().catch(e=>{console.error(e);process.exit(1)})
