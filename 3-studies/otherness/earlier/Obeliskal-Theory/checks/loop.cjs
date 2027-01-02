const {chromium}=require('playwright'),fs=require('fs'),path=require('path'),assert=require('node:assert/strict');
(async()=>{
process.chdir(path.resolve(__dirname,'..'));
const br=await chromium.launch({channel:'chrome',headless:true}),p=await br.newPage({viewport:{width:1420,height:920}}),errors=[];
p.on('pageerror',e=>errors.push(e.message));
try{await p.goto('file://'+process.cwd()+'/Loop.html');
let state=()=>p.locator('#state').textContent({timeout:3000});console.log(await state(),errors);
assert.match(await state(),/dimension 2/);
if(process.env.PLATE_PREVIEW)await p.screenshot({path:process.env.PLATE_PREVIEW+'/Loop.png'});
await p.pdf({path:'plates/Loop.pdf',printBackground:true,width:'900px',height:'630px'});let svg=await p.evaluate(()=>blob().text());assert.ok(svg.includes('width="8192"')&&!svg.includes('NaN'));
fs.writeFileSync('plates/vector/Loop.svg',svg);
let down=p.waitForEvent('download');await p.locator('#png').click();let d=await down;await d.saveAs('plates/8K/Loop.png');let h=fs.readFileSync('plates/8K/Loop.png');assert.equal(h.readUInt32BE(16),8192);assert.equal(h.readUInt32BE(20),5734);
await p.locator('#flip').click();assert.equal(await p.locator('#s').inputValue(),'-45');
await p.locator('#impossible').click();assert.match(await state(),/Impossible/);
await p.locator('#all').click();assert.match(await state(),/dimension 3/);
await p.locator('#fair').click();await p.locator('#p1').press('ArrowLeft');await p.locator('#snap').click();assert.match(await state(),/dimension 2/);
console.log(await p.evaluate(()=>{let n=0;for(let i=1;i<=99;i+=7)for(let j=1;j<=99;j+=9)for(let k=1;k<=99;k+=11){
 const a=sqrt(i/100),b=sqrt(j/100),c=sqrt(k/100),m=model(i/100,j/100,k/100);
 for(let t=-180;t<=180;t+=10){
 let x=c*cos(rad*t),y=c*sin(rad*t),r=(1-a*a)*(1-c*c)-((b-a*x)**2+a*a*y*y);
 if(Math.abs(m.det(t*rad)-r)>1e-12||Math.abs(m.det(t*rad)-m.det(-t*rad))>1e-12)throw Error('minor mismatch');
 n++}
 if(m.edge!==null&&Math.abs(m.det(m.edge))>1e-10)throw Error('boundary');
}return n+' checks against the 2 by 2 Schur complement and phase reversal.'}));
for(let w of [1420,850,820,390,320]){await p.setViewportSize({width:w,height:940});assert.ok(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth))}
assert.deepEqual(errors,[]);console.log('PASS')}finally{await br.close()}
})().catch(e=>{console.error(e);process.exit(1)})
