function plate(){
  const n='#112e42',g='#006760',b='#2654ac',r='#a13717', l='#cddadb', slate='#465d6a', gray='#ecf1f4', pale='#d8f3e9', rose='#ffebdf', sky='#e5edfe'
  const box=(x,y,w,h,c)=>`<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="5" fill="${c}"/>`
  const text=(x,y,t,c=n,s=17,w=500,a='start',family='Arial,sans-serif')=>`<text x="${x}" y="${y}" fill="${c}" font-size="${s}" font-weight="${w}" font-family="${family}" text-anchor="${a}">${t}</text>`
  const value=(x,y,t,c=n,s=17)=>text(x,y,t,c,s,600,'middle','DejaVu Sans Mono,monospace')
  const key=(x,y,t)=>text(x,y,t,slate,15,700,'middle')
  let p=box(0,0,1150,806,'#fff')+text(38,42,'OBELISK   /   BLUEPRINT 21',g,16,700)+text(1112,42,'ALIGNMENT   /   512 STARTS',g,16,700,'end')+
    text(38,101,'The same measured history can demand opposite bits',n,38,500,'start','Georgia,serif')+
    text(38,140,'Two issued readings at each rank determine h when the starts coincide. With independent starts the same rule fails.',slate,19)+
    box(38,161,1074,1,l)+
    ['Scenario','Starts i, j','Six · time 0 / 1','Eight · time 0 / 1','XOR','True h at i'].map((t,k)=>key([112,262,468,715,919,1048][k],196,t)).join('')
  for(const [i,j,s] of [[1,41,0],[151,151,1]]){
    const y=236+s*61
    p+=box(38,y-30,1074,53,s?pale:rose)+value(112,y+2,s?'Aligned':'Torn',s?g:r)+value(262,y+2,i+', '+j)+
       value(468,y+2,history(0,i,2).join(' / '))+value(715,y+2,history(1,j,2).join(' / '))+
       value(919,y+2,toBit(answer(i,j).joint))+value(1048,y+2,h(i),s?g:r,23)
  }
  p+=text(38,356,census.plausible.toLocaleString('en-US')+' of 262,144 independent pairs fit an aligned record. The shortcut fails for '+census.bad.toLocaleString('en-US')+' of those pairs.',r,18,700)+
    text(38,414,'Minimum h errors by window length',n,21,700)+
    text(615,414,'Only shared mask · 57',n,21,700)+
    box(38,432,514,1,l)+box(615,432,497,1,l)
  p+=['Six','Eight','Aligned'].map((t,k)=>box(47+139*k,452,14,14,[b,r,g][k])+text(68+139*k,465,t,slate,15,700)).join('')
  p+=['Length','Classes','h errors','73 errors'].map((t,k)=>key(669+k*129,465,t)).join('')
  p+=box(41,633,508,2,l)
  for(let k=0;k<4;k++){
    const m=[12,13,38,39][k],d=sync[m-1],y=500+44*k
    p+=box(615,y-22,497,38,k===3?pale:gray)
    p+=[m,d.count,d.errors,d.loss].map((v,t)=>value(669+t*129,y+2,v,t>1&&v?r:g)).join('')
    for(let j=0;j<3;j++){
      const x=69+129*k+j*35,amt=windows[k][j].errors,ht=amt*.57,c=[b,r,g][j]
      p+=(ht?box(x-13,633-ht,26,ht,c):'')+value(x,623-ht,amt,c,15)
    }
    p+=value(104+129*k,661,k+1)
  }
  p+=text(38,700,'Each identical record contributes its minority count.',slate,17)+
    text(615,674,'At length 13, h is fixed. At length 39, every start is fixed.',slate,17)+
    text(615,700,'At 38, distinct starts 1 and 41 still match.',r,17,700)+
    box(38,721,1074,1,l)+text(38,754,'The grouped histories cover all 512 ordered starts. These are counts of errors under compulsory answers.',n,17)+
    text(38,781,'The analyst sees both indices. The services receive only issued comparisons. An agreeing index cannot prove attachment.',slate,17)
  return '<svg xmlns="http://www.w3.org/2000/svg" width="1150" height="806" viewBox="0 0 1150 806" role="img"><title>Alignment and ambiguity on 512 ordered starts</title>'+p+'</svg>'
}
