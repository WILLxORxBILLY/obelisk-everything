const rows=[["E",[22,41,73,134,97,146,148,104]],["U",[230,217,185,118,110,157,155,103]]];
const wt=x=>{let n=0;while(x){x&=x-1;n++}return n};
const B=(R,a,b)=>wt(R.reduce((s,r,i)=>a>>i&1?s^r:s,0)&b)&1;
const rank=xs=>{let piv=Array(8).fill(0),r=0;for(let x of xs){while(x){let j=31-Math.clz32(x);if(piv[j])x^=piv[j];else{piv[j]=x;r++;break}}}return r};
for(const [name,R] of rows){
 let C=[1,2,4,8,16,32,64,128],orb=new Set(C);
 for(let a of orb)for(let c of C)orb.add(B(R,c,a)?a^c:a);
 let hist={};for(let x=1;x<256;x++){let S=[...orb].filter(a=>!B(R,a,x));let r=rank(S);hist[r]=(hist[r]??0)+1;}
 let [u,v]=[0,0];outer:for(let x=1;x<256;x++)if(wt(x)>1)for(let y=x+1;y<256;y++)if(wt(y)>1&&!B(R,x,y)){u=x;v=y;break outer;}
 const f=(x,y)=>B(R,x===u?v:x===v?u:x,y);
 let witness;outer:for(let a of C)for(let x=0;x<256;x++)for(let y=0;y<256;y++){let gx=B(R,a,x)?x^a:x,gy=B(R,a,y)?y^a:y;if(f(gx,gy)!==f(x,y)){witness={a,x,y,gx,gy};break outer;}}
 if(orb.size!==120||hist[7]!==255||!witness)throw Error("unexpected");
 console.log(JSON.stringify({name,orbit:orb.size,orthogonalSpanRank:hist,nonCovariantSwap:[u,v],witness}));
}