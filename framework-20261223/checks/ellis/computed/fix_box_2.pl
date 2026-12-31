# Turns BOX.md (df010b17) into the next one: perl -0pi fix_box_2.pl BOX.md
s{(and missed that the rival has 6\.)}{$1 **The loose length and the trace of the cut are settled by the sixty-eighth run (`LOOSE.md`): they came from cutting a cube into six cells and not five.**};
s{- \*\*The cut into cells would leave a trace\.\*\*}{- **The cut into cells would leave a trace,** if a cube is cut into six. (With five cells it leaves none, and the cut itself is as even as the cube, `LOOSE.md`. So the reason above is the one that counts.)};
s{That is a gap\.\n- \*\*And there is a jump\.\*\*}{That is a gap. (Closed by `LOOSE.md`, but for the order of the places where ticks lean.)\n- **And there is a jump.** (Gone with five cells, `LOOSE.md`.)};
