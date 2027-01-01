const A=(b,m)=>{if(!b)throw Error(m)};
const pc=x=>{let c=0;while(x){c+=x&1;x>>>=1}return c};
const bw=(x,y)=>(pc(x)*pc(y)-pc(x&y))&1;
const bz=(x,y)=>pc((x&3)&(y>>2)^((y&3)&(x>>2)))&1;
const B=(x,y)=>bw(x&15,y&15)^bz(x>>4,y>>4);
const S=Array.from({length:15},(_,i)=>i+1).filter(x=>pc(x)<=2);
const H=Array.from({length:15},(_,i)=>i+1).filter(x=>pc(x)>=3);
const close=(seeds)=>{const a=[...S,...seeds],seen=new Uint8Array(256);for(const x of a)seen[x]=1;for(let i=0;i<a.length;i++)for(let j=0;j<i;j++){let x=a[i],y=a[j],p=x^y;if(B(x,y)&&!seen[p]){seen[p]=1;a.push(p)}}return a};
let singles={},pairs={yes:0,no:0};const outside=[];
for(let x=1;x<256;x++){if(S.includes(x))continue;let a=close([x]);let n=a.filter(v=>H.includes(v)).length,k=[a.length,n,S.filter(s=>B(x,s)).length].join('/');singles[k]=(singles[k]??0)+1;if(x>>4)outside.push(x);}
for(let i=0;i<outside.length;i++)for(let j=0;j<i;j++){let x=outside[i],y=outside[j],a=close([x,y]),success=H.some(h=>a.includes(h)),pred=(x>>4)===(y>>4)&&((S.includes(x&15)&&H.includes(y&15))||(S.includes(y&15)&&H.includes(x&15)));A(success===pred,'pair classification '+x+','+y);pairs[success?'yes':'no']++}
A(pairs.yes===750&&pairs.no===27930,'counts');
console.log(JSON.stringify({singles,pairs},null,2));
