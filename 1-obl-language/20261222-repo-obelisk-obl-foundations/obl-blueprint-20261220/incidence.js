const units=JSON.parse(get('units').textContent);
const sortedUnits=Object.keys(units).sort((a,b)=>units[a].name.localeCompare(units[b].name)||a.localeCompare(b));
const origins=new Map();
for(const h of sortedUnits){
 const u=units[h];
 get('unit').add(new Option(u.name+'  ·  '+h.slice(0,12)+'  ·  '+u.total+' judgments',h));
 for(const t of u.links){
  let k=u.emitted+':'+t[4];
  if(!origins.has(k))origins.set(k,[]);
  origins.get(k).push([h,t]);
 }
}
function plainLink(title,path){
 const a=create('a',title);a.href=path;return a;
}
function pick(where,text,sel,action){
 const b=create('button',text);b.setAttribute('aria-pressed',String(sel));b.onclick=action;where.append(b);
}
function trace(h,i=null,rel=null){
 get('unit').value=h;
 const u=units[h], cs=get('commands'),ds=get('conclusions'),info=get('sourceInfo'),e=get('edgeInfo');
 const labels=new Set(),subset=u.links.filter(t=>t[0]===(i??u.links[0][0]));
 const choice=subset.find(t=>t[7]===rel)??subset[0];
 const others=origins.get(u.emitted+':'+choice[4]).filter(([x,t])=>x!==h||t[7]!==choice[7]);
 info.replaceChildren(create('div','Source change  →  '+u.total+' judgments  →  '+new Set(u.links.map(t=>t[4])).size+' declarations to review','impact'),plainLink(u.name,'file://'+encodeURI(u.path)),create('code',h));
 cs.replaceChildren();ds.replaceChildren();
 for(const t of u.links)if(!labels.has(t[0])){
  labels.add(t[0]);pick(cs,'L'+t[1]+'   '+t[2],t[0]===choice[0],()=>trace(h,t[0]));
 }
 for(const t of subset)pick(ds,'L'+t[4]+'   '+t[5],t[7]===choice[7],()=>trace(h,t[0],t[7]));
 e.replaceChildren();
 const field=(label,v)=>e.append(create('div',label,'field'),create('div',v));
 field('Stored outcomes',choice[3]+'  ·  '+u.state+'  ·  '+subset.length+' linked declaration'+(subset.length===1?'':'s')+' for this command');
 field('Axioms listed for this declaration',choice[6]||'None listed');
 if(others.length){
  e.append(create('div','Another source for the same declaration','field'));
  for(const [a,t] of others)pick(e,'Inspect '+units[a].name+'  ·  '+a.slice(0,12),false,()=>trace(a,t[0],t[7]));
 }
 const path='../house-29203/network/formal/native/'+h;
 e.append(create('div','Archived files','field'),plainLink('Lean source · line '+choice[4],path+'.lean#L'+choice[4]),document.createTextNode('   /   '),plainLink('Run metadata',path+'.json'));
 const det=create('details','');det.append(create('summary','Identity and dependency record'));
 for(const [k,v] of [['Emission',u.emitted],['Receipt',u.receipt],['Relation',choice[7]]])det.append(create('div',k,'field'),create('code',v));
 e.append(det);
 for(const x of [cs,ds]){
  const b=x.querySelector('button[aria-pressed=true]');
  if(b && (b.offsetTop<x.scrollTop || b.offsetTop+b.offsetHeight>x.scrollTop+x.clientHeight))x.scrollTop=b.offsetTop;
 }
}
get('unit').onchange=()=>trace(get('unit').value);
get('returnSample').onclick=()=>trace(sortedUnits.find(h=>h.startsWith('467a7e1d63f8')));
get('manySample').onclick=()=>trace(sortedUnits.find(h=>h.startsWith('0c4a71d62d02')),19);
get('twoSample').onclick=()=>trace(sortedUnits.find(h=>h.startsWith('a8b858e546da')));
get('returnSample').onclick();
