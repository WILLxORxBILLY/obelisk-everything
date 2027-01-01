"use strict";
const fs=require('fs'), lib=require('./app.js');
const data=JSON.parse(fs.readFileSync(0,'utf8'));
const out={commands:[],grid:[],meet:[]};
for(const [name,g] of Object.entries(data.g)){
 for(let n=0;n<4;n++)for(let mode of ['f','r']){
  let row=n.toString(2).padStart(2,'0'),q=lib.runGate(g,row,mode);
  let cases=[];
  for(let i=0;i<=q.op.length;i++)for(let k of ['skip','stale','flip']){
   const b=lib.alt(q,i,k);
   if(b)cases.push([i,k,Number(b.count),b.last.size]);
  }
  out.commands.push([name,row,mode,q.raw,q.output,q.path.stops,q.path.words,q.all.map(p=>[p.size,Number(lib.total(p))]),cases]);
 }
}
for(let n=0;n<128;n++){
 let z=lib.drawGrid(data,n);out.grid.push([z.count.toString(),z.sets]);
}
for(let x of [0,1])for(let y of [0,1])for(let z of [0,1]){
 let b=lib.meet(data,x,y,z);out.meet.push([Number(b.count),b.peak]);
}
process.stdout.write(JSON.stringify(out));
