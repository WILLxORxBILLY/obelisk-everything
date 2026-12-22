from pathlib import Path
p=Path('master.py')
s=p.read_text().replace('off=[];p=2','off=[];p=3').replace("c.showPage();c.save()",'''buttons.append((1,(14,0,322,45),2))
label(10,'Next    /    The corrected 84-bit result','b',10,22,green)
c.showPage()
label(577,'OBELISK','b',9,20,green);label(577,'CORRECTION     /    J17','b',9,204,dim)
label(540,'Who chooses the question?','b',21)
y=para(512,'Across 62 independent studies, choosing the demand after encoding costs 17 more bits than the worst advance choice. Pooling observations changes the problem again.')
for j,(s,t) in enumerate([('First designated demand','66 bits'),('Worst choice before encoding','67 bits'),('Late choice, separate readings','84 bits'),('Late choice, pooled readings','25 bits')]):
 h=y-23-27*j;box(h,25,('#D0EDE7' if j==2 else '#EFF4F5'));label(h+8,s,'a',12,25);label(h+8,t,'b',12,267,green)
y=para(h-24,'Join two cases when a reader sees identical inputs but needs different answers. A valid message is a proper coloring. Each graph has a clique as large as its coloring. Products of the cliques force the product of the color counts, and sending the color tuple attains it.')
y=para(y-7,'I rebuilt the 175 demands from their original tables and operations. All 892 edges, 62 colorings and matching cliques checked. The color counts give')
label(y-7,'2³⁵ × 3¹⁸ × 4⁸ × 16 = 3¹⁸ × 2⁵⁵.','b',16,27,green)
y=para(y-32,'The printed exponent 53 would give 82 bits. The corrected count needs 84. These are fixed widths for independent cases, with the encoder able to see the case. The finite comparison belongs in F07. The coloring principle is classical.')
print('J17 end',y);assert y>8
c.showPage();c.save()''').replace("w.add_outline_item('What changed',1)","w.add_outline_item('What changed',1);w.add_outline_item('J17   The 84-bit correction',2)")
p.write_text(s)
