// Exact Clifford-word check of the signed parent sum/difference conjugation.
const assert=(c,m)=>{if(!c)throw Error(m||'assert failed')};
function parity(x){let p=0;while(x){x&=x-1;p^=1}return p}
function prod(a,b){let crossings=0;for(let i=0;i<16;i++)if(a>>i&1)crossings^=parity(b&((1<<i)-1));return [a^b,crossings?-1:1]}
function mul(A,B){let C=new Map();for(let [a,x] of A)for(let [b,y] of B){let [c,s]=prod(a,b);C.set(c,(C.get(c)||0)+s*x*y)}for(let [c,x] of C)if(!x)C.delete(c);return C}
function conj(i,j,eta,w){let S=new Map([[1<<i,1],[1<<j,eta]]),M=mul(mul(S,new Map([[w,1]])),S);assert(M.size===1);let [f,c]=[...M][0];assert(Math.abs(c)===2);return[f,c/2]}
let words=0;for(let m=2;m<=10;m+=2)for(let i=0;i<m;i++)for(let j=i+1;j<m;j++)for(let eta of [-1,1]){for(let w=0;w<1<<m;w++){
 let [f,s]=conj(i,j,eta,w),expected=w^((((w>>i)^(w>>j))&1)*((1<<i)|(1<<j)));assert(f===expected);
 let [g,t]=conj(i,j,eta,f);assert(g===w&&s*t===1);words++}
 let [a,x]=conj(i,j,eta,1<<i),[b,y]=conj(i,j,eta,1<<j);assert(a===1<<j&&b===1<<i&&x===eta&&y===eta);
 for(let k=0;k<m;k++)if(k!==i&&k!==j){let [z,p]=conj(i,j,eta,1<<k);assert(z===1<<k&&p===-1)}
}
console.log(JSON.stringify({evenRanks:[2,4,6,8,10],exactSignedBasisWordConjugations:words,allGradeActionsAndInvolutivityMatched:true}));
