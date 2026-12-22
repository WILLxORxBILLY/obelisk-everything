To get to the absolute bottom of this, we must discard analogies and look at the formal, syntactic, and structural mechanisms Gödel used.

We will reconstruct the architecture of a formal system $\\mathcal{F}$ (like **First-Order Peano Arithmetic**) to see precisely how the variables entangle, where the information leak happens, and how the "eternal residual" is forced by the structural geography of the system itself.

## ---

**1\. The Core Architecture of $\\mathcal{F}$**

A formal system $\\mathcal{F}$ consists of a language $\\mathcal{L}$, a set of axioms $\\mathcal{A}$, and a set of rules of inference $\\mathcal{R}$.

> 1. **The Syntax ($\\mathcal{L}$):** The symbols $\\{0, S, \+, \\times, \=, \\neg, \\land, \\forall, x, y, \\dots\\}$, where $S$ is the successor function (e.g., $S(0) \= 1$).  
> 2. **The Axioms ($\\mathcal{A}$):** A recursive set of foundational strings. For example:  
>    $$\\forall x \\neg(S(x) \= 0)$$  
> 3. **The Proof Relation ($\\mathcal{R}$):** A purely mechanical, algorithmic check. We say a sequence of strings $P \= (A\_1, A\_2, \\dots, A\_n)$ is a **formal proof** of a theorem $T$ (where $A\_n \= T$) if every string $A\_i$ is either an axiom in $\\mathcal{A}$ or follows from previous strings via a rule of inference like *Modus Ponens*.

Crucially, the relation $\\text{Proof}\_{\\mathcal{F}}(P, T)$—which asserts *"the sequence of strings $P$ is a valid proof of string $T$ under the rules of $\\mathcal{F}$"*—is **entirely decidable**. A computer program can check it line-by-line with 100% certainty.

## ---

**2\. The Mechanics of the Leak: Arithmetization**

The orthogonal model collapses because of **diagonalization**. To make a formal system talk about its own structure, Gödel mapped the entire syntactic universe ($\\mathcal{L}$) injectively into the natural numbers ($\\mathbb{N}$).

Every symbol gets a unique number, and every formula gets a unique **Gödel Number** $\\ulcorner \\phi \\urcorner$ via prime factorization:  
$$\\text{If } \\neg \\to 1, \\, ( \\to 2, \\, x \\to 3, \\, \\dots \\text{ then } \\ulcorner \\neg(x) \\urcorner \= 2^1 \\times 3^2 \\times 5^3 \\times 7^\\dots$$

Because of this mapping, statements *about* proofs become statements *about* arithmetic operations:

| Syntactic Reality (Metatheory) | Arithmetized Reality (Inside the System) |
| :---- | :---- |
| "$P$ is a valid proof of the theorem $T$." | $\\text{Proof}\_{\\mathcal{F}}(p, t)$, where $p \= \\ulcorner P \\urcorner$ and $t \= \\ulcorner T \\urcorner$. |

Because $\\text{Proof}\_{\\mathcal{F}}(p, t)$ is a primitive recursive relation, it can be **expressly defined inside the arithmetic of $\\mathcal{F}$**.

We then define the **Provability Predicate**:  
$$\\text{Prov}\_{\\mathcal{F}}(t) \\equiv \\exists p \\, \\text{Proof}\_{\\mathcal{F}}(p, t)$$  
*(Translation: "There exists a number $p$ that codes for a valid proof of the formula coded by $t$.")*

## ---

**3\. The Diagonal Lemma (The Creation of $\\epsilon$)**

To force the residual into existence, Gödel used the **Diagonal Lemma** (a generalized form of Cantor's diagonal argument).

For *any* formula $B(x)$ with one free variable, there exists a sentence $G$ such that the system $\\mathcal{F}$ can prove their logical equivalence:  
$$\\mathcal{F} \\vdash G \\leftrightarrow B(\\ulcorner G \\urcorner)$$

If we intentionally feed the *negation of the provability predicate* ($\\neg \\text{Prov}\_{\\mathcal{F}}(x)$) into this lemma as our $B(x)$, the system generates a specific sentence $G$ (the Gödel sentence) that satisfies:  
$$\\mathcal{F} \\vdash G \\leftrightarrow \\neg \\text{Prov}\_{\\mathcal{F}}(\\ulcorner G \\urcorner)$$

This is a structural identity. Within the mathematical fabric of $\\mathcal{F}$, **the sentence $G$ is literally equivalent to the assertion that its own Gödel number cannot be found in the image of the proof relation.**

## ---

**4\. The Formal Breakdown of the Residual ($\\epsilon \> 0$)**

Now we test the system's output against semantic truth ($\\mathbb{N} \\models G$). Assume $\\mathcal{F}$ is consistent (it cannot prove a contradiction).

## **Case A: Can $\\mathcal{F}$ prove $G$?**

> * If $\\mathcal{F} \\vdash G$, then there must exist a real proof $P$.  
> * Therefore, the number $p \= \\ulcorner P \\urcorner$ exists, meaning $\\text{Proof}\_{\\mathcal{F}}(p, \\ulcorner G \\urcorner)$ is arithmetically true.  
> * Because the relation is true, $\\mathcal{F} \\vdash \\text{Prov}\_{\\mathcal{F}}(\\ulcorner G \\urcorner)$.  
> * But by definition, $G$ means $\\neg \\text{Prov}\_{\\mathcal{F}}(\\ulcorner G \\urcorner)$. So if the system proves $G$, it also proves $\\neg \\text{Prov}\_{\\mathcal{F}}(\\ulcorner G \\urcorner)$.  
> * This means $\\mathcal{F}$ proves both $\\text{Prov}\_{\\mathcal{F}}(\\ulcorner G \\urcorner)$ and $\\neg \\text{Prov}\_{\\mathcal{F}}(\\ulcorner G \\urcorner)$, making it **inconsistent**.  
> * **Conclusion:** If $\\mathcal{F}$ is consistent, $\\mathcal{F} \\nvdash G$ (it cannot prove $G$).

## **Case B: Can $\\mathcal{F}$ prove $\\neg G$?**

> * If $\\mathcal{F} \\vdash \\neg G$, then by structural equivalence, it proves $\\text{Prov}\_{\\mathcal{F}}(\\ulcorner G \\urcorner)$.  
> * This means the system asserts *"a proof for $G$ exists."*  
> * If the system is **$\\omega$-consistent** (meaning it doesn't falsely claim an integer exists with a certain property when no such integer actually does), it cannot falsely claim a proof number $p$ exists.  
> * Thus, a proof of $G$ must actually exist, meaning $\\mathcal{F} \\vdash G$.  
> * Once again, the system would prove both $G$ and $\\neg G$, collapsing into inconsistency.  
> * **Conclusion:** $\\mathcal{F} \\nvdash \\neg G$ (it cannot prove $\\neg G$).

## **The Verdict**

Because $\\mathcal{F} \\nvdash G$, we know from the outside (the metatheory) that **$G$ is a true statement**. Why? Because $G$ says *"I am unprovable,"* and we just proved that it is, in fact, unprovable.

Therefore, $G$ is **True** but **Unprovable**.

## ---

**The Final Geometric/Topological Intuition**

Why does this happen? It comes down to **information density and mapping**.

The set of all semantic truths about natural numbers ($\\text{Th}(\\mathbb{N})$) is dense and un-axiomatizable. The set of all theorems that can be generated by a discrete, recursive set of axioms ($\\mathcal{A}$) is merely a **recursively enumerable set**—a countable list generated by a mechanical clock.

When you use Gödel numbering, you create a semantic feedback loop. The rules of inference ($\\mathcal{R}$) can only move horizontally along paths laid out by the axioms. But the diagonalizing function moves **transversally** across those paths.

`Axiom Paths (Horizontal)  ========================> (Proved Theorems)`  
                                   `\`  
`Transversal Diagonalization         \---> [True but Unprovable Sentences (G)]`  
`(The Information Leak)`

The "eternal residual" $\\epsilon$ is the geometric distance between the horizontal reach of your mechanical proof engine and the infinite, vertical expanse of semantic truth. No matter how many horizontal lines you add, you can never fill the two-dimensional space of truth.

To go even deeper, we can look at the **Löb's Theorem** (which formalizes what happens if a system tries to believe its own soundness) or **Tarski's Undefinability Theorem** (which proves that "Truth" can never be defined using the syntax of the language it belongs to). Where shall we point the lens?