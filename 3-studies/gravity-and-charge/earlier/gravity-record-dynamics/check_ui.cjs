const {chromium}=require('playwright'), assert=require('node:assert/strict'),{pathToFileURL}=require('node:url'), path=require('node:path'), fs=require('node:fs')
async function check(){
const browser=await chromium.launch({headless:true,executablePath:process.env.CHROME_PATH||undefined});
try{
const page=await browser.newPage();let errors=[];
page.on('pageerror',e=>errors.push(e.message));
for(const width of [1120,390]){
await page.setViewportSize({width,height:900});
await page.goto(pathToFileURL(path.join(process.cwd(),'charge.html')).href)
const value=id=>page.locator('#'+id).textContent(), click=id=>page.locator('#'+id).click();
assert.equal(await value('field'),'0.010000')
assert.equal(await value('tide'),'0.001850')
assert.equal(await value('metric'),'0.805000')
assert.equal(await page.evaluate(()=>document.documentElement.scrollWidth),width);
fs.mkdirSync('tmp',{recursive:true})
await page.screenshot({path:'tmp/ui'+width+'.png',fullPage:true})
await click('reverse')
assert.equal(await value('field'),'−0.010000')
assert.equal(await value('tide'),'0.001850')
assert.equal(await value('kmax'),'0.6412')
await click('twice')
assert.equal(await value('kmax'),'2.5648')
assert.equal(await value('power'),'4.000 ×')
assert.equal(await value('fixed'),'0.001850')
await click('neutral')
assert.equal(await value('field'),'0.000000')
assert.equal(await value('tide'),'0.002000')
await page.getByText('Before',{exact:true}).click()
assert.equal(await value('tide'),'0.000000')
await click('neutral')
await page.getByText('Halfway',{exact:true}).click()
assert.equal(await value('field'),'0.005000')
await page.locator('#radius').fill('20')
assert.equal(await value('field'),'0.001250')
assert.deepEqual(errors,[])
console.log(width,'passed charge reversal, exposure, neutral, pre-pulse, halfway, radius and overflow checks')
}
}finally{await browser.close()}
}
check().catch(e=>{console.error(e);process.exitCode=1})
