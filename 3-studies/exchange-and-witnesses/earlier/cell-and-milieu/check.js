'use strict';
const assert = require('node:assert/strict');
const fs = require('node:fs');
const vm = require('node:vm');
const {cs,sn,light,push,imagine,scene,slotRows,classes} = require('./turn.js');
let maxResidual = 0, calls = 0, worlds=0, comparisons=0, rasterPairs=0, sweeps=0;
function close(x,y){
  calls++;
  const r = Math.abs(x-y);
  maxResidual = Math.max(maxResidual,r);
  assert.ok(r<1e-11, x+' != '+y);
}
for(const n of [3,4,5,13,60,360]){
  for(let t=0;t<360;t+=7)for(let d=0;d<360;d+=9){
    let x=0,y=0,total=0,squares=0;
    for(let j=0;j<n;j++){
      const h=j*360/n, p=light(h-d,t)-1;
      x+=2*p*cs(h)/n; y+=2*p*sn(h)/n;
      total+=light(h,t)/n; squares+=p*p/n;
    }
    const drift=push(t,d);
    close(x,cs(drift.direction));close(y,sn(drift.direction));
    close(x*cs(t)+y*sn(t),drift.projection);
    close(total,1);close(squares,.5);sweeps++;
  }
}
for(let b=5;b<=175;b++)for(let u=-180;u<=180;u++){
  const upper=scene(b,u,true),lower=scene(-b,u,true);
  close(upper.present,lower.present);
  assert.equal(upper.bit,1); assert.equal(lower.bit,-1);
  close(upper.truth-lower.truth,2*sn(b)*sn(u));
  for(const s of [b,-b]){
    const a=scene(s,u,true),z=scene(s,u,false);
    close(a.prediction,a.truth);
    close(Math.abs(z.prediction-z.truth),Math.abs(sn(b)*sn(u)));
    if(u>0 && u<180){
      assert.equal(Math.sign(light(u,s)-light(-u,s)),a.bit); comparisons++;
    }
    const v=37;
    const pair=imagine(...imagine(cs(s),sn(s),u),v);
    close(pair[0],cs(s-u-v)); close(pair[1],sn(s-u-v));worlds++;
  }
}
for(const n of [2,4,6,8,10,16,32,64,128,256]){
  const rows=slotRows(n);
  assert.equal(classes(rows,'lateQ'),n);assert.equal(classes(rows,'early'),2);
  assert.equal(classes(rows,'total'),1);
  for(const [i,r] of rows.entries()){
    assert.equal(r[0],0);assert.equal(r.reduce((a,b)=>a+b),n);
    for(let j=i+1;j<n;j++){
      assert.equal(r[i+1],1);assert.equal(rows[j][i+1],0);rasterPairs++;
    }
  }
}
// Execute the actual embedded script with minimal element objects, no browser required.
const article=fs.readFileSync(__dirname+'/The-turn.html','utf8');
const script=article.match(/<script>([\s\S]+)<\/script>/)[1];
assert.equal(script,fs.readFileSync(__dirname+'/turn.js','utf8'));
const elements={};
for(const m of article.matchAll(/<[^>]+ id="([^"]+)"[^>]*>/g)){
  elements[m[1]]={value:m[0].match(/ value="([^"]+)"/)?.[1]??'',style:{},setAttribute(k,v){this[k]=v;}};
}
const doc={getElementById(id){assert.ok(elements[id],id);return elements[id];}};
let callback;
vm.runInNewContext(script,{document:doc,requestAnimationFrame(f){callback=f;return 1;},cancelAnimationFrame(){callback=null;}});
const click=id=>elements[id].onclick(), read=id=>elements[id].textContent;
const change=(id,v)=>{elements[id].value=v;elements[id].oninput();};
assert.equal(read('fa'),'1.866');assert.equal(read('fb'),'0.134');
click('forget');assert.equal(read('fa'),'1.000');assert.equal(read('fb'),'1.000');
click('blind');assert.equal(read('fa'),'0.500');assert.equal(read('ta'),'0.500');
change('turn',90);click('other');click('keep');assert.equal(read('fa'),'0.134');
click('half');assert.equal(read('proj'),'−1.00');click('quarter');assert.equal(read('proj'),'0.00');
click('play');callback(0);callback(100);assert.equal(elements.axis.transform,'rotate(-6)');click('play');
change('count',4);assert.equal(read('bits'),4);change('ask',30);assert.equal(read('askOut'),30);
click('early');assert.equal(read('bits'),1);click('total');assert.equal(read('bits'),0);
console.log(JSON.stringify({sweeps,worlds,symmetricChoices:comparisons,rasterPairs,checksWithinTolerance:calls,maxResidual,embeddedControls:"pass"},null,2));
