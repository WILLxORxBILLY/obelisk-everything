"use strict";
function demand(v, label) { if (!v) throw Error(label); }
const seq=(n,k=0)=>Array.from({length:n},(_,i)=>i+k);
const sites=seq(63,1), ys=seq(15,1);
function mul(a,b) {
  let r=0;
  while(b){
    if (b&1) r^=a;
    a=(a<<1)^((a&32)?67:0);
    b>>=1;
  }
  return r;
}
function pow(a,k) {
  let p=1;
  while(k) {
    if(k&1) p=mul(p,a);
    a=mul(a,a); k>>=1;
  }
  return p;
}
const inv=a=>{demand(a!==0,"Division by zero");return pow(a,62)};
const sum=a=>a.reduce((s,v)=>s^v,0);
const code=(site,y)=>y|(mul(site,y)<<4);
function openReceipt(z){
  demand(0<=z&&z<1024,"Ten-bit range");
  const y=z&15,m=z>>4;
  if(!z)return {z,y,m,kind:"Idle",i:0};
  if(!y||!m)return {z,y,m,kind:"Unused",i:null};
  return {z,y,m,kind:"Contact",i:mul(m,inv(y))};
}
function moments(events,n){
  return seq(n).map(j=>sum(events.map(([i,y])=>mul(y,pow(i,j)))));
}
function solve(A,b){
  const n=b.length, rows=A.map((r,i)=>[...r,b[i]]);
  for(let i=0;i<n;i++){
    let p=rows.findIndex((r,j)=>j>=i&&r[i]);
    if(p<0)return null;
    [rows[i],rows[p]]=[rows[p],rows[i]];
    const a=inv(rows[i][i]); rows[i]=rows[i].map(v=>mul(v,a));
    for(let j=0;j<n;j++){
      if(j===i)continue;
      const u=rows[j][i];
      if(u)rows[j]=rows[j].map((v,k)=>v^mul(u,rows[i][k]));
    }
  }
  return rows.map(r=>r[n]);
}
// This display deliberately reconstructs from the moments alone.
function decode(M){
  const t=M.length/2;
  if(!M.some(Boolean))return {P:[1],terms:[]};
  for(let r=t;r>0;r--){
    const H=seq(r).map(i=>M.slice(i,i+r)), c=solve(H,M.slice(r,2*r));
    if(!c)continue;
    const P=[...c,1];
    const roots=sites.filter(i=>!sum(P.map((x,k)=>mul(x,pow(i,k)))));
    if(roots.length!==r)continue;
    const weights=solve(seq(r).map(k=>roots.map(i=>pow(i,k))),M.slice(0,r));
    if(!weights||!weights.every(y=>y>0&&y<16))continue;
    const terms=roots.map((i,k)=>[i,weights[k]]);
    if(moments(terms,2*t).every((v,k)=>v===M[k]))return {P,terms};
  }
  return null;
}
function parity(n){let r=0;while(n){r^=1;n&=n-1}return r}
const q=a=>parity(a&(a>>4)),B=(a,b)=>parity((a&(b>>4))^(b&(a>>4)));
const turn=(a,b)=>b^(B(a,b)?a:0);
const actors=seq(256).filter(q);
const bin=(x,n)=>x.toString(2).padStart(n,'0');
const hex=v=>"0x"+v.toString(16).toUpperCase().padStart(2,'0');
