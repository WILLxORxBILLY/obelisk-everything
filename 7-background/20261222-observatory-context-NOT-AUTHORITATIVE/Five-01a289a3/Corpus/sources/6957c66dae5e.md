# Which executable transports respect composition?

[Lean proofs](Composition.lean) · [Verification](composition.log) · [Prior circuit](Permissions.md)

**The history product admits an executable reflection. Compatibility with the next mixed write, together with implementation by the same writes, selects exactly the identity and both three-cycles.**

## Two laws

Use the 16-state register of Persistent.lean. Write a history as (v,k) with visible label v and two bits packed as 0,1,2,3. The old update uses Δ(v,w) = χ(v,w) + 2χ(v,Rw), with R cycling A,B,C. Products are chronological and ⊕ denotes XOR.

    (v,k) · (w,l) = (v ⊕ w,k ⊕ l ⊕ Δ(v,w))
    W(p,a,b) = p · (F(a,b),0)

The first equation composes existing histories. The second specifies how raw inputs enter. The Lean checks associative and elementary connect them to the previous circuit.

Let T act on histories and f act on labels. Product preservation means T(p · q) = T(p) · T(q). Preserving the next mixed write means

    T(W(p,a,b)) = W(T(p),f(a),f(b)).

Because F(a,a)=a this tests every fresh letter. It is an extra requirement if only the history product is given. It is intrinsic if transport means preserving the operation with its fresh inputs. It applies to the completed program, even if intermediate stages fail it.

## Two reflections

Let s exchange B and C. The map (v,k) ↦ (s(v),k ⊕ 2[v≠0]) preserves the product and fixes every closed record. It changes each fresh active letter. Writing A from blank then transporting gives (A,2). Transporting blank then writing A gives (A,0).

This reflection is executable. Follow the prior 1,610 writes with 20 more. A double write into x from r and A toggles bit 2 precisely when r is active. For each t in A,B,C, write F(x,t) into r, apply the double write with t, then undo the first write with three more copies. The four tests see r and the three values r ⊕ F(x,t). For inactive x all are identical. For active x they exhaust the labels, with three active. Scratch returns exactly. See fixedReflection and executableReflection.

Even the mixed law in isolation admits the abstract reflection (v,k) ↦ (s(v),shear(k)), exchanging hidden values 1 and 3. It preserves fresh letters as a set but exchanges two closed histories. See reflection.

## The combined law

Every actual write reads visible labels and adds an increment independent of the old hidden bits. Thus an initial hidden offset passes unchanged through any fixed program. This holds across stages with prescribed read-only controls, even with scratch changed between stages. See stable and unchanged.

ABC from blank ends at (0,1), as do its cyclic reorderings. All reversed listings give (0,3). If T takes blank to (0,k), the original triangle followed by T ends at (0,k ⊕ 1). The mixed law equates this with the transported letters starting at (0,k). A transposition would give (0,k ⊕ 3), impossible.

Conversely the previous exchange with control B followed by control A implements A→B→C→A with both scratch histories restored. Repeating gives the inverse. Both obey the mixed law. See exactMixed.

The model uses the existing persistent register. Replacing R by its inverse recodes the bits by shear because the three comparison bits sum to zero. The result therefore selects no preferred direction. It cannot derive the register itself from two fields. Reflection here permutes active labels and has no assumed relation to spatial reversal of ports.

Run `sh composition.sh` here. It creates a local Persistent.olean and checks both Lean files.
