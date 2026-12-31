function rotate(svg,redraw){
 let p=null;
 svg.onpointerdown=e=>{p=[e.clientX,e.clientY];svg.setPointerCapture(e.pointerId)};
 svg.onpointermove=e=>{if(!p)return;yaw+=(e.clientX-p[0])/120;tilt+=(e.clientY-p[1])/120;p=[e.clientX,e.clientY];redraw()};
 svg.onlostpointercapture=svg.onpointerup=svg.onpointercancel=()=>p=null;
 svg.onkeydown=e=>{if(!e.key.startsWith('Arrow'))return;e.preventDefault();yaw+=({ArrowLeft:-.13,ArrowRight:.13}[e.key]||0);tilt+=({ArrowDown:.13,ArrowUp:-.13}[e.key]||0);redraw()}
}
