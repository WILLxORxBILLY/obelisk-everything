// Exact finite charge-word and signed-lift checks. Run with Node.js.
const parity=x=>{let r=0;while(x){r^=1;x&=x-1}return r};
let output=[];
for(let n=1;n<=3;n++){
 let d=1<<n,m=d*d,sz=4*m;
 const de=x=>[x&3,(x>>2)&(d-1),x>>(2+n)];
 const en=(k,p,q)=>(k&3)|(p<<2)|(q<<(2+n));
 const mul=(a,b)=>{let [k,p,q]=de(a),[l,s,t]=de(b);return en(k+l+2*parity(q&s),p^s,q^t)};
 const E=a=>{let p=a&(d-1),q=a>>n;return en(parity(p&q),p,q)};
 const B=(a,b)=>parity((a&(d-1))&(b>>n))^parity((b&(d-1))&(a>>n));
 let assoc=0,comm=0,inv=0;
 for(let a=0;a<sz;a++)for(let b=0;b<sz;b++)for(let c=0;c<sz;c++) {
  if(mul(mul(a,b),c)!==mul(a,mul(b,c))) throw Error("associativity");
  assoc++;
 }
 for(let a=0;a<m;a++){
  if(mul(E(a),E(a))!==0) throw Error("noninvolution");
  inv++;
  for(let b=0;b<m;b++){
   if(mul(E(a),E(b))!==(mul(E(b),E(a))^(2*B(a,b)))) throw Error("bad signed relation");
   comm++;
  }
 }
 const phase=a=>parity((a&(d-1))&(a>>n));
 const A=(a,b)=>B(a,b)?{x:a^b,s:((1+phase(a)+phase(b)+2*parity((a>>n)&(b&(d-1)))-phase(a^b))&3)/2}:{x:b,s:0};
 let liftinv=0,liftnoninv=0,equiv=0,checks=0;
 for(let a=1;a<m;a++)for(let c=0;c<m;c++){
  let pass=true;
  for(let b=0;b<m;b++){
   const t=A(a,b),t2=A(a,t.x);
   const e=t.s^B(c,t.x)^t2.s^B(c,t2.x);
   if(t2.x!==b||e!==0) pass=false;
   checks++;
  }
  if(pass!==Boolean(B(a,c))) throw Error("incorrect lift classification");
  if(pass){liftinv++;if(c===(B(a,c)?c^a:c)) equiv++}else liftnoninv++;
 }
 output.push({rank:2*n,group:sz,associativity:assoc,hermitian_lift_squares:inv,commutators:comm,involutive_lifts:liftinv,noninvolutive_lifts:liftnoninv,involutive_lift_fixed_by_canonical_turn:equiv,checked_basis_actions:checks});
}
console.log(JSON.stringify(output,null,2));
