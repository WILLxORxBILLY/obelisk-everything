function fieldLab(a){
 const box=document.createElement('section')
 box.className='box'
 box.innerHTML=`<h2>What changes when evidence stops?</h2><p>Both views project the actual 192 tile coordinates onto the same three orthonormal directions. They come from the first three footprint columns by QR decomposition. The full state has 24 reachable directions.</p><label>Sequence <select id="seq"><option>96 observations · posterior mean</option><option>474 steps · fixed evidence</option></select></label><canvas width="1000" height="590" style="width:100%;max-width:720px;display:block" aria-label="Projected field trajectory"></canvas><label>Step <input type="range" id="step" min="0" value="36" max="96"></label><label>Rotate <input type="range" min="0" max="360" id="rot" value="30"></label><output></output><p><small>The teal line connects successive states. The end dot marks the selected step. The second sequence starts from a separate initial field and holds all 96 observations fixed.</small></p>`
 const g=s=>box.querySelector(s),c=g('canvas'),ctx=c.getContext('2d')
 function render(){
  const w=+g('#seq').value.startsWith('474'),row=paths3d[w],n=+g('#step').value,t=g('#rot').value*Math.PI/180,cos=Math.cos(t),sin=Math.sin(t)
  const scale=Math.max(...row.map(r=>Math.hypot(...r.slice(0,3))))*1.09
  function loc([x,y,z]){
    let i=cos*x+sin*y,j=cos*y-sin*x
    return [500+275*i/scale,290-265*(.88*z+.47*j)/scale]
  }
  ctx.clearRect(0,0,1000,590);ctx.font="22px system-ui"
  function draw(line,color,width){
   ctx.lineWidth=width;ctx.strokeStyle=color;ctx.beginPath()
   line.forEach((pt,i)=>ctx[i?'lineTo':'moveTo'](...loc(pt)));ctx.stroke()
  }
  for(let k=0;k<3;k++){
   let xyz=[0,0,0];xyz[k]=scale*.88
   draw([xyz.map(x=>-x),xyz],'#b4c7c3',1.6)
   let [x,y]=loc(xyz);ctx.fillStyle='#526566';ctx.fillText('q'+(k+1),x+6,y)
  }
  draw(row.slice(0,n+1),'#12756b',3)
  for(let i=0;i<=n;i++){
   ctx.beginPath();ctx.arc(...loc(row[i]),i===n?9:2.2,0,Math.PI*2);ctx.fillStyle=i===n?'#bc4a21':'#10756c';ctx.fill()
  }
  const r=row[n],norm=Math.hypot(...r.slice(0,3)),left=Math.sqrt(Math.max(0,r[3]**2-norm**2))
  g('output').textContent='Step '+n+' of '+(row.length-1)+'  ·  Full norm '+r[3].toFixed(6)+'  ·  Projected norm '+norm.toFixed(6)+'  ·  Omitted norm '+left.toFixed(6)
 }
 g('#seq').onchange=()=>{g('#step').max=paths3d[g('#seq').selectedIndex].length-1;g('#step').value=0;render()}
 g('#step').oninput=g('#rot').oninput=render
 a.querySelector('h1').after(box);render()
}
