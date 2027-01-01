/* Replay the finite differences in the emitted programs. Never import a matrix as input. */
function unpack(s){
 const m=s.indexOf('0'), n=s.indexOf('0',m+1)-m-1, w=(2*m-1).toString(2).length;
 let i=2+m+n, ops=[];
 for(let j=0;j<n;j++,i+=w)ops.push(parseInt(s.slice(i,i+w),2));
 return {m,ops,cut:s.slice(i)+'1'};
}
function execute(code,k){
 let {m,ops,cut}=unpack(code), rows=[Array.from({length:2*m},(_,i)=>i>>1)];
 for(let j of ops.slice(0,k)){
   let a=rows.at(-1).slice();[a[j],a[j+1]]=[a[j+1],a[j]];rows.push(a);
 }
 let groups=[[]];
 rows.at(-1).forEach((x,i)=>{groups.at(-1).push(x);if(i+1<cut.length&&cut[i]=='1')groups.push([])});
 let columns=Array.from({length:m},(_,j)=>groups.reduce((v,g,i)=>v^(g.filter(x=>x==j).length%2<<i),1<<groups.length));
 return {m,rows,groups,columns,ops};
}
function plate(data,key,k=100,bits=1){
 let entry=data[key].cube||data[key],{m,rows,groups,columns,ops}=execute(entry.program,k);
 let w=1080,h=248+54*m, dy=27,top=120,dx=505/ops.length,n=rows.length-1;
 let colors=['#007567','#b44317','#4250a4','#8b3963','#4b722c','#1663a0'];
 let r='<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 '+w+' '+h+'" font-family="system-ui,sans-serif" role="img" aria-label="Adjacent switches and terminal sign"><rect width="100%" height="100%" fill="#f5f8f6"/>';
 let text=(x,y,v,s=15,c='#132f3d',b=500)=>r+='<text x="'+x+'" y="'+y+'" font-size="'+s+'" font-weight="'+b+'" fill="'+c+'">'+v+'</text>';
 text(30,34,'OBELISK    /    28     •     OUTPUT WIRING',13,'#006e63',750);
 text(30,68,key.replace(/(\d)$/,'   +   $1')+'     ·     '+n+' of '+ops.length+' exchanges',25);
 text(32,99,'Signs',14);text(135,99,'Two uses per sign',14);text(680,99,'Folds',14);text(900,99,'Pulse columns',14);
 const yy=i=>top+dy*i;
 for(let i=0;i<2*m;i++){
   let y=yy(i);
   for(let j=0;j<=ops.length;j++){
    let x=103+j*dx, a=rows[Math.min(j,n)][i], b=(bits>>a)&1;
    let target=i;
    if(j<n){let u=ops[j];if(i==u)target++;else if(i==u+1)target--}
    if(j==ops.length)break;
    r+='<line x1="'+x+'" x2="'+(x+dx)+'" y1="'+y+'" y2="'+yy(target)+'" stroke="'+colors[a]+'" stroke-width="'+(b?4:2)+'" opacity="'+(b?1:.54)+'"/>';
   }
   if(i%2===0)text(32,y+18,'q'+(1+i/2)+'   '+(bits>>(i/2)&1),16,colors[i/2],730);
   let a=rows.at(-1)[i];
   text(625,y+5,'q'+(1+a),14,colors[a],720)
 }
 let j=0
 groups.forEach((g,i)=>{
   let a=yy(j)-7,b=yy(j+g.length-1)+7; j+=g.length;
   r+='<path d="M655 '+a+' h8 V'+b+' h-8" stroke="#657e8a" stroke-width="1.5" fill="none"/>';
   let reply=g.reduce((u,q)=>u^(bits>>q&1),0);
   text(682,5+(a+b)/2,'Y'+(i+1)+'   =   '+reply,16,'#132f3d',700)
 });
 for(let i=0;i<m;i++){
   text(896,yy(i)+5,'q'+(i+1),15,colors[i]);
   text(932,yy(i)+5,columns[i].toString(2).padStart(groups.length+1,'0').split('').reverse().join(' '),15)
 }
 let total=Array.from({length:m},(_,i)=>bits>>i&1).reduce((x,y)=>x^y,0);
 text(30,h-80,'Terminal sign    '+total,17,'#132f3d',700);
 text(268,h-80,'Last column bit = terminal. Bold lines carry a 1.',15);
 text(30,h-43,n<ops.length?'Intermediate wiring only. Prices below apply at completion.':'Native end state verified from two admitted words per gate.',15);
 text(696,h-43,entry.price?'N = '+entry.price[0]+'      C = '+entry.price[1]:'Incidence check only',18,'#006e63',700);
 return r+'</svg>';
}
if(typeof module!=='undefined')module.exports={plate,execute,unpack};
