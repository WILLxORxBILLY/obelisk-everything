// Independent finite model. Comparison and role labels are separate inputs.
'use strict';
const ensure=(p,m)=>{if(!p)throw Error(m)};
const names=Array.from({length:63},(_,i)=>i+1),axes=[1,2,4,8,16,32];
const pairs=axes.flatMap((x,i)=>axes.slice(i+1).map(y=>[x,y]));
const canonical=pairs.map(([x,y])=>+(y===x*2&&!!(x&21))).reduce((v,k,i)=>v|(k<<i),0);
function parity(x){let r=0;for(;x;x>>=1)r^=x&1;return r}
const guard=x=>ensure(Number.isInteger(x)&&x>0&&x<=63,'Use a named value in 1…63.');
function buildLaw(law,chart){
 ensure(Number.isInteger(law)&&law>=0&&law<32768&&Number.isInteger(chart)&&chart>=0&&chart<64,'Expected 15 comparison bits and six role bits.');
 const rows=[0],roles=[0];
 for(const x of names){
  let row=0,q=parity(x&chart);
  for(let i=0;i<15;i++)if((law>>i)&1){
   const [a,b]=pairs[i];
   if(x&a)row^=b;
   if(x&b)row^=a;
   if((x&a)&&(x&b))q^=1;
  }
  rows.push(row);roles.push(q);
 }
 ensure(new Set(rows).size===64,'This law has a nonzero radical. Retain the previous installation.');
 const X=names.filter(x=>!roles[x]),Y=names.filter(x=>roles[x]);
 ensure(X.length===35,'This law is nondegenerate but the chart has the minus sign. A plus chart needs 35 fresh names.');
 const B=(x,y)=>parity(rows[x]&y),Q=x=>roles[x];
 const maker=(z,role)=>(role?Y:X).filter(x=>B(x,z));
 return {law,chart,rows,X,Y,B,Q,maker}
}
function scalarChart(word){
 const B=(x,y)=>parity((((x&21)<<1)|((x&42)>>1))&y);
 const Q=x=>parity((x&(x>>1))&21);
 return [pairs.reduce((v,[x,y],i)=>v|(B(word(x),word(y))<<i),0),
         axes.reduce((v,x,i)=>v|(Q(word(x))<<i),0)]
}
// Enumerate the shear orbit left by one authenticated complete star.
function stars(A,z,w){
 const Q=A.Q,B=A.B;
 ensure(Q(z)&&Q(w),'A star needs a marked output.');
 const extensions=new Map(),test=A.maker(w,0);
 for(let h=0;h<64;h++){
  if(parity(h&z))continue;
  const q=x=>Q(x)^((1^B(z,x))&parity(h&x));
  const chart=axes.reduce((s,x,i)=>s|(q(x)<<i),0);
  const law=pairs.reduce((s,[x,y],i)=>s|((q(x)^q(y)^q(x^y))<<i),0);
  extensions.set(law,{law,chart,ok:q(w)===1&&test.every(x=>q(x)===0)})
 }
 return [...extensions.values()];
}
const C=[0n,20n],prefix=[0n,0n];
for(let n=2;n<=5;n++){
 let v=0n;for(let i=1;i<n;i++)v+=12n*C[i]*C[n-i];
 C.push(v)
}
for(let i=1;i<=5;i++)prefix.push(prefix[i]+C[i]);
const per=prefix[6],total=36n+28n*per;
function unpack(A,c){
 ensure(c>=0n&&c<1n<<45n,'Outside a 45-bit rail bank.');
 ensure(c<total,'Padding is outside the typed population.');
 ensure(c!==0n,'Zero is the reserved blank. Open and Split refuse it.');
 if(c<=35n)return {c,n:0,z:A.X[Number(c)-1],r:0n};
 const v=c-36n,d=v%per,z=A.Y[Number(v/per)];
 let n=1;while(d>=prefix[n+1])n++;
 return {c,n,z,r:d-prefix[n]};
}
function pack(A,z,n,r){
 if(!n){
  guard(z);ensure(!A.Q(z),'A marked name cannot be loaded as a fresh leaf.');
  return BigInt(A.X.indexOf(z)+1)
 }
 ensure(A.Q(z)&&r>=0n&&r<C[n],'Marked digit is out of range.');
 return 36n+BigInt(A.Y.indexOf(z))*per+prefix[n]+r;
}
function join(A,c,d){
 const a=unpack(A,c),b=unpack(A,d);
 ensure(!!a.n===!!b.n,'Fresh and marked children cannot be mixed.');
 ensure(A.B(a.z,b.z),'The supplied roots are silent. No positive production.');
 const z=a.z^b.z,n=a.n+b.n||1;
 ensure(n<=5,'More than five sibling pairs.');
 const j=BigInt(A.maker(z,a.n).indexOf(a.z));
 if(n===1)return pack(A,z,1,j);
 let d0=0n;for(let i=1;i<a.n;i++)d0+=12n*C[i]*C[n-i];
 return pack(A,z,n,d0+(j*C[a.n]+a.r)*C[b.n]+b.r)
}
function split(A,c){
 const {n,z,r}=unpack(A,c);
 ensure(n,'A leaf has no children.');
 if(n===1){
  const x=A.maker(z,0)[Number(r)];
  return [pack(A,x,0,0n),pack(A,z^x,0,0n)]
 }
 let i=1,k=r;
 while(k>=12n*C[i]*C[n-i]){k-=12n*C[i]*C[n-i];i++}
 const x=A.maker(z,1)[Number(k/(C[i]*C[n-i]))];
 return [pack(A,x,i,(k/C[n-i])%C[i]),pack(A,z^x,n-i,k%C[n-i])]
}
function unzip192(w){
 return [0,1].map(j=>Array.from({length:32},(_,i)=>i<16?w[2*i+j]:0))
}
function zip192(l,r){
 ensure(l.slice(16).every(x=>!x)&&r.slice(16).every(x=>!x),'Child exceeds the low half.');
 return Array.from({length:32},(_,i)=>(i%2?r:l)[i>>1])
}
function recover(A,c){
 const p=unpack(A,c);
 if(!p.n)return {...p,word:String(p.z),wide:[p.z,...Array(31).fill(0)]};
 const [x,y]=split(A,c),l=recover(A,x),r=recover(A,y),wide=zip192(l.wide,r.wide);
 ensure(join(A,x,y)===c,'Rejoin failed.');
 const [u,v]=unzip192(wide);
 ensure(String(u)===String(l.wide)&&String(v)===String(r.wide),'Interleaving inversion failed.');
 return {...p,l,b:r,word:'('+l.word+' '+r.word+')',wide}
}
function parseTree(A,s){
 const seq=s.match(/\d+|[^\s]/g)||[];
 ensure(seq.length<=32,'Use up to ten fresh leaves.');
 let pos=0;
 function parse(){
  const t=seq[pos++];
  if(t==='('){
   const a=parse(),b=parse();
   ensure(seq[pos++]===')','Parentheses must enclose exactly two children.');
   return join(A,a,b)
  }
  ensure(/^\d+$/.test(t||''),'Use a name or a parenthesized pair.');
  return pack(A,Number(t),0,0n)
 }
 const p=parse();ensure(pos===seq.length,'Enclose every branch in parentheses.');return p
}
// Extend the specimen by e=64 and f=128. Make the supplied Q the base chart.
function move(A,z,a){
 guard(z);guard(a);
 const lift=x=>x|((1^A.Q(x))<<6);
 const hit=(x,y)=>A.B(x&63,y&63)^(((x>>6)&1)&(y>>7))^((x>>7)&((y>>6)&1));
 const actor=lift(a),step=x=>hit(actor,x)?x^actor:x;
 let p=lift(z),reader=128;
 function record(label){return {label,p,reader,z:p&63,d:reader&63,t:(reader>>6)&1,q:1^hit(p,reader)}}
 const rows=[record('Prepared')];
 p=step(p);rows.push(record('Turn payload'));
 reader=step(reader);rows.push(record('Turn reader'));
 reader=step(reader);rows.push(record('Undo reader'));
 p=step(p);rows.push(record('Undo payload'));
 ensure(p===lift(z)&&reader===128&&rows[0].q===rows[2].q,'Failed to restore the two recipients.');
 return rows
}
// One common installation. 1…63 are literal names with tag vectors.
// e,f denote bit values 64,128. The coordinate plane is orthogonal to both.
function install(A){
 const tag=x=>x|((1^A.Q(x))<<6);
 const e=names.slice(0,7).reduce((v,x)=>v^tag(x),0),f=128;
 const hit=(x,y)=>A.B(x&63,y&63)^(((x>>6)&1)&(y>>7))^((x>>7)&((y>>6)&1));
 const turn=(a,b)=>hit(a,b)?a^b:b;
 ensure(e===64,'The common tag bank failed to produce e.');
 const law=pairs.reduce((v,[x,y],i)=>{
   const slot=turn(tag(x),tag(y))^turn(tag(x)^e,tag(y));
   ensure(slot===0||slot===e,'The specimen failed to cancel.');
   return v|((slot/e)<<i)
 },0);
 const chart=axes.reduce((v,x,i)=>v|((1^hit(f,tag(x)))<<i),0);
 ensure(law===A.law&&chart===A.chart,'Acquisition failed.');
 return {law,chart,tag,turn,hit,e,f}
}
function respond(A,q,phase){
 ensure(Number.isInteger(q)&&q>=0&&q<64,'Request outside 0…63.');
 const {tag,turn,hit}=install(A);
 return names.map(x=>{
   const y=axes.filter(u=>A.B(u,x)).at(-1),s=Number(x===q),a=s*y;
   let v=tag(x);
   const start=v;
   if(phase>=1)v=turn(a,v);
   const ack=phase>=1&&phase<=2?hit(start,v):0;
   if(phase>=3)v=turn(a,v);
   const reply=phase===2?turn(start,a)^a:0;
   return {x,start,y,s,a,v,ack,reply,changed:v!==start}
 })
}
function route(A,p,x){
 const path=[x];
 function traverse(n){
   if(n.n){traverse(n.l);traverse(n.b)}
   else{const y=path.at(-1);ensure(A.B(n.z,y),'Silent literal edge.');path.push(y^n.z)}
 }
 traverse(p);return path
}
function starts(A,p){
 const starts=[];
 for(const x of names){
   try{const word=route(A,p,x);starts.push(word)}
   catch(e){if(e.message!=='Silent literal edge.')throw e}
 }
 return starts
}
// The old Dense exterior contract uses the adjacent comparison pairs only.
function lineCode(p,x){
 if(!p.n)return literal.load(x,p.z);
 const l=lineCode(p.l,x),r=lineCode(p.b,x^p.l.z);
 return literal.join(l,r);
}


// Context codec uses full vectors during elimination. The native implementation
// instead updates the table in place. Positions within each residual basis
// preserve the original axis order.
const plusPatterns=Array.from({length:64},(_,i)=>i).filter(q=>!parity(q&(q>>1)&21));
function encodeContext(U){
 let basis=axes.slice(),v=0;
 const R=[],D=[];
 for(let k=0;k<6;k+=2){
   const a=basis.shift();
   R.push(basis.reduce((r,x,i)=>r|(U.B(a,x)<<i),0));
   const j=basis.findIndex(x=>U.B(a,x)),b=basis.splice(j,1)[0];
   v|=U.Q(a)<<k|U.Q(b)<<(k+1);
   D.push(basis.reduce((r,x,i)=>r|(U.B(b,x)<<i),0));
   basis=basis.map(x=>x^(U.B(a,x)?b:0)^(U.B(b,x)?a:0));
 }
 const d=plusPatterns.indexOf(v);
 ensure(d>=0,'Unexpected chart sign.');
 return 64*(36*(7*(R[0]-1)+R[1]-1)+d)+4*D[0]+D[1];
}
function decodeContext(address){
 ensure(Number.isInteger(address)&&address>=0&&address<499968,'Padded context. Use 0…499967.');
 const h=address>>6,L=Math.floor(h/36),v=plusPatterns[h%36];
 const R=[1+Math.floor(L/7),1+L%7],D=[(address>>2)&15,address&3];
 let basis=[16,32];
 for(let i=1;i>=0;i--){
   const a=1<<(2*i),b=a<<1,r=R[i],j=Math.log2(r&-r);
   basis=basis.map((x,k)=>x^(((r>>(k+(k>=j)))&1)?b:0)^(((D[i]>>k)&1)?a:0));
   basis.splice(j,0,b);basis.unshift(a)
 }
 const transform=x=>basis.reduce((s,y,i)=>s^(((x>>i)&1)?y:0),0);
 const [law,q]=scalarChart(transform);
 return [law,q^basis.reduce((s,y,i)=>s|(parity(y&v)<<i),0)]
}

function echo(A,q,privateBits){
 const {turn,tag,f,e,hit}=install(A);
 return names.map(x=>{
   const y=axes.filter(a=>A.B(x,a)).at(-1);
   const s=+(x===q),h=f+s*e,t=tag(x),v=f^A.Q(x)*y,k=t^v;
   const g=turn(k,h),active=turn(g,t),site=turn(g,active),back=turn(site,g);
   const ack=turn(v,turn(k,back)),bypass=turn(v,turn(k,g));
   ensure(hit(g,t)===s&&site===t&&ack===h&&hit(bypass,h)===s,'Echo invariant');
   return {x,s,h,t,v,k,g,active,site,back,ack,bypass,local:privateBits[x],out:(ack===192?privateBits[x]:0)}
 });
}
