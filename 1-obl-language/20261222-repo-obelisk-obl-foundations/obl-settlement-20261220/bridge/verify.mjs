// Independent scanner of this exact corpus. No third-party packages or evaluation of source strings.
import {readFileSync as read,writeFileSync} from 'node:fs';
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';
import {fileURLToPath} from 'node:url';
process.chdir(fileURLToPath(new URL('.',import.meta.url)));
const M='../../house-29203/network/meaning/';
const hash=b=>createHash('sha256').update(b).digest('hex');
const obj=f=>JSON.parse(read(f));
const registry=obj(M+'registry.json'),source=obj('links.json'),checked=obj('checked.json');
assert.equal(hash(read(M+'registry.json')),source.registry);
for(const [file,h] of Object.entries(checked.files))assert.equal(hash(read(file)),h);
const mods=new Map(),names=new Map(),stats={};
for(const mod of [checked.lib,...checked.banks]){
 const b=read(mod.module+'.lean');
 assert.equal(hash(b),mod.file_hash);
 mods.set(mod.module,b.toString().split('\n'));
 for(const [s,v] of Object.entries(mod.axioms))names.set(s,v);
}
function count(k){stats[k]=(stats[k]||0)+1}
const literal=x=>x<1000n?String(x):'0x'+x.toString(16);
function split(s){
 let d=0,t=[],start=0;
 for(let i=0;i<s.length;i++){
  if('(['.includes(s[i]))d++;
  if(')]'.includes(s[i]))d--;
  if(!d&&s[i]===','){t.push(s.slice(start,i));start=i+1}
 }
 assert.equal(d,0);if(start<s.length)t.push(s.slice(start));return t;
}
const list=s=>{assert(s.startsWith('[')&&s.endsWith(']'));return split(s.slice(1,-1))};
const call=s=>{const m=s.match(/^(\w+)\((.*)\)$/);assert(m,s);return [m[1],split(m[2])]};
function packed(values){
 const width=Math.max(...values).toString(2).length;
 return Array.from({length:width},(_,k)=>values.reduceRight((z,x)=>z*2n+BigInt((x>>k)&1),0n));
}
function check(p,lines,buf,doCount=true){
 const give=k=>{if(doCount)count(k)};
 assert.equal(hash(buf),p.digest);
 const m=registry.programs[p.path];
 assert.equal(m.sha256,p.digest);assert.equal(m.receipt,p.receipt);assert.equal(m.judgments,p.judgments.length);
 assert.equal(p.n>0,true);
 const scope='S'+p.digest;
 let ptr=lines.indexOf('namespace '+scope);
 assert(ptr>0);
 let env=new Map(),rows=new Map(),vectors=new Map(),points=new Map(),D=[],total=0,number=0,marker=0;
 const metric=(a,b)=>a.reduce((z,v,i)=>v?z^b.reduce((v,w,j)=>v^(w&D[i][j]),0):z,0);
 function column(s){
  if(env.has(s))return env.get(s);
  if(s.startsWith('[')){
   const xs=list(s);
   if(xs.every(x=>/^\d+$/.test(x))){
    assert.equal(xs.length,total);
    assert(xs.every(x=>+x>=0&&+x<2**30&&Number.isInteger(+x)));
    return packed(xs.map(Number)).map(v=>({expr:literal(v),v}));
   }
   return xs.flatMap(column);
  }
  const [op,[a,b,...extra]]=call(s);assert.equal(extra.length,0);
  if(op==='compare'){
   const values=rows.get(b).map(x=>typeof x==='string'?Number(x.includes(a)):metric(vectors.get(a),x));
   return packed(values).map(v=>({expr:literal(v),v}));
  }
  assert(['other','change'].includes(op));
  let l=column(a),r=column(b);assert.equal(l.length,1);assert.equal(r.length,1);
  const u=l[0],v=r[0],xor=op==='other';
  return [{expr:'('+u.expr+(xor?' ^^^ ':' &&& ')+v.expr+')',v:xor?u.v^v.v:u.v&v.v}];
 }
 function vector(s){
  if(vectors.has(s))return vectors.get(s);
  const [op,x]=call(s);assert(['turn','other'].includes(op));
  let [a,b]=x.map(vector);return b.map((v,i)=>v^(a[i]&(op==='other'?1:metric(a,b))));
 }
 const terms=t=>'['+t.map(x=>x.expr).join(',')+']';
 const rawLines=buf.toString().split('\n');
 for(let i=0;i<rawLines.length;i++){
  const line=rawLines[i],ln=i+1;
  let s=line.split('#')[0].trim().replace(/\s+/g,'');
  if(!s||s==='}')continue;
  if(s.startsWith('model')){marker++;s=s.slice(s.indexOf('{')+1).replace(/\}$/,'');if(!s)continue;}
  if(s.startsWith('case[')){total=list(s.slice(4)).length;continue}
  if(s.startsWith('port[')){
   const vs=list(s.slice(4)).map(v=>v.split('=')[0]);
   vs.forEach((k,i)=>vectors.set(k,vs.map((_,j)=>+(j===i))));continue;
  }
  if(s.startsWith('compare=')){D=JSON.parse(s.slice(8));continue}
  if(s.startsWith('compare(')){assert.equal(p.path,'transfer/RefusedPath.obl');continue}
  if(/^(prove|refute)/.test(s)){
   const mode=s.startsWith('prove')?'prove':'refute';
   const [op,args]=call(s.slice(mode.length));
   const j=p.judgments[number],expect=String(mode==='prove'),dom=literal((1n<<BigInt(total))-1n);
   assert.equal(j.idx,number);assert.equal(j.line,ln);assert.equal(j.source,line.trim());assert.equal(j.sourceHash,hash(line));
   assert.equal(j.mode,mode);assert.equal(j.op,op);assert.equal(j.declaration,scope+'.j'+number);
   assert(names.has(j.declaration));assert.equal(names.get(j.declaration),'propext');
   let g;
   if(op==='covers'||op==='derive'){
    assert.equal(args.length,2);g=(op==='covers'?'covers':'derives')+' '+dom+' '+terms(column(args[0]))+' '+terms(column(args[1]));
   }else if(op==='force'){
    assert.equal(args.length,4);
    const r=column(args[0]),t=column(args[2]);assert.equal(t.length,1);
    const want={'0':1,'1':2,'"free"':3,'"infeasible"':0}[args[3]];
    assert.notEqual(want,undefined);
    g='(force '+dom+' '+terms(r)+' '+args[1]+' '+t[0].expr+' == '+want+')';
   }else if(op==='build'){
    assert.equal(args.length,3);assert(['0','1'].includes(args[2]));
    let x=column(args[0]);assert.deepEqual(x.map(z=>z.v),[12n,10n]);assert.equal(total,4);
    g='build2 '+x[0].expr+' '+x[1].expr+' '+terms(column(args[1]))+' '+args[2];
   }else{
    assert.equal(op,'reuse');assert.equal(args.length,3);
    const paths=rows.get(args[0]),vs=column(args[1]),key=paths.map((_,ix)=>vs.map(({v})=>Number((v>>BigInt(ix))&1n)).join(''));
    const cls=Array.from(new Set(key)),post=[];
    for(let a of list(args[2])){
     const [kind,[operand]]=call(a);assert.equal(kind,'compose');const e=points.get(operand);
     let v=paths.map(([left,right])=>{
      if(right!==e[0]||left===e[1])return 0;
      const target=paths.indexOf(left+e[1]);assert(target>=0);
      return 1+cls.indexOf(key[target]);
     });post.push(...packed(v).map(literal));
    }
    g='reusable '+dom+' '+terms(vs)+' ['+post.join(',')+']';
   }
   assert.equal(j.goal,g+' = '+expect);
   assert.equal(j.leanLine,ptr+2);
   assert.equal(lines[++ptr],'theorem j'+number+' : '+j.goal+' := by decide +kernel');
   number++;give(op);continue;
  }
  let [lhs,rhs]=s.split('=');
  assert(rhs);
  if(lhs.startsWith('read')){
   const fields=column(rhs).map(({expr,v},k)=>{
    const id='v'+ln+'_'+k;
    assert.equal(lines[++ptr],'def '+id+' : Nat := '+expr);
    give('planes');return {expr:id,v};
   });
   env.set(lhs.slice(4),fields);
  }else if(lhs.startsWith('case')){
   let xs=list(rhs).map(x=>points.get(x)??vector(x));
   rows.set(lhs.slice(4),xs);total=xs.length;
  }else if(lhs.startsWith('line')){
   const [op,args]=call(rhs);assert.equal(op,'line');points.set(lhs.slice(4),args.join(''));
  }else if(rhs.startsWith('force('))give('nonjudgment force assignments');
  else vectors.set(lhs,vector(rhs));
 }
 assert.equal(marker,1);assert.equal(number,m.judgments);assert.equal(total,p.n);assert.equal(lines[++ptr],'end '+scope);
 give('sources');
}
for(const p of source.programs)check(p,mods.get(p.module),read(M+p.path));
assert.deepEqual(source.programs.map(p=>p.path).sort(),Object.keys(registry.programs).sort());
const p=source.programs.find(u=>u.path==='words/Derivation.obl'),body=read(M+p.path),mod=mods.get(p.module);
const mutations={polarity:[0,' = true',' = false'],argument:[1,'v8_0','v5_0'],budget:[4,'] 0 =','] 1 ='],identity:[2,'theorem j2','theorem j1']};
for(let [kind,[i,from,to]] of Object.entries(mutations)){
 const copy=[...mod],n=p.judgments[i].leanLine-1;
 copy[n]=copy[n].replace(from,to);assert.notEqual(copy[n],mod[n]);
 assert.throws(()=>check(p,copy,body,false));count('rejected '+kind);
}
assert.throws(()=>check(p,mod,Buffer.concat([body,Buffer.from(' ')]),false));count('rejected byte drift');
console.log(stats);writeFileSync('second-check.json',JSON.stringify({stats,verifier:hash(read('verify.mjs')),checks:hash(read('checked.json'))},null,2)+'\n');

