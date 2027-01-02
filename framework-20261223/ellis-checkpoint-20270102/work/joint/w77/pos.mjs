import fs from 'node:fs';const b=fs.readFileSync('l8/w0'),nr=648,N=b.length/8;const nk=(N-672*3-8-384-16*nr)/(2*nr),oO=2*8*nr+2*nk*nr,oP=oO+384;
for(const s of [0,1,2,3,4,5,6,7,8,9,10,11])console.log(s,[0,1,2].map(c=>b.readDoubleLE(8*(oP+3*(648+s)+c)).toFixed(2)).join(' '));
