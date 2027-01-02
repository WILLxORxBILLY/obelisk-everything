# Optional GAP character data refresh. Run in report-34 with GAP and CTblLib.
if LoadPackage("ctbllib") <> true then Error("CTblLib needed");fi;
export34 := function()
 local a,t,s,low,psi,parts,v,d,pp,small,chars;
 a:=CharacterTable("O8+(2)"); t:=CharacterTable("2^2.O8+(2)");
 low:=Filtered(Irr(t),x->x[1]>1 and x[1]<16);
 psi:=Filtered(Irr(t),x->x[1]=50);
 if Length(psi)<>1 or Length(low)<>3 then Error("input");fi;
 parts:=[];
 for v in low do
  if not ForAll(v,IsInt) then Error("expected integer values");fi;
  Add(parts,List([0..4],d->ScalarProduct(psi[1],v^d)));
 od;
 s:=OutputTextFile("inputs/characters.json",false);
 SetPrintFormattingStatus(s,false);
 PrintTo(s,"{\n\"source\":\"GAP CTblLib 2^2.O8+(2)\",\n\"simpleDegrees\":",List(Irr(a),x->x[1]),
 ",\n\"coverDegrees\":",List(Irr(t),x->x[1]),",\n\"sizes\":",SizesConjugacyClasses(t),
 ",\n\"small\":",List(low,ValuesOfClassFunction),
 ",\n\"fifty\":",ValuesOfClassFunction(psi[1]),",\n\"checks\":",parts,"\n}\n");
 CloseStream(s);
end;;
export34();
QUIT;
