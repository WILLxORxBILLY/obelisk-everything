function mixer(){
 const key=bank()+s.m+s.p+s.a+s.b+(s.move?"M":""),case0=data.trits[key],meta=case0.ends,L0=wrd().bank,z=L0[0],d=L0[1],roles=[L0.slice()];
 for(let [a,b,x,y,k,n]of case0.trace){let v=roles.at(-1).slice();v[b]=n;roles.push(v)}
 const end=s.move?46:42,s2=end-16,cuts=[0,16,s2,end];s.pos=Math.min(s.pos,end);
 const trit=v=>!B(z,v)?0:!B(d,v)?1:2,sym=['0','+','−'],coef=[0,1,-1],series=roles.slice(meta.input,meta.return+1).map(v=>v.slice(2,4).map(trit)),i=s.pos,pair=series[i],now=roles[meta.input+i],op=i?case0.trace[meta.input+i-1]:null;
 title('08   /   Clean ternary mixer','The original eight can split a trit','Use ( +, 0 ) to launch one active input. The first 16 turns activate both rails. Ten more turn the actual actor comparison into a reflection. The reversed mixer routes the result.','Native · all nine inputs','Two occupied rails   /   projected letter at each F18 cut');
 const xx=i=>65+i*652/end,yy=(r,v)=>139+r*174-46*coef[v];
 let drawing=each(3,i=>rect(xx(cuts[i]),53,(cuts[i+1]-cuts[i])*652/end,330,['#e3eee9','#f6e8d9','#e3eee9'][i])+text(xx((cuts[i]+cuts[i+1])/2),33,['MIX   ×16',(s.move?'PHASE + DETOUR':'PHASE   ×10'),'INVERSE   ×16'][i],ink,16));
 for(let r of [0,1]){
  let col=r?red:green;
  drawing+=each(3,j=>line(59,yy(r,j),725,yy(r,j),j?muted:'#7a9895',1)+text(39,yy(r,j)+6,sym[j],ink,18));
  for(let j=0;j<=end;j++){
   let a=xx(j),b=yy(r,series[j][r]);
   if(j)drawing+=line(xx(j-1),yy(r,series[j-1][r]),a,b,col,j>i?1.25:3.5);
   drawing+=rect(a-3,b-3,6,6,col,3)
  }
  drawing+=text(749,yy(r,0)+6,r?'Y':'X',col,20)+rect(xx(i)-8,yy(r,pair[r])-8,16,16,col,8,'stroke="white" stroke-width="2"')
 }
 drawing+=line(xx(i),53,xx(i),383,ink,1.6)+each(end+1,j=>rect(xx(j)-326/end,52,652/end,331,'transparent',0,'class=hit data-key="pos" data-val="'+j+'"'))+cuts.map(j=>text(xx(j),414,''+j,ink,16)).join('');
 put('under',sv(794,440,drawing));
 panel('Run the actual word',bankSwitch()+cap('Input X and Y · 0, +1, −1')+row(pick('m',sym),pick('p',sym))+cap('Choose each actor independently')+row(btn('a',1-s.a,'U = '+now[case0.actors[0]]),btn('b',1-s.b,'V = '+now[case0.actors[1]]))+
 tab(['Cut','X','Y','Grade pair'],cuts.map((j,k)=>[['In','Split','Phase','Out'][k],...series[j].map(a=>sym[a]),roles[meta.input+j].slice(2,4).join(' · ')]),cuts.indexOf(i))+
 row(...cuts.map(t=>btn('pos',t,t)))+sel('move',['Fixed Z','Move Z'])+(s.move?tip('At cut 20 the reference occupies slot 1. Slot 0 now holds '+(z^d)+'. Four extra turns change the acting position and restore it. Same result for every input.',true):tip('The 42-turn core uses no branch on Γ. The two offered actors and their repeated use are conditions of this test. Replace one actor to see the output change.')));
 track('pos',end,op?'Slot '+op[0]+' ('+op[2]+') on slot '+op[1]+'. Recipient '+op[3]+' → '+op[5]+' · '+(op[4]?'hit':'miss')+'. Select any cut.':'Ready. Installation and input loading are included in Save data. Every displayed sample is a native replay.');
 meters(['Cut',i+' / '+end],['Rail X · Y',pair.map(a=>sym[a]).join(' · ')],['B(U,V)',s.a*s.b],['Final pair',case0.out.map(a=>sym[a]).join(' · ')]);
 method('The initial four corners of a comparison square have a rank-two quotient. Its three nonzero points give the three letters. A turn by y sends x to −x−y modulo three. The full mixer computes (x+y,x−y) and restores both radical components. The common ten-turn interaction V U Z V U V U Z V U acts only on Y. The inverse makes B = 1 swap the two inputs. The plot measures the two rails in the original oriented frame even if the physical reference moves. The independent outer reversal restores the complete starting roster. No optical realization or probability is inferred.');
 facts={key,...case0,roles,series}
}
