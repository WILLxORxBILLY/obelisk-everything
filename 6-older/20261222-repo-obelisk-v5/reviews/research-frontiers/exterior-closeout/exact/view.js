
const canvas=document.querySelector('canvas'), ctx=canvas.getContext('2d');
const test=document.querySelector('#test'), angle=document.querySelector('input'), result=document.querySelector('#result');
function project([x,y,z]) {
  const a=Number(angle.value)*Math.PI/180;
  const u=y*Math.cos(a)-z*Math.sin(a), v=y*Math.sin(a)+z*Math.cos(a);
  return [335+175*u-105*v, 254-166*x+47*u+65*v];
}
function line(p,q,color,width=1.6) {
  ctx.beginPath();ctx.moveTo(...project(p));ctx.lineTo(...project(q));ctx.strokeStyle=color;ctx.lineWidth=width;ctx.stroke();
}
function draw() {
  ctx.clearRect(0,0,720,390);
  const origin=[0,0,0], odd=test.value==='odd';
  const directions=odd?['Common even write','Cap packet','Outside packet']:['Common midpoint direction','Endpoint-kernel direction','Perpendicular direction'];
  const axes=[[1.2,0,0],[0,1.2,0],[0,0,1.2]];
  ctx.font='16px system-ui';
  axes.forEach((end,i)=>{
    line(origin,end,'#9daaa2');
    const [x,y]=project(end);ctx.fillStyle='#23382e';
    ctx.fillText(directions[i],x+(i===2?-115:8),y-8);
  });
  if(!odd) line(origin,[0,-1.2,0],'#9daaa2');
  const dComponent=.3247383529/Math.sqrt(.7784081732);
  const commonComponent=Math.sqrt(1-dComponent*dComponent);
  const u=Math.sqrt(.999), v=Math.sqrt(.001);
  const states=odd?[[u,v,0],[u,0,v]]:[[commonComponent,-dComponent,0],[commonComponent,dComponent,0]];
  states.forEach((state,i)=>{
    const color=i?'#6451a4':'#087a61';line(origin,state,color,2.6);
    const [x,y]=project(state);ctx.fillStyle=color;ctx.beginPath();ctx.arc(x,y,4,0,2*Math.PI);ctx.fill();
  });
  ctx.fillStyle='#087a61';ctx.fillText(odd?'Cap packet: mass 0.001':'Pure 13: cap mass 0',35,333);
  ctx.fillStyle='#6451a4';ctx.fillText(odd?'Outside packet: mass 0':'Reflected 13: cap mass above 0.0007162',35,361);
  result.textContent=odd?
    'The packet directions depend on the frozen reference. Their linear terms vanish on both detector outputs; the common reference-offset record fits both preparations.' :
    'The normalized reflection preserves both endpoint totals. The certified pulse distinguishes all qualifying pairs in the six-mode span.';
}
angle.addEventListener('input',draw);test.addEventListener('change',draw);draw();
