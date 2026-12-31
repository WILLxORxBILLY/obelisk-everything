const $=s=>document.getElementById(s),put=(s,v)=>$(s).innerHTML=v,val=s=>$(s).value;
const nums=a=>'<div class="nums">'+a.map(([k,z,h])=>'<div class="'+(h?'hot':'')+'">'+k+'<strong>'+z+'</strong></div>').join('')+'</div>';
const btn=(k,x,p)=>'<button '+k+' aria-pressed="'+!!p+'">'+x+'</button>';
const table=(head,data,sel=-1)=>'<div class="scroll"><table><thead><tr>'+head.map(k=>'<th>'+k+'</th>').join('')+'</tr></thead><tbody>'+data.map((row,i)=>'<tr class="'+(sel===i?'hot':'')+'">'+row.map(z=>'<td>'+(z??'—')+'</td>').join('')+'</tr>').join('')+'</tbody></table></div>';
let page='echo',p=[16,32,64],mask=7;
const frames=['E','U'];
function graph(b,f,k){
 const nodes=b.F[f],g=nodes.map((v,i)=>[225+173*Math.cos(i*2*Math.PI/nodes.length),113+86*Math.sin(i*2*Math.PI/nodes.length)]);
 let a='',l='',m=0;
 nodes.forEach((v,i)=>{
  const [x,y]=g[i];
  nodes.slice(0,i).forEach((w,j)=>{
   if(!b.B(w,v))return;
   m++;a+='<line x1="'+x+'" y1="'+y+'" x2="'+g[j][0]+'" y2="'+g[j][1]+'" stroke="'+([i,j].includes(k)?'#bd532c':'#97afc2')+'" stroke-width="2"/>';
  });
  l+='<circle cx="'+x+'" cy="'+y+'" r="19" stroke="'+(k===i?'#d0752d':'white')+'" stroke-width="4" fill="'+(i<4?'#006d60':'#14384c')+'"/><text x="'+x+'" y="'+(y+5)+'" text-anchor="middle" fill="white" font-size="14">'+v+'</text>';
 });
 return '<h3>Frame '+f+'　·　'+m+' edges</h3><svg aria-label="Polar graph of '+f+'" viewBox="0 0 450 226">'+a+l+'</svg>';
}
function views(){
 const n=+val('rank'),b=banks[n],f=val('frame'),k=+val('lane'),[x,y,z]=p,s=+val('stage'),q=b.reuse(f,x,y);
 put('bits',['Actor x','Signal y','Reader'].map((a,j)=>'<div class="line"><b>'+a+'　'+p[j]+'</b>'+seq(n,i=>btn('data-bit="'+j+'-'+i+'"',1<<i,bit(p[j],i))).join('')+'</div>').join(''));
 put('graphs',frames.map(t=>{let u=b.trial(t,x,y);return '<article>'+graph(b,t,k)+nums([['Echo R',u.R],['Correction',u.correction],['Y',u.Y,true],['B(reader,Y)',b.B(z,u.Y),true]])+'</article>'}).join(''));
 let r=q.first.lanes[k],names=['Input','Resident','Actor x','Capture','Undo 1','Undo 2','Restored'];
 put('counter',s+' / 6　'+names[s]+'　·　'+f+'　v = '+r.v);
 $('prev').disabled=!s;$('next').disabled=s===6;
 put('path',nums(r.state.map((v,j)=>[names[j],v,j===s])));
 put('lanes',table(['Lane','v','After v','After x','Return','Hit bits','Change','Undo'],q.first.lanes.map(({v,state:a,changes:h,delta:d},i)=>[i+1,v,a[1],a[2],a[3],h.join(''),d,a[6]]),k));
 put('correct','XOR each captured value with the input, then combine all lanes. R = '+q.first.R+'. Both ranks are even. Remove B(Lx, y)x + B(x, y)Lx = '+q.first.correction+' by XOR to recover Y = '+q.first.Y+'. Each hit bit marks one stage that moved.');
 put('return',frames.map(t=>{
   const a=b.reuse(t,x,y);
   return '<h3>Frame '+t+'　·　z = '+a.z+', w = '+a.w+'</h3>'+table(['Job','Actor','Signal','R','Correction','Y','Result'],[a.diag,a.first,a.again].map((d,j)=>[['Calibrate','Acquire','Reuse'][j],x,d.y,d.R,d.correction,d.Y,['Equals z','Save and transport','Equals first'][j]]),2);
 }).join(''));
 put('naive',table(['Frame','Y','L⁻¹Y','On raw Y','On L⁻¹Y','Raw retry'],frames.map(t=>{
   const a=b.reuse(t,x,y),u=b.trial(t,x,a.first.Y);
   return [t,a.first.Y,a.again.y,u.Y,a.again.Y,u.Y===a.first.Y?'Same here':'Fails'];
 })));
 showPilot(n,f,k);showMatrix();aggregate();
}
function showPilot(n,f,k){
 const pin=val('kind')==='positive',m=val('route'),r=pilot(n,f,m,k,pin),limit=n*3;
 put('promise',nums([['Actor x',r.x],['A input t',r.t],['B input h',r.h],['XOR first',r.union,r.union===r.unit],['Unit',r.unit]])+
 '<p>Hit flags run in stage order. Compare first change d of A with final change z of '+(pin?'A':'B')+' via g(d,z) = B(L⁻¹d,z). Each lane must score one and its middle stage must change in '+(pin?'B.':'A.')+(!pin&&n===8?' Actor t has charge zero here. Choose pin 16 for a positive middle actor.':'')+'</p>');
 put('checks',table(['Lane','v','A hits','B hits','d','z','g(d,z)','Middle'],r.list.map(a=>[a.i+1,a.v,a.A.H.join(''),a.C?.H.join(''),a.d,a.z,a.g,a.m]),k));
 const violation=['clone','drift'].includes(m);
 $('verdict').className='note'+(!r.pass||violation?' warn':'');
 put('verdict',violation?(m==='clone'?'Pass on a copy. An equal external endpoint and its copied monitor can produce identical numbers.':'Pass before rewiring. The pilots cannot certify a later changed route.') :r.pass?'Pass under the protected routing agreement. Only actual endpoints or blanks may supply a lane, and the path must stay fixed.':r.pass===null?'Incomplete. The second job has no opportunity.':'Reject. The closure check has a missing or incompatible contribution.');
 put('coverage',[['Pilot A',r.first],['Union of A and B',r.both]].map(([h,y])=>h+'　'+y+' / '+limit+' stages<div class="track"><div style="width:'+100*y/limit+'%"></div></div>').join('')+'<b>'+limit+' forward turns per full pilot plus '+limit+' to restore.</b> One pilot cannot hit every stage on all lanes. If every first contact moves then y = t. For every middle to move, the common nonzero actor must itself be t. This leaves all last contacts silent.');
 put('rack','A protected rack uses '+(n===6?'actor 15':'actors 3 and 252')+'. Exactly one hit per resident is expected. Read B(v, live) before undo. Only the captured live value passes through inverse recovery into the echo. A pulse diverted outside the fixed rack fails. Replacing the entire monitored rack remains invisible.');
}
