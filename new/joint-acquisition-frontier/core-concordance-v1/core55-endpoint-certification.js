const wt=x=>{let j=0;while(x){x&=x-1;j++}return j};
function certify(N,y){
 let M=N/2,q=0,p=[],read=mask=>{q++;return wt(y&mask)&1;};
 for(let i=0;i<M-1;i++)p.push(read((3<<(2*i))));p.push(p.reduce((a,b)=>a^b,0));
 const odd=p.reduce((a,b)=>a+b,0);
 if(odd===2){for(let i=0;i<M;i++)if(!p[i]&&read(1<<(2*i)))return {accept:false,q};return {accept:true,q};}
 if(odd)return {accept:false,q};
 // Within each two-point block the entries are equal. Test exactly one filled block.
 let pp=[];for(let j=0;j<M/2;j++)pp.push(read((1<<(4*j))|(1<<(4*j+2))));
 if(pp.reduce((a,b)=>a+b,0)!==1)return {accept:false,q};
 for(let j=0;j<M/2;j++)if(!pp[j]&&read(1<<(4*j)))return {accept:false,q};
 return {accept:true,q};
}
const rows=[];for(const N of [4,8,16]){let checked=0,accept=0,max=0;for(let y=0;y<1<<N;y++){if(wt(y)&1)continue;const r=certify(N,y);if(r.accept!==(wt(y)===2)||r.q>N-2)throw Error("cert");checked++;if(r.accept){accept++;max=Math.max(max,r.q)}}rows.push({N,checked,accept,max});}
console.log(JSON.stringify(rows,null,2));