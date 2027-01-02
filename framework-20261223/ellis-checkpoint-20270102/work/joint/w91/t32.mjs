// how many of my first 32 ways were proper readings of both, and what did the others give?
import { par, made, row, links, three } from './kind.mjs';
const B=[0,1],net=(n,E)=>{const A=Array(n).fill(0);for(const[i,j,on]of E)if(on){A[i]|=1<<j;A[j]|=1<<i}return A};let c={};
for(const a of B)for(const b of B)for(const d of B)for(const e of B)for(const f of B){const A=net(6,[[0,1,1],[0,2,1],[1,2,1],[0,3,1],[1,3,1],[4,2,1],[5,3,1],[4,0,a],[4,1,b],[5,0,d],[5,1,e],[4,5,f]]);const r=(a^b?0:1)+(d^e?0:1);const k=three(A)?'three':'links';c[r+' readings, '+k]=(c[r+' readings, '+k]||0)+1}console.log(c)
