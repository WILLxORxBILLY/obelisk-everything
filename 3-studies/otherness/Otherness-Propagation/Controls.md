# Which menus force joint irreducibility?

Work over the binary field with a nondegenerate alternating form $B$. A menu $M$ controls exchanges $E_q(x)=x+B(x,q)q$. Discard zero controls. Connect two remaining controls when they pair to one, equivalently when their exchanges fail to commute.

**There is no proper nonzero subspace stable under every allowed exchange exactly when the controls span and this graph is connected.** No dimension or finiteness bound is needed. Connectivity means that every pair of vertices can be joined. Under this convention a zero space satisfies both sides.

The proof starts with a single subtraction. If $x$ belongs to a stable subspace $W$ and pairs positively with $q$, then $E_q(x)-x=q$ belongs to $W$. Thus any control in $W$ brings in its whole component. With a spanning menu every nonzero $x$ meets a control by nondegeneracy, and connectivity forces $W$ to contain a generating set. Conversely the span of any union of components is stable. A component omitted from that union is orthogonal to its span. A nonempty disconnected menu therefore supplies a proper nonzero stable span. If no nonzero controls exist, every line is stable and a nonzero alternating nondegenerate space has a proper line.

**All stable spaces.** With generation alone, take the controls lying in $W$ and let their span be $U$. The remaining controls span an orthogonal complement $R$, and the two spans sum directly to the whole space. A vector in $W$ splits into a vector in $U$ and one in $R$ still in $W$. This latter vector pairs to zero with every control. For the included controls this follows by orthogonality, and for the excluded controls by the subtraction argument. Hence $W=U$. The choice of components is unique.

**Rigidity.** If a linear map $A$ commutes with each named exchange, choose $x$ with $B(x,q)=1$ for a nonzero control $q$. Commutation gives $Aq=B(Ax,q)q$. Thus each control is killed or fixed. With generation, $A^2=A$, so an injective $A$ is identity even when the graph is disconnected. Joint irreducibility further forces every nonzero commuting linear map to be injective because its kernel is stable.

These results concern a family of operations. They do not select a schedule or imply that any particular word acts irreducibly. For example two paired axes in one binary plane meet both tests, while the word that repeats the first exchange twice acts as identity. A symmetry that permutes the menu also need not commute with every named exchange.

Controls.lean is standalone. Native.lean additionally imports the earlier Transvection module to check that the operations agree by definition and identify the graph with pairwise noncommutation. Run bash verify.sh with the pinned v6 checkout. The log reports standard kernel replay and the axiom audit.
