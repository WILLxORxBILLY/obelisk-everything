# Compute supports from the original generators. Label i is mask i-1.
if LoadPackage("smallgrp",false)<>true then Error("requires smallgrp");fi;
SizeScreen([4000,1000]);;
bits:=function(x) return List([0..7],i->QuoInt(x,2^i) mod 2);end;;
rows:=[22,41,73,134,97,146,148,104];;
gens:=List([0..7],i->PermList(List([0..255],x->1+x+2^i*(1-2*bits(x)[i+1])*((bits(rows[i+1])*bits(x)) mod 2))));;
bank:=Group(gens);;
Print("bank ",Size(bank)," ",List(Orbits(bank,[1..256]),Length),"\n");
analyze:=function(G,idx)
local cc,sizes,f,irr,z,j,p,mul,data,ok,mass,deg,raw;
cc:=ConjugacyClasses(G);
sizes:=List(cc,Size);
f:=List(cc,c->256-NrMovedPoints(Representative(c)));
Print("sector ",idx," ",Size(G)," ",Length(cc),"\n");
if idx=0 then for z in cc do Print("class ",Size(z)," ",256-NrMovedPoints(Representative(z))," ",List([0..7],i->(2^i+1)^Representative(z)-1),"\n");od;fi;
irr:=Irr(G);
if not IsIdenticalObj(ConjugacyClasses(G),cc) and not ConjugacyClasses(G)=cc then Error("class order");fi;
deg:=List(irr,x->x[1]);;
if Sum(deg,x->x^2)<>Size(G) then Error("bad degree sum");fi;
for j in [0..7] do
 p:=List(f,x->x^j);
 mul:=List(irr,x->Sum([1..Length(cc)],i->sizes[i]*p[i]*ComplexConjugate(x[i]))/Size(G));
 if not ForAll(mul,x->IsInt(x) and x>=0) or mul*deg<>256^j then Error("invalid character");fi;
 data:=SortedList(List([1..Length(irr)],i->[deg[i],mul[i]]));
 mass:=Sum(Filtered(data,x->x[2]>0),x->x[1]^2);
 Print("row ",idx," ",j," ",mass," ",data,"\n");
od;
end;;
analyze(bank,0);
analyze(Stabilizer(bank,2),1);
analyze(Stabilizer(bank,10),9);
QUIT;
