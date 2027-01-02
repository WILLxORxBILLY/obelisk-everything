const wt=x=>{let k=0;while(x){x&=x-1;k++}return k};for(let n of [4,6,8,10])for(let type of [0,1]){
 const N=1<<n, B=(x,y)=>{let p=0;for(let i=0;i<n;i+=2)p^=((x>>i&1)*(y>>(i+1)&1))^((x>>(i+1)&1)*(y>>i&1));return p};
 const q=x=>{let p=type?((x&1)^((x>>1)&1)):0;for(let i=0;i<n;i+=2)p^=(x>>i&1)*(x>>(i+1)&1);return p};
 const a=Array.from({length:N-1},(_,i)=>i+1).find(x=>!q(x)),v=Array.from({length:N-1},(_,i)=>i+1).find(x=>B(a,x));
 let U=[0,a],out=[];
 for(let d=0;d<=n-2;d++){
  if(d>0){let s=Array.from({length:N-1},(_,i)=>i+1).find(x=>!B(a,x)&&!U.includes(x));U=U.concat(U.map(x=>x^s))}
  let A=U.map(x=>x^v),c=[0,0];if(A.includes(0)||A.length!==1<<(d+1))throw Error("affine");for(let x of A)c[q(x)]++;
  if(c[0]!==1<<d||c[1]!==1<<d)throw Error("unbalanced");
  let checks=0;for(let m=1;m<N;m++)if(wt(m)<=d){let p=0;for(let x of A)if((x&m)===m)p^=1;if(p)throw Error("nonzero syndrome");checks++}
  out.push({d,cap:c[0],points:A.length,checks});
 }
 console.log(JSON.stringify({n,type,neutralAxis:a,hotPartner:v,results:out}));
}