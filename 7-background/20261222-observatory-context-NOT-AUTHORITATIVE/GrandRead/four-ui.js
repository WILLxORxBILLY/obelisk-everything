function fourLab(a){
 const card=document.createElement('section')
 card.className='box'
 card.innerHTML=`<h2>Can the same pulse hide different relations?</h2><p>Change a chord sign to select one of eight labeled relations. A dashed edge is negative. The three edges meeting site 0 are fixed positive by choosing local signs.</p>
 <fieldset id="chords"><legend>Negative chords</legend><label><input type="checkbox" checked> 12</label><label><input type="checkbox"> 13</label><label><input type="checkbox"> 23</label></fieldset>
 <div style="display:flex;flex-wrap:wrap;gap:1.25em;align-items:center"><svg viewBox="0 0 245 210" width="245" height="210" role="img" aria-label="Signed graph on four sites"></svg><div style="min-width:190px;flex:1"><strong>Aggregate trace powers</strong><div id="powers"></div><strong>Isolated triangle signs</strong><div id="triads"></div><p id="collision" aria-live="polite"></p></div></div><small>Choose any label below to compare another graph. Each button gives the signs on triangles 012, 013 and 023 in order.</small><div id="matches" style="display:flex;flex-wrap:wrap;gap:5px;margin-top:10px"></div>`
 const el=s=>card.querySelector(s),ch=[...card.querySelectorAll('input')],v=[[122,111],[122,19],[28,185],[216,185]]
 function update(){
  let bits=ch.map(i=>+i.checked),g=fourData.find(([k,c])=>c.some(b=>b.join('')===bits.join('')))
  const sign=c=>c?'−':'+'
  const pairs=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]]
  el('svg').innerHTML=pairs.map(([i,j],k)=>{
   const neg=bits[k-3]
   return '<line x1="'+v[i][0]+'" x2="'+v[j][0]+'" y1="'+v[i][1]+'" y2="'+v[j][1]+'" stroke-width="3" stroke="'+(neg?'#b84a28':'#257169')+'" stroke-dasharray="'+(neg?'7 5':'none')+'"/>'
  }).join('')+v.map(([x,y],i)=>'<circle cx="'+x+'" cy="'+y+'" r="15" fill="#143e42"/><text x="'+x+'" y="'+(y+5)+'" text-anchor="middle" fill="white" font-family="system-ui" font-size="14">'+i+'</text>').join('')
  el('#powers').textContent=g[0].join('  ·  ')
  el('#triads').textContent=['012','013','023'].map((l,i)=>l+'  '+sign(bits[i])).join('   /   ')
  el('#collision').textContent=g[1].length===1?'This aggregate identifies one labeled record.':'Six labeled records agree at every pulse time. The isolated triangles distinguish them.'
  el('#matches').replaceChildren()
  for(let [_,set] of fourData)for(let b of set){
   let item=document.createElement('button')
   item.textContent=b.map(sign).join(' ')
   item.style.cssText='display:inline-block;position:static;cursor:pointer;padding:5px 10px;font:600 15px monospace;border:1px solid #146459;border-radius:4px;color:#174743;background:'+(set===g[1]?'#bbd8cd':'white')
   if(b.join('')===bits.join('')){item.style.background='#15473e';item.style.color='white'}
   item.onclick=()=>{ch.forEach((x,i)=>x.checked=!!b[i]);update()};el('#matches').append(item)
  }
 }
 ch.forEach(x=>x.onchange=update);update();a.querySelector('h1').after(card)
}
