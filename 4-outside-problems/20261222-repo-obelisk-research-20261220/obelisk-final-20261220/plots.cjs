function plot(title,desc,limit,high,xticks,yticks,f,g,xname,yname,red,green,end=false) {
 const X=a=>Math.round(60+a*407/limit),Y=b=>Math.round(226-b*194/high),path=h=>Array.from({length:121},(_,i)=>[X(limit*i/120),Y(h(limit*i/120))].join(',')).join(' ')
 return '<figure><h4>'+title+'</h4><svg viewBox="0 0 510 286" role="img" aria-label="'+desc+'"><text x="15" y="15">'+yname+'</text>'+
 yticks.map(y=>'<path stroke="#c7d5d3" d="M60 '+Y(y)+'H467"/><text x="50" y="'+(Y(y)+4)+'" text-anchor="end">'+y+'</text>').join('')+
 xticks.map(([x,n])=>'<text x="'+X(x)+'" y="246" text-anchor="middle">'+n+'</text>').join('')+
 '<text x="267" y="274" text-anchor="middle">'+xname+'</text><polyline fill="none" stroke="#007965" stroke-width="5" points="'+path(f)+'"/><polyline fill="none" stroke="#bb5224" stroke-dasharray="7 5" stroke-width="3" points="'+path(g)+'"/>'+
 (end?[[0,f(0)],[0,g(0)],[limit,0]].map(([x,y])=>'<circle fill="white" stroke="#3c5358" r="4" cx="'+X(x)+'" cy="'+Y(y)+'"/>').join(''):'')+
 '</svg><figcaption><b style="color:#007965">━━ '+green+'</b><br><b style="color:#a9431c">┄┄ '+red+'</b><p>'+desc+'</p></figcaption></figure>'
}
module.exports='<div class="plots">'+plot('B03a · Distance exponent','Both curves meet at c = 1. The upper limit for unrestricted stabilizers is still open. Endpoints show limits.',Math.SQRT2,1,[[0,'0'],[.5,'½'],[1,'1'],[Math.SQRT2,'√2']],[0,.25,.5,.75,1],x=>1-x*x/2,x=>Math.min(.5,1-x*x/2),'c = k / √log₂ n in the limit','log d / log n in the limit','Ordinary HGP optimum','CSS construction',true)+plot('11 · The price of a binary release','The triangle uses the full selector menu. Points at integer horizons are joined for readability. Fixed-width bits round upward.',19,22,[[0,'1'],[4,'5'],[9,'10'],[14,'15'],[19,'20']],[0,5,10,15,20],x=>Math.log2(3),x=>Math.log2(2+2**(x+2)),'Horizon T, commands','log₂ required dimension','Two-symbol release','Three-symbol release')+'</div>'
