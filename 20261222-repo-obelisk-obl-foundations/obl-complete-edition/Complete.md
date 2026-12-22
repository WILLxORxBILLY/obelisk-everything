# Obelisk · From a distinction to a continuing expression

## Where the assumptions begin

**Begin with a question.** If I keep only the answer I just obtained, what could I still answer tomorrow? That is the link between a bit, a proof, a memory, and a continuing expression.

Choose a pair a and b. A comparison tells us whether they register a difference. Holding one of them fixed gives a question. Asking whether two answers differ gives another question. From there we can build programs, prove what information they require, and ask what part of their history a successor must keep.

### Four kinds of statement

* **Supplied.** A premise, an actual reading or an available operation. Identify where it came from.
* **Derived.** A conclusion follows under named premises. Ask what would fail if one premise were removed.
* **Chosen.** An execution rule, cost, interpretation or commitment that the equations alone leave open.
* **Demonstrated.** A particular construction has been run or checked within a recorded scope. Check whether that scope includes the intended use.

Two phrases record the original intuition, **“it is just charge and otherness”** and **“the dualities emerge.”**

The theoretical question is how little we can assume while still obtaining everything the system needs.

### 1. Existence

Something is available.

**U={available items}**

An item does not need an internal description, coordinates, dimensions, constituent parts, or a preexisting identity in some universal classification system.

It can be specified entirely through its relationships.

**In plain English**  
 Something exists that can participate in a distinction. We haven't yet assumed what that something is made of.

> **F1 · Supplied**  
> A finite example starts with two named items a and b. Their names let us refer to them. Their behavior comes from the comparison table. The application must tell us how it obtained the table.

### 2. Otherness

Introduce a comparison.

**D:U × U → {0,1}**

Two things can be compared, producing one of two outcomes.

The comparison model currently takes three conditions.

| Condition | Mathematical statement | Plain English |
|---|---|---|
| Self-silence | D(a,a)=0 | Nothing is other to itself. |
| Reciprocity | D(a,b)=D(b,a) | Otherness is mutual. |
| Witnessed positivity | ∃ a,b:D(a,b)=1 | At least one actual distinction exists. |

This is the first meaningful relational structure.

We have yet to introduce space, time, movement, memory, arithmetic, a graph, a computer or an observer.

An important foundational qualification remains. Whether positivity alone can ultimately account for reciprocity, self-silence and binary comparison is a deeper theoretical question. The current mathematical development explicitly assumes them.

> **F2 · Assumptions**  
> Use rows 01 and 10 in the order a,b. The diagonal is silent, exchanging the inputs changes nothing, and the off-diagonal supplies a positive witness. A one-item universe with a silent diagonal cannot witness positivity. Mere existence therefore cannot give this model.

### 3. The query

Fix one participant in a comparison and leave the other open.

**qₐ(x)=D(a,x)**

We have just transformed a relationship into a question.

**In plain English**  
 Take something that exists and ask how everything else relates to it.

The fixed participant is the **anchor**. The thing supplied to it is the **probe**. The resulting bit is the **reading**.

The collection of readings across all available probes is the **profile**.

| Concept | Meaning |
|---|---|
| Item | Something available for comparison |
| Anchor | The reference against which something is compared |
| Probe | The argument supplied to a query |
| Query | A computation awaiting an argument |
| Reading | The outcome of applying a query |
| Profile | Everything the query can distinguish across its domain |

This gives us the fundamental semantic object of Obelisk.

**q:X → {0,1}**

**The core has one kind of computational expression, a query.**

> **D1 · F3 · Definition**  
> Fix a and read its row. Its value on b is one. If the available probes change, compute a new profile. One reading never establishes the rest of a row.

## How the four distinctions arise

### 4. Recursive otherness

Once two queries exist, we can ask whether their answers differ.

**other(p,q)(x)=p(x) ⊕ q(x)**

Use this expression in `.obl`.

```obl
other(p,q)
```

This construction can be applied recursively to its own products.

```obl
other(a,b)

other(other(a,b),c)

other(other(a,b),other(c,d))
```

**In plain English**  
 We can distinguish things, distinguish their distinctions, distinguish the resulting distinctions, and continue indefinitely in construction depth.

This is the first recursive machinery of the language.

> **D2–D3 · F4 · Constructor**  
> Apply XOR at matching arguments. A row for Tuesday and a row for Wednesday need an explicit correspondence before mathematical combination has an observational interpretation.

### 5. The four distinctions

Take two positively related items, a and b.

Their queries are:

**A=D(a,-), B=D(b,-)**

Evaluate them on the two original items.

| Expression | Probe a | Probe b | Profile | Conventional name |
|---|---:|---:|---|---|
| A | 0 | 1 | `01` | IS |
| B | 1 | 0 | `10` | ISN'T |
| [A,B] | 1 | 1 | `11` | BOTH |
| [A,A] | 0 | 0 | `00` | NEITHER |



**The four distinctions emerge from a positive pair and recursive disagreement.**

We did not need to declare four fundamental substances, four separate truth values or four primitive operations.

The names are conventional and relative to the selected frame. Additional probes can reveal distinctions invisible in that frame.

> **F5 · Derived**  
> In the selected frame a reader can distinguish all four patterns. At a new probe c, both anchors could answer zero. Their sum then answers zero too. The local pattern 11 gives no global constant one.

### 6. Charge

Charge is the relational character an expression exhibits under comparison.

In the elementary four-distinction realization, it can be represented by those two-bit coordinates.

```text
             BOTH
              11
             /  \
            /    \
          01      10
          IS     ISN'T
            \    /
             \  /
              00
            NEITHER
```

**In plain English**  
 Charge describes how something participates in the system of distinctions surrounding it.

The general profile can contain substantially more information than these elementary two coordinates.

> **D6 · F5 · Interpretation**  
> Keep the selected pair and naming convention with any charge label. Exchanging the two reference probes exchanges 01 and 10. The comparison itself is unchanged. A physical charge would require another interpretation.

### 7. Fusion

Fusion is recursive otherness considered as an operation on profiles.

**p+q=p ⊕ q**

| + | NEITHER | IS | ISN'T | BOTH |
|---|---|---|---|---|
| **NEITHER** | NEITHER | IS | ISN'T | BOTH |
| **IS** | IS | NEITHER | BOTH | ISN'T |
| **ISN'T** | ISN'T | BOTH | NEITHER | IS |
| **BOTH** | BOTH | ISN'T | IS | NEITHER |

Several laws immediately follow.

**a+a=0**

**a+0=a**

**a+b=b+a**

**(a+b)+c=a+(b+c)**

**In plain English**  
 Distinctions combine. Identical contributions cancel. The zero profile follows by taking the disagreement of a query with itself.

This gives us neutrality, cancellation, composition and a binary linear algebra through the same operation.

> **F6–F7 · Derived**  
> XOR of two identical readings erases their common value. For historical evidence the program still contains two uses, even when its output is zero.

### 8. Pairing

We also need to compare things that have themselves been constructed through fusion.

The comparison extends bilinearly.

**B(a+b,c)=B(a,c) ⊕ B(b,c)**

On the elementary plane,

**B(u,v)=u₁v₂ ⊕ u₂v₁**

**In plain English**  
 A constructed expression can itself participate in comparison. Its relationship to another expression follows from the relationships of its constituents.

This is a major architectural step because it closes the comparison system over its own constructions.

After identifying expressions that no available comparison can distinguish, we obtain an alternating, nondegenerate binary comparison space.

That is where the underlying symplectic structure emerges.

> **F8 · Extension**  
> Look at the two coordinates as coefficients in a chosen basis. The pairing of A with B is one. By bilinearity, A+B pairs positively with A and with B and silently with itself. The extension here is to the linear span. A general product query needs its own representation before this comparison applies.

### What is being identified?

Take linear combinations of the original rows. Two different recipes may agree on every available probe. Their difference is then invisible to all those probes. The collection of such invisible differences is called the radical. Identifying recipes that differ only by a member of the radical gives the separated comparison space.

This explains the word *nondegenerate*. Every nonzero class now has some probe that detects it. It also explains *alternating*. Each vector has zero pairing with itself. This step depends on how comparison is extended and on which probes are admitted. It does not equip the space with a distance, a preferred direction of time or an automatic rule for motion.

## The minimal language and its limits

We now have enough to state the theoretical language very compactly.

### 9. The complete recursive grammar

```text
query :=
    input
  | other(query, query)
  | change(query, query)
```

With one external semantic judgment.

```text
recover(record, query)
```



| Primitive | Mathematical operation | Plain English |
|---|---|---|
| `input` | Supplied probe | Obtain an available distinction. |
| `other(p,q)` | XOR | Determine whether two readings disagree. |
| `change(p,q)` | AND | Produce a positive reading when both readings are positive. |
| `recover(R,q)` | Factorization through a record | Determine whether the retained information is sufficient to answer a question. |

There is an important hierarchy here.

- `input` supplies information.
- `other` supplies recursive linear construction.
- `change` supplies nonlinear construction.
- `recover` judges preservation.

`recover` belongs to the judgment system surrounding expressions.

> **D7 · Language**  
> A grammar tells us how to build a legal term. The operator’s meaning tells us how to evaluate it. A judgment asks something about the resulting values. The compatibility dictionary later in this guide specifies the actual spellings.

### 10. Change

**change(p,q)(x)=p(x)q(x)**

Why is it needed?

Recursive disagreement alone generates linear combinations of available readings. It cannot generate every Boolean function of independent inputs.

Change introduces the missing nonlinear capability.

| p | q | `other(p,q)` | `change(p,q)` |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

**In plain English**  
 Change allows one distinction to condition whether another distinction contributes.

There is a geometric realization under a control assumption.

If A,Z form a positive pair, then

**B(pA,qZ)=pq**

The nonlinear operation can therefore be realized through comparison of controlled operands.

The ability to prepare and access those controlled operands is an additional resource. That is why `change` remains a paid operation in the computational model.

> **D5 · F9 · Additional resource**  
> The four cases 00, 01, 10, 11 make a direct test. The XOR of an affine function’s four outputs is zero. The outputs of AND give one. This witnesses exactly the gap that the product closes.

### 11. Ordinary logic emerges

With an available constant one, we obtain the familiar logical operations.

| Operation | Obelisk construction |
|---|---|
| FALSE | `other(a,a)` |
| NOT | `other(unit,a)` |
| XOR | `other(a,b)` |
| AND | `change(a,b)` |
| OR | `other(other(a,b),change(a,b))` |
| NAND | `other(unit,change(a,b))` |
| EQUALITY | `other(unit,other(a,b))` |

Arithmetic follows through composition.

A full binary adder, for example:

```obl
read u = other(a,b)

read sum = other(u,c)

read carry = other(
    change(a,b),
    change(u,c)
)
```

Three input bits, two output bits, two paid products.

The ordinary logical vocabulary can be constructed from the smaller language.

> **F10–F11 · Derived program**  
> The adder below is deliberately written in an easy-to-read form. The worked program in this guide reduces it to one charged product and proves why zero cannot work.

### 12. Computational completeness

There are three distinct levels.

| Level | Capability |
|---|---|
| `input` + `other` | All binary linear combinations of supplied observations |
| Above + `change` | Every function of the observations that is zero at the all-zero reading if that reading occurs |
| Above + available constant one | Every finite Boolean function of jointly available input observations |

There is an important limit on that claim.

If the available inputs cannot distinguish two cases, no amount of computation on those inputs can distinguish them.

And if we additionally supply a growable writable store, a movable head, finite control and an admitted iteration law, we can simulate general tape-machine computation. The prior development contains a Lean-checked conditional construction for this.

**Finite functional completeness is established. General unbounded computation requires the corresponding operational resources.**

> **D5 · F17 · Conditional theorem**  
> On an attained finite input bank, equal inputs must require equal outputs. Without a unit, an attained all-zero input must also require zero. If zero never occurs and at least one reading is available, one can synthesize a unit on the occupied patterns. Infinite iteration has separate requirements.

## All 32 words in working order

The small grammar describes what queries mean. The compatibility dictionary gives people a larger vocabulary to declare a model, write a calculation, ask a question, search for a construction and check a claim. The dictionary itself is versioned. Some words have several forms.

**How to read an entry.** The first sentence says why you would use the word. Each excerpt comes from an actual example in the historical reader. It needs its surrounding declarations. The implementation annotation counts intrinsic change cost in that dictionary. Zero in this field leaves the host work, memory, measurements and search costs untouched. Chapter 5 lists the full surface grammar. The implementation audit records differences between the backends.

**Two names to translate.** In the theory, `input` denotes a supplied leaf, which a file can bind with `read` or express through an anchor. The judgment `recover(R,q)` is tested on finite tables with `covers(R,q)`. Neither `input` nor `recover` is an extra reserved word in this reader.


### Declare a world

#### 01 · `model`

**What world are we working in?** Opens the scope where names, cases and comparisons have meaning. A model about eight preparations makes claims about those preparations. Opening the file grants no permission to act.

~~~obl
model TwoItems {
~~~

[Example line 2](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L2) · Intrinsic change cost 0

#### 02 · `port`

**Where can things meet?** Names a boundary endpoint. Two owners may refer to the same junction without becoming one owner. A coordinate port also needs a valid nonzero direction.

~~~obl
port [a, b]
~~~

[Example line 3](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L3) · Intrinsic change cost 0

#### 03 · `line`

**Which two ends belong together?** Connects distinct endpoints. Two differently written coordinates that specify the same direction may collapse the proposed line. It can be rejected.

~~~obl
line span_ab = line(a, b)
~~~

[Example line 8](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L8) · Intrinsic change cost 0

#### 04 · `case`

**Which possibilities must we cover?** Labels and orders the alternatives against which every column is evaluated. Reordering a single column independently can turn a true claim into a false one.

~~~obl
case [id_run, p2_run]
~~~

[Example line 4](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L4) · Intrinsic change cost 0

#### 05 · `word`

**What ordered operation, including its sign, is being represented?** Stores a signed algebraic word using binary X and Z coordinates and a phase modulo four. Reversing the multiplication order can change the phase while leaving the unsigned coordinates unchanged.

~~~obl
word w_j       = word("X", "Z")
~~~

[Example line 19](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L19) · Intrinsic change cost 0

### Read and construct

#### 06 · `bit`

**Which constant do we need?** Supplies a literal Boolean formula. If the service forbids a constant one, using the token cannot make that resource available.

~~~obl
read which_item  = [bit(0), bit(1)]
~~~

[Example line 30](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L30) · Intrinsic change cost 0

#### 07 · `read`

**What can this expression see?** Names a column or reads a formula input by position. In a real measurement, the receipt also needs to say who observed it and on what preparation.

~~~obl
read read_a      = a
~~~

[Example line 28](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L28) · Intrinsic change cost 0

#### 08 · `compare`

**How do these two items relate?** Declares the original comparison or evaluates the appropriate pairing. A zero can mean two distinct items are silent to each other. It never identifies their source histories.

~~~obl
compare = [[0, 1], [1, 0]]
~~~

[Example line 4](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L4) · Intrinsic change cost 0

#### 09 · `other`

**Do these readings disagree?** XOR gives one precisely when the two bits differ. Repeating an input cancels its value. Both source occurrences still belong in the record.

~~~obl
q_neutral   = other(a, a)
~~~

[Example line 11](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L11) · Intrinsic change cost 0

#### 10 · `change`

**Are both readings positive?** Multiplies the bits and charges one product. This is the first operation needed to express the carry in the adder below.

~~~obl
read v_both = change(r_a, r_b)
~~~

[Example line 15](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L15) · Intrinsic change cost 1

#### 11 · `branch`

**Which value should be returned?** Uses a selector bit to choose a yes or no formula. Equal branches can fold away. In a live program the unselected arm cannot secretly spend a grant or perform a measurement.

~~~obl
f_folded = branch(0, read(1), bit(0))
~~~

[Example line 48](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L48) · Intrinsic change cost 1

### Transform and compose

#### 12 · `turn`

**How does the actor change a target?** If their comparison is one, add the actor to the target. Otherwise keep the target. Repeating a turn with the same actor restores the target.

~~~obl
order_ab = turn(b, turn(a, a))
~~~

[Example line 25](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L25) · Intrinsic change cost 0

#### 13 · `braid`

**How can two factors trade positions while preserving their total action?** The mathematical crossing moves the actor behind the transformed target. Some calls transform an entire register. In the pilot, a silent guarded request leaves both original positions untouched.

~~~obl
reg_p2 = braid(reg_id, [0, 1, 1, 0, 1, 1])
~~~

[Example line 12](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L12) · Intrinsic change cost 0

#### 14 · `produce`

**What contribution does the pair generate?** Return their sum on a positive pairing and the zero profile otherwise. Several inputs may produce that same zero, so undoing this result generally needs more evidence.

~~~obl
q_prod      = produce(a, b)
~~~

[Example line 16](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L16) · Intrinsic change cost 0

#### 15 · `witness`

**What does this triple of lines certify?** Computes a specific algebraic test involving three lines. A zero commutator alone cannot establish the claimed junction. Check endpoint incidence independently. A generic proof witness is a broader idea.

~~~obl
w_star = witness(e_cs, e_ac, e_cb)
~~~

[Example line 20](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L20) · Intrinsic change cost 0

#### 16 · `compose`

**Can these two lines give a new connection?** Try to connect the external ends through a shared junction. Record refusal if the junction or resulting line is invalid. This operator has its own historical cost annotation.

~~~obl
line e_ab = compose(e_ac, e_cb)
~~~

[Example line 24](../fundamental-9d56c052/examples/03_participation_and_wiring.obl#L24) · Intrinsic change cost 1

#### 17 · `compile`

**What is the smallest behavioral machine for this view?** Start by grouping equal observations. Separate groups whenever allowed future actions can tell their members apart. This particular operation computes a state quotient. The Rust compiler also performs many other tasks.

~~~obl
q_turn_a = compile(profiles, v_both, [turn(A)])
~~~

[Example line 18](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L18) · Intrinsic change cost 0

#### 18 · `enact`

**How does the declared signed operation combine with its operand?** Evaluates a signed word operation, including supported inverse or sign behavior. That calculation supplies no authority to contact another owner or operate a device.

~~~obl
word w_j2      = enact(w_j, w_j)
~~~

[Example line 21](../fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl#L21) · Intrinsic change cost 0

### Ask what survives

#### 19 · `covers`

**Is the retained information enough?** Group equal records and look for disagreeing answers. A successful check gives a decoder. A failure gives two cases that would need different answers from the same record.

~~~obl
prove covers(read_a, which_item)
~~~

[Example line 32](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L32) · Intrinsic change cost 0

#### 20 · `force`

**Given this reading, what has to be true?** Restrict attention to matching rows. The target may be fixed at zero, fixed at one, free, or have no matching case. The fourth argument in a judgment requests a particular bit.

~~~obl
prove force(read_a, 1, which_item, 1)
~~~

[Example line 34](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L34) · Intrinsic change cost 0

#### 21 · `switch`

**Could this Boolean constraint system ever turn the switch on?** The specialized test admits off unconditionally. On requires a satisfying assignment for the supplied three-literal clauses. Enumeration distinguishes forced off from free.

~~~obl
prove switch(1, [[1, 1, 1], [-1, -1, -1]])
~~~

[Example line 35](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L35) · Intrinsic change cost 0

#### 22 · `perp`

**Where is every available probe blind?** Find pairs of different rows that agree on all supplied readings. Each pair gives a test that any proposed recoverable answer has to pass.

~~~obl
prove perp([r_a, r_b])
~~~

[Example line 50](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L50) · Intrinsic change cost 0

#### 23 · `cancel`

**Can many rows expose a linear obstruction together?** Find an even set of rows on which every supplied reading has even parity. A target with odd parity on those rows cannot come from XOR and constants alone. A nonlinear construction may still work.

~~~obl
prove cancel([x2, y2], [0, 1, 2, 3])
~~~

[Example line 11](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L11) · Intrinsic change cost 0

#### 24 · `derive`

**Can we actually write a formula for the answer?** Construct a decoder for the target from the supplied readings or show a separating collision. This finite construction can use the candidate’s declared constants. The cheapest circuit is a separate question.

~~~obl
prove derive([r_a, r_b], v_both)
~~~

[Example line 52](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L52) · Intrinsic change cost 0

#### 25 · `reuse`

**Will the record still work after the next action?** Equal current records must agree about permission and lead to equal next records on an admitted action. Otherwise today’s compression destroys tomorrow’s update.

~~~obl
refute reuse(profiles, v_both, [turn(A)])
~~~

[Example line 23](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L23) · Intrinsic change cost 0

#### 26 · `reversible`

**Does the retained machine preserve distinctions both ways?** Check the required view and test that agreement before each named transition is equivalent to agreement afterward. A count of states alone cannot establish this.

~~~obl
refute reversible(profiles, q_prod_a, r_b, [produce(A)])
~~~

[Example line 27](../fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl#L27) · Intrinsic change cost 0

### Test cost and computation

#### 27 · `build`

**Can all requested outputs be constructed within the product budget?** Search for a shared circuit. One paid intermediate can feed several outputs. An exact failed search at a fixed budget rules out that budget in the declared model.

~~~obl
refute build([x2, y2], [xy2], 0)
~~~

[Example line 13](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L13) · Intrinsic change cost 0

#### 28 · `encode`

**Can a narrow enough record still answer the target within budget?** Constrain the number of retained columns as well as the allowed products. A known historical exporter problem can change those parameters. Bind the actual width and budget before accepting a certificate.

~~~obl
prove encode([bx, by_w, bz], xyz, 3, 0)
~~~

[Example line 30](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L30) · Intrinsic change cost 0

#### 29 · `decide`

**What does this clocked machine answer on these inputs?** Run the supplied machine under its clock on the test words. A dedicated recognized parity path has its own scope. A passing sample gives no universal decision theorem.

~~~obl
prove decide(3, [0, 1, 0], parity_rules, [2, 1], [["", 1], ["1", 0], ["11", 1], ["101", 1], ["111", 0]])
~~~

[Example line 48](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L48) · Intrinsic change cost 0

#### 30 · `perp_inf`

**Does blindness persist farther along a sequence?** The candidate can inspect a finite tail of supplied pairs or construct a designated prefix. An infinite claim still requires a proof covering every remaining index.

~~~obl
prove perp_inf(3, [0, 1, 0], parity_rules, [2, 1], [["1", "0"], ["00", "11"], ["101", "011"]], 1)
~~~

[Example line 49](../fundamental-9d56c052/examples/05_shared_cost_and_cancellation.obl#L49) · Intrinsic change cost 0

### State what should hold

#### 31 · `prove`

**Should this proposition hold?** Declare that the checker is expected to establish the positive judgment. A successful native evaluation and a separately kernel-checked theorem have different evidence records.

~~~obl
prove covers(read_a, which_item)
~~~

[Example line 32](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L32) · Intrinsic change cost 0

#### 32 · `refute`

**Should this proposition fail?** Request the negative judgment. A successful refutation is a positive research result. Preserve the exact counterexample or obstruction. Running out of time proves neither side.

~~~obl
refute covers(silent_read, which_item)
~~~

[Example line 33](../fundamental-9d56c052/examples/01_otherness_and_charges.obl#L33) · Intrinsic change cost 0

## One calculation, all the way through

A researcher asks whether a three-input adder can be made cheaper while keeping everything a successor needs. We can answer the arithmetic, the cost question and the preservation question on the same eight rows. They have different answers.

### Write the contract first

**X** contains the eight possible assignments to the incoming bits a, b and c. **S** supplies the three readings together in the same order. The proof harness also uses a constant column to check all rows. Neither arithmetic circuit needs that column. **T** asks for the sum bit and the carry bit. Together they encode the integer number of ones. **A** allows XOR, Boolean products and shared wires. **C** minimizes products in the circuit delivering those two outputs. **E** requires the two output values on every row. Input provenance, the exact circuit trace and physical latency are separate requirements.

| Input abc | Number of ones | Sum bit | Carry bit |
|---|---:|---:|---:|
| 000 | 0 | 0 | 0 |
| 001 | 1 | 1 | 0 |
| 010 | 1 | 1 | 0 |
| 011 | 2 | 0 | 1 |
| 100 | 1 | 1 | 0 |
| 101 | 2 | 0 | 1 |
| 110 | 2 | 0 | 1 |
| 111 | 3 | 1 | 1 |

### Find the cheaper construction

The direct carry formula first tests whether a and b are both positive. It also tests whether exactly one of a and b is positive while c is positive. These alternatives are disjoint. Their XOR gives the carry. That takes two products.

Think of carry as a majority vote. Begin by guessing that the majority agrees with a. When is that guess wrong? Exactly when b and c **both disagree with a**. Test that joint disagreement once and use the answer to flip the guess.

~~~obl
read u = other(a,b)
read v = other(a,c)
read sum = other(u,c)
read carry = other(a,change(u,v))
~~~

For 011, a is zero. Both others disagree, so the guess flips to one. For 101, only b disagrees, so the guess stays one. The XOR sum still uses the same u. The new carry has just one product.

### Prove that one is optimal

Fix c at zero. Across 000, 010, 100 and 110, each supplied bit has an even number of ones. Constant zero and constant one also pass that test. XOR of two columns that pass still passes, since pairs of ones cancel. Every expression built from those leaves by XOR alone therefore passes.

The required carry on those four rows is 0, 0, 0, 1. It fails the test. **Zero products are impossible under this input contract. One is sufficient.** A supplier that already provides the carry has changed the problem. Hardware energy, search effort and the price of getting the three readings remain outside this gate count.

### Ask what survives

**Keep only the sum bit.** Rows 000 and 011 agree on zero and need different carries. Recovery fails. Even unlimited downstream computation on that bit cannot repair the loss.

**Keep sum and carry.** The pair determines the exact count from zero through three. Four distinct counts require at least four labels and therefore two fixed bits. This pair attains the bound.

**Now ask which input was positive.** Rows 001 and 100 both store sum one and carry zero. The first has a equal to zero. The second has a equal to one. The same two-bit record that was optimal a moment ago is insufficient for this new obligation. If a must also be retained, the possible pairs (count,a) number six. Counts zero and three each fix a. Counts one and two each allow both values. Three fixed bits suffice and two cannot. Full restoration of all three original inputs instead needs eight labels.

**Now limit disclosure.** A recipient authorized to learn only parity may receive the sum bit. Sending carry too exposes a distinction between 000 and 011 that parity does not authorize. The custodian can hold the richer record under its own grant. Receiving permission to compute is different from receiving permission to publish.

### Follow the result into the graph

The question has an origin. Its interpretation fixes the cost model. Two different programs realize the same target. The source contains two uses of u in the optimized circuit. The product depends on both disagreement columns. The new equivalence proof supports replacement only for output equality. A demand to recover a creates a new question linked to the first. It does not invalidate the earlier arithmetic.

~~~text
source occurrence
  → formulation with declared equality
  → two candidate constructions
  → arithmetic check and cost proof
  → proposed output record
  → tests of old and new obligations
  → scoped release or obstruction
  → new question with its own evidence
~~~

The [new graph fragment](adder-graph.json) records these relations with operand roles. It sits beside the historical snapshot. The original decision and proof records retain their identifiers.

### Inspect the executable evidence

The complete source below puts both candidate circuits and the reference columns in one test file. Count only the ancestors of the chosen outputs when comparing the two implementations. Counting the entire test harness would charge the discarded candidate too.

~~~obl
model Adder {
    case [fff, fft, ftf, ftt, tff, tft, ttf, ttt]
}
read a = [0,0,0,0,1,1,1,1]
read b = [0,0,1,1,0,0,1,1]
read c = [0,1,0,1,0,1,0,1]
read u = other(a,b)
read sum = other(u,c)
read direct = other(change(a,b),change(u,c))
read v = other(a,c)
read carry = other(a,change(u,v))
read unit = [1,1,1,1,1,1,1,1]
read expectCarry = [0,0,0,1,0,1,1,1]
read expectSum = [0,1,1,0,1,0,0,1]
prove force(unit,1,other(sum,expectSum),0)
prove force(unit,1,other(direct,expectCarry),0)
prove force(unit,1,other(carry,expectCarry),0)
refute covers(sum,carry)
prove covers([sum,carry],direct)
refute covers([sum,carry],a)
refute build([a,b,c],[sum,carry],0)
prove build([a,b,c],[sum,carry],1)
~~~

The pinned Rust evaluator accepted all eight judgments. The first three check output columns. The next three test recovery, including both collisions. The final two reject budget zero and accept budget one. The [native receipt](Adder.json) records the actual witness indices. They are zero-based.

The [Lean proof](Adder.lean) checks the arithmetic identity for every triple of bits. It also proves by induction that every XOR-only expression on these inputs and constants passes the four-row test. The direct calculation needs no axioms in the report. The lower bound reports propositional extensionality. These statements were checked separately from the parser. The correspondence of the Lean definitions to the source is inspected and tested on all eight assignments. General compiler correctness remains open.

### Connect it to continued operation

The adder is a static calculation. To turn it into a service, an owner would have to accept the request, obtain aligned readings, declare who can see which output, commit a revision and leave a decoder and enough information for the agreed next use. This example does not claim a live transaction.

Task 85 in technical chapters 8–10 adds the feature missing here. A request can change the very state a successor will inherit. This is why the system needs to price the acquisition of a sufficient record as well as its size. [The new bound](#s10) · [Proof admission](#s15)


## What information must survive

### 13. Preservation

The same test governs compression, inference and the preservation of a future capability.

**R(x)=R(y) ⇒ q(x)=q(y)**

Or, in the native judgment notation,

**R ⊢ q**

The symbols have the following meanings.

- x,y are possible cases.
- R is what survives.
- q is what must remain answerable.

**In plain English**  


> If two possibilities become indistinguishable under what you retain, they must also be indistinguishable with respect to everything you still need to know.

That one rule reaches almost everywhere.

#### A concrete example

Suppose four possible worlds exist.

| World | A | B | A XOR B | A AND B |
|---|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 |
| 2 | 0 | 1 | 1 | 0 |
| 3 | 1 | 0 | 1 | 0 |
| 4 | 1 | 1 | 0 | 1 |

Can we discard A and B, retain only their XOR, and subsequently recover their AND?

No.

Worlds 1 and 4 have identical retained readings and different required answers.

Those two worlds constitute a **concrete impossibility witness**.

The actual executable language can express this directly.

```obl
model Derivation {
    case [ff,ft,tf,tt]
}

read a = [0,0,1,1]
read b = [0,1,0,1]

read both = change(a,b)
read difference = other(a,b)

prove covers([a,b],both)

refute covers(difference,both)
```

This establishes something considerably stronger than an unsuccessful attempt to find a solution.

It establishes that the requested answer cannot be extracted from the retained information on that domain.

> **D4 · F15 · Judgment**  
> Sort the cases into groups with equal retained answers. Check the target within each group. Return the group-to-answer map on success and two equal-record cases with different targets on failure.

### 14. The concepts that follow from preservation

| Concept | Plain English explanation |
|---|---|
| **Record** | Whatever representation remains available. |
| **Fibre** | All the possible cases consistent with one particular retained reading. |
| **Distinguishability** | Whether an available query separates two possibilities. |
| **Equivalence** | Two possibilities agree under the specified observations. |
| **Quotient** | Treat equivalent possibilities as one for a specified purpose. |
| **Recovery** | A required answer can be reconstructed from the record. |
| **Sufficiency** | Everything needed survives in the record. |
| **Redundancy** | Something can be removed without losing a required distinction. |
| **Minimality** | No further distinctions can be removed under the selected objective. |
| **Obstruction** | A demonstrated reason the required preservation cannot be achieved. |
| **Witness** | Concrete evidence establishing a claim or its failure. |
| **Decoder** | A construction converting retained information into the required answer. |
| **Compression** | Replacing a representation with a cheaper sufficient one. |
| **Forgetting** | Deliberately allowing selected distinctions to disappear. |
| **Reuse** | Establishing that a retained representation remains sufficient through subsequent operations. |

These are different applications of the same underlying preservation principle.

> **F15–F17 · Consequences**  
> An obstruction to recovery is stronger than a failed search for a cheap formula. A positive recovery result can coexist with an impossible cost ceiling. In the adder the full input determines carry, while zero products cannot express it.

### 15. Force and inference

Suppose we know a particular record value r.

The remaining possible cases are

**Fᵣ={x:R(x)=r}**

Now ask what values a query could still have.

| Possible answers | Status | Meaning |
|---|---|---|
| ∅ | Infeasible | No possible case satisfies the supplied information. |
| {0} | Forced zero | The answer must be zero. |
| {1} | Forced one | The answer must be one. |
| {0,1} | Free | Both answers remain possible. |

**In plain English**  
 Given everything we currently know, what must necessarily be true, what must necessarily be false, and what remains genuinely undetermined?

This is the foundation of Obelisk's inference machinery.

It also provides an exact distinction between ignorance, contradiction and determination.

These four statuses are a separate construction from the four elementary charge profiles.

> **F16 · Derived test**  
> If XOR is one, the possible inputs are 01 and 10. AND must be zero. If XOR is zero, the inputs are 00 and 11. AND is free. The impossible observation XOR equals two has empty support and authorizes no answer.

### Distinguish inability from expense

If the same retained value needs two different answers, access is insufficient. If every retained value has a unique answer but no zero-cost term realizes it, the problem is the budget. If both answers and costs work but release reveals too much, the problem is the audience. These are three different diagnoses. The same example below exhibits all three.

## How a calculation becomes an action

A rule for comparing two things leaves three questions open. How can they change? Which available interaction should be chosen? What makes it happen?

### 16. The turn

Given the comparison pairing,

**Tₐ(x)=x+B(a,x)a**

This has two cases.

| Comparison | Result |
|---|---|
| B(a,x)=0 | x |
| B(a,x)=1 | x+a |

**In plain English**  
 When the actor and the target positively compare, the actor contributes itself to the target. Otherwise the target remains unchanged.

Two identities explain why the turn matters.

**Tₐ²=I**

**B(Tₐ(x),Tₐ(y))=B(x,y)**

Applying the same turn twice restores the original target. Applying it consistently across the space preserves the underlying comparisons.

The latest theoretical work strengthened this significantly.

Under full comparison preservation and the requirement that the transformation respect every comparison-preserving involution fixing the actor, the possibilities on the separated space reduce to:

1. Identity.
2. The actor's turn.

For a visible actor, requiring a nontrivial transformation selects the turn.

This is a conditional classification theorem. The preservation and symmetry requirements must be stated explicitly.

> **F18 · Conditional theorem**  
> For a fixed actor A, a positive target B becomes A+B. A second turn by A returns B. The rigidity theorem requires a separated alternating space and symmetry under every comparison-preserving involution fixing the actor. It classifies transformations of all targets.

### 17. The crossing

When one factor passes through another while preserving their combined transformation,

**(a,x) ↦ (Tₐ(x),a)**

The central invariant is

**TₐT[x]=T[turn(a,x)]Tₐ**

**In plain English**  
 Two participants can be rearranged and individually transformed while preserving what their combination accomplishes.

This is where braid structure, ordered composition and interaction enter the theory.

One executable interaction profile uses a guarded crossing. The following is pseudocode.

```text
Compare x and y.

If the answer is 0:
    return 0
    preserve (x,y)

If the answer is 1:
    return 1
    replace (x,y) with (x+y,x)
```

The silent branch is an explicit choice of execution law. Other crossing conventions have different behavior.

> **F19 · Derived identity**  
> An algebraic crossing on a silent pair still exchanges the two positions. The guarded request studied in the pilot keeps the positions fixed on silence. Two implementations must agree about which rule they are testing.

### 18. A1 — The law of execution

A1 asks a mechanical question.

> Given an encounter, what transformations are permissible, and what happens if one executes?

An actual interaction must specify:

- Participants.
- Their current states.
- Their point of contact.
- Orientation.
- Available operations.
- Applicability conditions.
- Exchanged information.
- Resulting transformations.

**In plain English**  
 A1 specifies the mechanics of an encounter.

The algebra constrains what those mechanics can be. An actual encounter also needs an admitted occasion to occur.

> **D6–D7 · A1 · Operational choice**  
> Under the guarded rule a positive neighboring request replaces (A,B) with (A+B,A). The next two positive requests produce (B,A+B) and then (A,B). That three-step cycle differs from the two-step fixed-actor turn.

### 19. A2 — The law of selection

A2 asks a question about choice.

> Given everything available to an expression, which interaction should it undertake?



A system that always selects the most immediately informative interaction can fail. Sometimes the only path to the required answer begins with several interactions that reveal absolutely nothing new.

The proposed rule works backward from the obligation.

1. Identify the actual obligation.
2. Identify currently permissible actions.
3. Determine which actions preserve a successful continuation across **every possible response**.
4. Eliminate actions that make the obligation impossible.
5. Optimize among the remaining viable alternatives.

**In plain English**  
 Select actions according to what they make possible, including what must remain possible afterward.

This makes the future an input to current decision-making.

> **D7 · A2 · Conditional strategy**  
> Two possible worlds can each have a winning first move and still lack any move that works in both. The participant must act on what it can see. A strategy earns admission by handling every reply that can actually occur.

### 20. Enactment

There is still a precise distinction between being able to act, knowing which action would succeed and actually acting.

An expression can contain an unresolved question indefinitely.

The static comparison equations remain satisfied whether or not it pursues that question.

The minimal operational addition I recommend is an **accepted obligation to progress**.

Once an expression has an admitted mandate, and a permissible solution exists under its resources, the expression must pursue a successful continuation.

That is a proposed law of the live architecture. Whether enactment itself ultimately emerges necessarily from a deeper foundation remains open.

> **D6 · F22 · Open premise**  
> An invitation, a standing mandate and a stored question are different events. The proposed service records who accepted which duty, under what budget and what can release it. No automatic obligation follows from quotation.

### The choice test in plain English

Label the situations in which we can already answer and still keep every promise with rank zero. Label a situation rank one when a single lawful request can put **every** possible reply at rank zero. Continue outward. A successful policy moves toward smaller ranks. Searching only three steps cannot rule out a four-step plan. A cost limit, grant or disclosure deadline must travel with the situation. An environment that never services the request breaks the premise of the guarantee.

## Time, state, memory and identity

### 21. Trace

A trace is an ordered history of enacted interactions.

**h=a₁a₂a₃… aₙ**

**In plain English**  
 What actually happened.

We can retain causal dependency without assuming that everything in the universe happens according to one universal clock.

Independent events can be partially ordered. Interactions that affect one another require the relevant precedence.

> **F20 · Occurrence**  
> Keep a requested action, an authorized attempt, its actual reply and the resulting state separate. A denied action can still change what someone knows if the denial is visible.

### 22. A trace becomes a query

Take a history h and leave its future open.

**Qₕ(t)=view(ht)**

Here t is a possible continuation.

**In plain English**  
 Ask what would happen if this history were followed by a particular future.



A history itself now has the form of a query.

Its arguments are possible futures.

Its answers are the observations those futures produce.

> **F21 · Definition**  
> Two machines can say the same thing today. Ask both the same next question. If one refuses and one replies, their future profiles already differ. For a multibit view, apply the query definition coordinate by coordinate.

### 23. State

Two histories are mechanically equivalent when every required future continuation produces the same observations.

**h ~ h' ⇔ ∀ t, Qₕ(t)=Qₕ′(t)**

Therefore,

**State=Trace/ ~**

**In plain English**  
 The state of something is everything about its past that can make a difference to its specified future.

The update rule follows directly.

**Qₕₐ(t)=Qₕ(at)**

This is the theoretical basis of the continuing computational substrate.

> **F22 · Derived quotient**  
> For deterministic machines, preserve legality, observations and successor classes under each permitted input. Refining until the classes stabilize computes the finite quotient. Adding a new port may split classes previously merged.

### 24. Memory

Memory is the survival of distinctions through interaction and into subsequent use.

A distinction has been remembered when a permissible future operation can still expose it.

A distinction has been forgotten when every admitted future has lost the ability to expose it.

We should maintain four separate things in the implementation.

| Layer | What it preserves |
|---|---|
| **Working state** | What the expression needs to continue computing. |
| **Private memory** | Additional evidence, available readings and recoverable context. |
| **Historical archive** | What happened, including mistakes, repetitions and superseded work. |
| **Released information** | What another participant is permitted to learn. |

These can have dramatically different minimal sizes.

The smallest sufficient working state might comprise three bits even when the archive explaining how it was obtained occupies thousands of pages.

> **F22 · Resource**  
> A stored bit that no allowed continuation can expose is redundant for this service. It may remain essential to an audit with different rights. A retention decision must name the service and observer.

### 25. Identity

Two expressions can possess identical computational states while remaining distinct participants.

They can have different:

- Origins.
- Histories.
- Ownership.
- Relationships.
- Permissions.
- Obligations.
- Responsibilities.

**In plain English**  
 Being capable of producing exactly the same answers does not establish that two things are the same individual.

For practical Obelisk, one live expression corresponds to one continuing private participant or AI session.

An expression may contain arbitrarily many computational subexpressions. Those subexpressions do not each become separate agents.

This distinction is essential to the ontology.

> **Live expression · Design decision**  
> Create two independently authorized owners with the same compiled program. Revoke one grant. The two programs may still agree on the truth table, while only one participant can lawfully act.

## What exactly are we asking?

Everything computationally meaningful needs a declared boundary.

The formulation gives us that boundary.

**F=(X,S,T,A,C)**

I recommend retaining the original five fields and attaching the required equivalence contract E.

| Field | Name | Plain English |
|---|---|---|
| X | Domain | What possibilities are we considering? |
| S | Supply | What observations and resources actually exist? |
| T | Target | What are we trying to determine, construct or preserve? |
| A | Admissibility | What are we permitted and able to do? |
| C | Cost | What resources will it consume, and what are we optimizing? |
| E | Required equality | What exactly must remain equivalent? |

These six questions should accompany every serious computational object in Obelisk.

The last one deserves particular emphasis.

### 26. The different meanings of equality

| Equality | What must agree |
|---|---|
| Syntactic | The construction itself |
| Extensional | The answers on a declared domain |
| Mechanical | The behavior through required future interactions |
| Trace | The observable sequence of events |
| Resource | The accountable computational costs |
| Contextual | The behavior in permitted surrounding constructions |
| Historical | The actual origin and occurrence history |

A compiler may preserve one of these while violating another.

For example,

```obl
other(a,a)
```

always returns zero.

Replacing it with a literal zero preserves its value.

But suppose the two appearances of `a` represent separately acquired observations. The replacement could destroy an important fact about the history, cost or evidence.

The required equality determines whether the rewrite is legitimate.

> **F12–F14 · Formulation**  
> Suppose the target is just the numeric sum of three input bits. An optimized adder can replace an earlier one. If the target includes an exact ordering of charged products, that same replacement needs a different ruling.

### Four questions to ask before replacing an expression

Does the replacement compute the same values? Can the observer tell how those values were produced? Can the next participant still do everything promised? Did the owner consent to paying the changed cost? A valid answer to the first question leaves the other three open.

## The ontology of research

Now we can describe the actual research system.

### 27. Objects, nodes and relationships

The basic implementation representation should be exceptionally small.

#### Object

An identifiable, versioned thing.

It might represent a question, expression, definition, reading, theorem, proof, source occurrence, computation, interaction or decision.

#### Relationship

An identifiable construction connecting objects through specified roles.

#### Event

An occurrence in which something was observed, constructed, attempted, executed, accepted, rejected or changed.

#### Revision

An immutable version of something that can subsequently develop.

#### Evidence

An object establishing why a particular assertion or relationship is justified.

These are the storage and representation concepts of the implementation. Meaning is supplied by the typed relations, their mathematical interpretation and the recorded evidence.

> **Research graph · Implementation**  
> Record the source version, interpretation, formulation, ordered operands, command, goal, witness, verification event and scope decision as separate objects. This is what lets a corrected claim preserve the history of a successful calculation.

### 28. The actual graph

A research graph might look like this.

```text
                  SOURCE OCCURRENCE
                          │
                     interpreted as
                          │
                     FORMULATION
                     /    │    \
                    /     │     \
               DOMAIN   INPUTS   TARGET
                    \     │     /
                     \    │    /
                     EXPRESSION
                          │
                      evaluated by
                          │
                      EXECUTION
                     /    │    \
                    /     │     \
                RESULT  TRACE  COST
                    \     │     /
                     \    │    /
                       CLAIM
                      /     \
                 PROOF     OBSTRUCTION
                    │          │
                    └────┬─────┘
                         │
                       REVIEW
                         │
                      REVISION
                         │
                  NEXT FORMULATION
```

Every one of those relationships should itself be inspectable.

For example, suppose we have:

```obl
read c = change(a,b)
```

The graph contains a construction of `c` with two ordered input roles.

```text
            change
            /    \
       left      right
         │         │
         a         b
```

Now consider:

```obl
read d = other(c,c)
```

```text
             other
             /   \
         left     right
           \       /
               c
```

The same object fills two positions.

A conventional graph that collapses duplicate edges could lose the actual construction.

That is why the proposed substrate uses **addressable objects with ordered, typed relationship slots**.

It supports ordinary graphs, hypergraphs, computational DAGs, proof dependency structures, causal histories and interacting expressions using the same representation.

> **Graph traversal · Demonstrated**  
> Open scope.c34, then bundle.p222. Its six commands include an achieved decoder and a counterexample. The proof about those rows and the historical sentence being interpreted have different scopes.

### 29. Semantic relationships

These are some of the fundamental relationship meanings I would implement.

| Relationship | Meaning |
|---|---|
| `originatesFrom` | This occurrence came from that source. |
| `interprets` | This formulation assigns a specific meaning to that material. |
| `constructedFrom` | These inputs participated in this construction. |
| `dependsOn` | The validity or availability of this object requires another. |
| `evaluatesTo` | Applying this expression produced that result. |
| `preserves` | The required distinctions survive this transformation. |
| `equivalentUnder` | These objects agree under a declared equality. |
| `distinguishes` | This observation separates the specified alternatives. |
| `proves` | This verified argument establishes that precise claim. |
| `refutes` | This evidence defeats that precise claim. |
| `transportsTo` | A justified mapping carries a result into another formulation. |
| `supersedes` | A later revision replaces an earlier one for a specified purpose. |
| `continues` | A participant or computation proceeds from a previous state. |
| `authorizedBy` | A particular permission enables this use. |

A semantic connection requires an identified meaning and its supporting evidence.

An embedding or similarity calculation can discover a candidate relationship. The proposed relationship then becomes something the system can investigate.

> **Semantic connection · Admission**  
> To import a claim into another model, map every required case, preserve its assumptions, translate the observations and show the result still holds. For active use also check the successor after each action. Similar vocabulary alone cannot discharge that obligation.

### From a conversation to a durable claim

Keep the exact source occurrence where permitted, with speaker, version, branch and span. Attach each interpretation separately. Attach a formulation to that reading, then make the program, its proof request, the resulting proposition, and the checker verdict addressable. Connect the final decision to the authority and scope that made it. If somebody retracts an interpretation, follow the reverse dependency links and mark affected assertions for review. The old proof continues to describe the old question.

Similarity helps locate possible connections. A mathematical dependency must state what one claim uses from the other. A transfer to a new domain must say how the cases, outputs and assumptions correspond. A new observation may split a previously adequate class. Historical parentage always points backward, even when the mechanism being studied contains a feedback loop.

## The software that realizes it

Here is how I would physically organize the software.

```text
┌──────────────────────────────────────────────┐
│          CONTINUING EXPRESSIONS              │
│     Human · AI · Research participants       │
├──────────────────────────────────────────────┤
│          FORMULATION AND OBLIGATIONS         │
│             X S T A C + E                    │
├──────────────────────────────────────────────┤
│                 .obl                         │
│    Queries · Constructions · Judgments       │
├──────────────────────────────────────────────┤
│         RUST COMPILER AND EVALUATOR          │
│    Parse · Type · Elaborate · Execute        │
├──────────────────────┬───────────────────────┤
│    LEAN CHECKER      │    EFFECT INTERFACE   │
│    Proofs            │    Contacts           │
│    Certificates      │    Observations       │
│    Counterexamples   │    External actions   │
├──────────────────────┴───────────────────────┤
│         STATE AND EVENT SUBSTRATE            │
│   Objects · Ordered slots · Revisions        │
│   Dependencies · Evidence · Permissions     │
├──────────────────────────────────────────────┤
│          PERSISTENT RESEARCH RECORD          │
│     Immutable content · Journal · Graph      │
├──────────────────────────────────────────────┤
│             DERIVED INTERFACES               │
│  Observatory · Laboratory · Treatise · API  │
└──────────────────────────────────────────────┘
```

| Component | Implementation | Responsibility |
|---|---|---|
| Semantic language | `.obl` | Express meaningful computation and judgments |
| Compiler | Rust | Translate source into typed executable structures |
| Evaluator | Rust | Execute exact admitted operations |
| Formal reference | Lean 4 | Define and establish mathematical properties |
| Independent checker | Lean 4 | Check source-bound claims and witnesses |
| Research tooling | Python | Generate experiments, challenge results and explore alternatives |
| Durable local substrate | SQLite and immutable content storage | Preserve occurrences, dependencies, state and evidence |
| Visualization | Browser interfaces | Navigate, inspect and interrogate research |
| External intelligence | AI and other participants | Generate proposals, interpretations and new inquiries |

The 32-word language already developed sits above the smaller recursive core.

Its words expose domain declarations, constructions, transformations, judgments, synthesis and execution capabilities.

They are useful executable vocabulary. Their existence does not imply that we have 32 foundational mathematical primitives.

### What determinism buys

Fix the edition, inputs, permitted operations, order where relevant, grant snapshot, budget, selector and replies from outside the evaluator. A conforming finite evaluator must produce the same result or typed failure, witness, visible trace and successor under the declared equality. A second call to a person, model or instrument is a new observation. Recording an answer makes replay possible. It does not make the source predictable.

### The current boundary

The Rust reader, checked finite corpus, graph database and concrete successor are inspectable artifacts. A general proof that all accepted source is translated correctly, secure migration between independent owners, and a production service that enforces all permissions remain engineering work. A mathematical expression can be nested in a term. A live expression has its own continuing private context. File syntax cannot turn one into the other.

## The 18 invariants

These are the rules I would want every implementation engineer to have in front of them.

| # | Invariant | Plain English |
|---:|---|---|
| 1 | **Declared domain** | Always know which possibilities a claim concerns. |
| 2 | **Grounded input** | Every supplied distinction has an identifiable origin. |
| 3 | **Joint availability** | Readings combined in a computation must actually be available together. |
| 4 | **Recursive closure** | Constructed queries can participate in further admissible constructions. |
| 5 | **Preservation** | Never erase a distinction required by the declared target. |
| 6 | **Explicit equality** | Specify exactly what a transformation claims to preserve. |
| 7 | **Resource accountability** | Charge the actual resources used under the declared cost model. |
| 8 | **Determinacy** | Identical complete admitted inputs produce identical semantic outcomes. |
| 9 | **Witnessability** | A computational conclusion carries inspectable evidence of its scope and result. |
| 10 | **Admissibility** | A mathematically possible operation requires a legitimate execution path. |
| 11 | **Viability** | A selected action must preserve the ability to satisfy its accepted obligation. |
| 12 | **Causal integrity** | Preserve dependencies, actual occurrence and meaningful order. |
| 13 | **Identity continuity** | Equal behavior alone cannot merge distinct participants. |
| 14 | **Historical integrity** | A correction creates a new accountable occurrence. |
| 15 | **Disclosure limitation** | A recipient learns only distinctions it is authorized to receive. |
| 16 | **Continuation** | A valid handoff preserves the specified future capabilities. |
| 17 | **Proof fidelity** | The checked proposition must correspond to the actual formulation and computation. |
| 18 | **Explicit uncertainty** | Missing evidence, impossibility, refusal, unknown and exhaustion remain distinguishable. |

Some of these are mathematical consequences. Others are engineering and governance commitments needed to realize the intended system.

## Principles translated into tests

Every invariant in the preceding list needs a failure case. Here is what to try when deciding whether the implementation earns the claim. The list mixes mathematical implications and engineering obligations. A failed operational test cannot reverse a theorem whose premises held.

| Invariant | Test that could fail |
|---|---|
| 01 · Domain | Change one admissible case. Reusing the previous result without rechecking its scope must fail. |
| 02 · Grounding | Supply a computed column as if it were measured. Demand its derivation or mark it as an external input. |
| 03 · Availability | Ask for two readings available only on incompatible preparations. Require a lawful joint acquisition or reject the calculation. |
| 04 · Closure | Feed a constructed pure query into another query. Reject a proof verdict masquerading as a bit. |
| 05 · Preservation | Retain only the sum bit in the adder. Return the separating inputs 000 and 011 for carry. |
| 06 · Equality | Accept the cheaper adder for output equality. Refuse to certify the original operation trace as unchanged. |
| 07 · Cost | Share one product across two outputs, then commission it twice. Apply the declared sharing rule and keep both source occurrences. |
| 08 · Determinacy | Construct two distinct collisions. Require every conforming evaluator to report the same canonical pair. |
| 09 · Witness | Remove the decoder or collision. Mark the receipt incomplete even if the displayed answer is unchanged. |
| 10 · Admission | Revoke the right to observe a bit. The stored mathematical possibility cannot renew that right. |
| 11 · Viability | In task 85 cap private requests at seven and require the left checkpoint. A two-request public service must decline. |
| 12 · Causality | Exchange the order of two events that spend the same grant. Do not approve a commutation proof using results alone. |
| 13 · Identity | Give two owners the same source and outputs. Revoke one grant and keep the other owner separate. |
| 14 · History | Withdraw an interpretation after a proof. Preserve the earlier event and review affected uses. |
| 15 · Disclosure | Give a parity-only reader the carry as well. The pair 000 and 011 exposes the extra distinction. |
| 16 · Continuation | Resume the three-bit code under the wrong decoder. Require an edition mismatch before any use. |
| 17 · Proof fidelity | Change a negative claim into a positive claim, or alter one parameter. The earlier theorem cannot clear the new request. |
| 18 · Uncertainty | Separate impossible input, undetermined answer, missing permission, budget exhaustion and actual refutation. |


## A working handoff

The recent work gives us a useful concrete example of nearly this entire architecture in miniature.

Take the eight-world inquiry developed in Task 85.

An expression has to learn a hidden comparison, disclose only the answer, preserve a future capability and survive the loss of its original device.

The resulting construction establishes the following sequence.

```text
Eight possible worlds
        ↓
Two public comparisons
        ↓
One answer
        ↓
Seven private comparisons
        ↓
Retain private replies 5 and 7
        ↓
Three retained data bits in total
        ↓
Original device disappears
        ↓
Restore the specified computational state
        ↓
Answer a genuinely new request
```

This has been implemented in the finite `.obl` example and checked against its declared cases.

| Property | Result |
|---|---:|
| Possible initial worlds | 8 |
| Public answer bits | 1 |
| Additional private bits | 2 |
| Public interrogation cost | 2 requests |
| Private acquisition cost | 7 requests |
| Successor combinations tested | 32 |
| Native `.obl` judgments passed | 25 |
| Concrete Lean transition and operation checks | 279 |

It demonstrates the distinction between what must be known, what must be retained, what may be disclosed, what must be done to acquire it, and what a successor can reconstruct.

The three bits assume a known, correctly identified decoder and reliable storage. The broader infrastructure has additional costs.

[Executable TwoTap.obl](../obl-implementation-edition/TwoTap.obl) · [Formal checks](../obl-implementation-edition/TwoTap.lean) · [Handoff formulation](../obl-implementation-edition/Handoff.json)

### Read a single row

For initial table 726, request 2 then 1. The public replies are 11 and the answer is one. In the raw-reply edition the private schedule 3233210 produces 0111111. Retain replies five and seven, both one. The three stored bits are 111. In the correct edition they decode to checkpoint 404. A fresh request 1 now returns one and leaves table 116. The physical device after diagnostics was at 423. A successor promised the earlier checkpoint must restore 404.

The same bits 111 in the other order-21 decoder restore 412. Reading the wrong edition silently changes the future. A compatibility test must bind the decoder and record together. This is why three data bits and a complete, trustworthy handoff have different costs.

## What is irreducible?

Read the following as a construction with explicit extra premises at each change of capability. The product, the authority to act and the demand to progress have different origins.

```text
EXISTENCE
    │
    ▼
OTHERNESS
    │
    ▼
QUERY
    │
    ▼
RECURSIVE OTHERNESS
    │
    ├── Neutrality
    ├── Fusion
    ├── Charge profiles
    ├── Pairing
    └── Linear structure
    │
    ▼
CHANGE
    │
    ├── Nonlinearity
    ├── Ordinary logic
    └── Finite Boolean computation
    │
    ▼
PRESERVATION
    │
    ├── Recovery
    ├── Force
    ├── Derivation
    ├── Sufficiency
    ├── Equivalence
    └── Minimality
    │
    ▼
ADMITTED INTERACTION
    │
    ├── Turn
    ├── Crossing
    ├── Execution
    └── Selection
    │
    ▼
TRACE
    │
    ▼
TRACE AS A QUERY
    │
    ▼
STATE
    │
    ▼
MEMORY AND CONTINUATION
    │
    ▼
CONTINUING EXPRESSION
    │
    ▼
NEW QUERIES
    │
    └────────── Recursive development
```

The additional assumptions concerning nonlinear resources, execution, selection and progress must remain explicit at their respective boundaries.

### What is actually irreducible?

Each row names a different kind of commitment.

| Category | Foundational content |
|---|---|
| **Ontological** | Available items and witnessed distinction |
| **Relational** | A supplied comparison with explicit structural conditions |
| **Semantic** | The query |
| **Constructive** | Recursive otherness |
| **Computational** | Controlled nonlinear change |
| **Logical** | Preservation of required distinctions |
| **Mechanical** | An admitted law of interaction |
| **Agential** | A commitment governing selection and progress |

Everything else should be subjected to the question of whether it can be constructed, derived, represented or justified through those foundations.


**The common idea is that a query, a computation, a memory and a mechanical state can all be understood through the distinctions they expose under application.**

A query is probed by an argument.

A computation is probed by its inputs.

A memory is probed by what one subsequently needs to know.

A state is probed by its possible futures.

A scientific theory is probed by the consequences and experiments that distinguish it from alternatives.

A continuing expression is probed by the interactions in which it can participate.

The mathematical question running through all of them is the same.

**Which distinctions exist, which can be constructed, and which must survive?**

### What the diagram leaves implicit

Comparison, recursion and recovery can be studied before anyone acts. The nonlinear resource is required for a wider class of functions. Order and an execution law enter when an interaction actually happens. A duty and authority enter when a participant must choose. The ledger records how such a choice acquired its standing. These dependencies prevent a picture of the system from quietly asserting that all of it follows from existence alone.


# Obelisk · The .obl implementation blueprint

**20 December 2026 · Private design review · Implementation edition**

[Interactive reader](index.html) · [Decisions and acceptance tests](Decisions.md) · [Implementation audit](Implementation.md) · [Research graph](../obl-implementation-edition/evidence.sqlite) · [Coverage](Coverage.md)

**Start the bounded private implementation. Keep production activation, autonomous external effects and public release closed.** The first deliverable is a calculation whose source, question, answer, limits, proof, permitted disclosure and next use can all be checked by a different process. An answer alone is too small a unit of delivery.

The immediate design choice is to make a promised future part of the input to every optimization. The same promise decides which expressions may be merged, which interaction to perform, which information must survive and what a successor must be able to do. Record the permission to make that promise separately. This distinction resolves the apparent conflict between a sovereign expression and deterministic execution.

**One sentence for implementers.** Compute in `.obl` over what the participant can actually know, check the exact claim under explicit premises, admit only actions whose every possible reply leaves a way to finish, then commit the evidence and the rights-limited continuation together.

| If you own | Start here | First reason to block |
|---|---|---|
| Language and compiler | Sections 3–5, 11 | Unbound edition, implicit unit, reordered input or unpriced sharing |
| Interaction and inquiry | Sections 6–9 | An action selected with hidden information or no winning continuation |
| State and provenance | Sections 9–10, 12–13 | An erased distinction needed by a permitted future or a reader learning too much |
| Verification | Sections 11, 13 | A statement, assumption or polarity changed between source and proof |
| Product and release | Sections 1, 14–16 | Missing authority, unverified transfer or an open production gate |

The historical evidence remains versioned. Where the early specification, experiments and final argument differ, the decisions and limits in this edition govern the **proposal**. No recommendation is recorded as an owner’s signature.


## 01  What has to survive

**Let a formulation say which differences must survive, which differences may be revealed, and which future operations must remain possible. Compile the smallest adequate record, inquiry and release for that formulation whenever the finite problem is tractable. Return a witness or a precise obstruction.** A live expression carries the formulation and its unfinished work forward. Its history supplies evidence of what actually happened.

Here is the decisive example. An expression wants to learn one hidden comparison. Two sequences of two contacts both answer perfectly. Each reveals only the answer. Each costs two requests. One leaves the left contact available in every possible world. The other leaves the right contact available in every world. If the promised next use is the left contact, only the first sequence works. If the promise is the right contact, only the second works. A commitment about tomorrow determines an action today. Without it, inventing a priority would insert a preference into the mathematics. The worst-case price of the same bit is **two requests** to answer, **three** to keep both contacts ready, and **six** to restore the original frame.

This is [task 85](../obl-final-20261220/Futures.obl), calculated in the language and checked in [Lean](../obl-final-20261220/FuturesCheck.lean). In the same bank, 23 apparent ties come from commuting preparations. These cases show exactly why **value, disclosure, order and continuation need different equality tests**.

| Question | Disposition |
|---|---|
| What is primitive? | Use the authored query calculus on supplied, aligned observations. Keep the comparison model, action law, resource model and progress obligation explicit. |
| What is an expression? | In the live system, one private continuing AI session. Inside it, many typed terms and many occurrences of them. A fork is a new participant with declared ancestry. |
| What does A1 determine? | With full comparison preservation and no additional reference beyond the actor, exactly identity or the actor’s turn. Nontriviality selects the turn. Admission, order and occurrence require more. |
| What does A2 determine? | Derive the set of actions that can meet an accepted obligation. In the exact public binary setting, any successful inquiry has a common preparation and one decisive split. |
| What do we implement? | Executable semantics in `.obl`, a pinned Rust compiler and evaluator, an independent Lean checker, a narrow event interface and a private journal with rebuildable projections. |
| What does “forever” mean? | A chain of verified transfers preserving specified abilities, rights and unresolved obligations under an explicit failure model. No finite record guarantees every future use. |

In this same example a complete visible answer still leaves four possible continuing states per answer. Under reversible requests, the transcript together with the final state preserves exactly the initial behavioral distinctions. If the device disappears, resumption costs two private bits beyond the answer, provided they could be acquired. [The general proof](../obl-final-20261220/Conservation.lean) connects interaction to the storage guarantee.

This edition supersedes the earlier **recommendations** where they conflict. It preserves the evidence and its original scope. The principal revision is to decision 04. Splitting the largest uncertainty first can optimize the wrong question. A blanket tie veto can stop work even when all the tied preparations implement one partial order.

### The implementation consequence found in this review

Now give the custodian only seven additional private requests, with the device still available, and require exact software resumption at the public checkpoint. Of the two shortest orders only **21** fits. If the customer was promised the left checkpoint, **neither** fits. Under that deadline an implementation that always picks the published 12 example, or always picks the cheaper 21, is wrong for at least one contract. Section 10 gives both witnesses and the lower bound.

The whole design can be tested on this example. Two equal current answers can have different futures. Two equally private releases can impose different acquisition costs. A successful mathematical procedure may be forbidden to its operator. A transfer may preserve the ability to respond without conferring the right to reveal the response.

## 02  How the language got here

The first useful distinction is between the question that motivated the language and the axioms of a particular realization. The founding [recovery and coordination brief](https://chatgpt.com/space/page_2c66fdab97448191bba0506d6ed4689b) retains “it is just charge and otherness”, “or does positivity imply that?” and the correction “the dualities emerge.” The [earlier record](../blueprint-01a288cc/README.md#L46) also preserves “positivity exists” and “two alternatives.” The comparison model below starts with a witnessed positive pair, symmetry and self-silence. Deriving the latter two from bare existence would be an additional result.

| Development | What survives the corrections |
|---|---|
| Dec 8–10, stateful expressions and checked forgetting | An expression can accept another participant's input, return a reply and change privately. Permission belongs in the view. A compiler may erase only distinctions that every authorized use can afford to lose. Preserve the old tests, including Approval at 2, 5 and 6 states under different interfaces. The later Gemini correction retires v4 Lens as the starting ontology. [Early architecture](../rust-lean-review-01a288cc/initial-lean/README.md) · [Checked-forgetting export, part IV](</Users/will/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md#L95>) |
| Dec 11–17, comparison, impossibility and cost | Force asks about all completions compatible with the present reading. Orthogonality identifies hidden pairs. Signed words can retain effects that cancel at the comparison level. Cost of deriving an answer and cost of verifying a supplied one separate. [Chronology](../force-complexity-01a288cc/README.md) · [Cost amendments](../blueprint-01a288cc/cost.md) |
| Dec 18, [Rust and Lean](codex://threads/01a288cc-d32f-75f3-a792-fdf4486cb123) and [foundations](codex://threads/01a289f0-00d6-74c3-a43b-8905d026f5dc) | Feasibility continuation lines 930, 1273, 1798, 1914, 1934, 2061, 2108 and 2223 take a blueprint through a cost correction, a 209-definition reference, radical reduction, the memory objection and shared ports. Foundations lines 291, 411, 873, 1532 and 1786 restore missing mathematical conditions, build v8 and identify the Rust-to-Lean gap. [Reduced language](../stripped-01a288cc/README.md) · [v8 spec](../../obelisk-v8/SPEC.md) |
| Dec 18–19, ArkenOS and Antigravity | The author gives the query grammar and explicitly requires both execution and selection. The ArkenOS original at line 201 says “roll it back to f22”. The executable 32-word interface arrives in a parallel development. ArkenOS later removes imported DICT.1–6 from author status. [Order](../../../ArkenOS/qntm-oblsk/obelisk/spec/ORDER.tsv) · [Rollback](../../../ArkenOS/qntm-oblsk/obelisk/spec/archive/F23-F24-rolled-back.md) · [Evidence history](../obl-blueprint-20261220/outside/FINDINGS.md) |
| Gemini, corrected live-agent account | One continuing private context per expression. Interacting participants remain distinct. Drop the proposed session-level `model(...)`. A pure branch on aligned inputs says nothing about which effect happens first. [Original correction, lines 144–251](</Users/will/.codex/attachments/0049127d-9128-4779-897d-d68dfc5b0ad0/Pasted text.txt#L144>) · [Persistence wording](</Users/will/Downloads/‎Google Gemini.md#L118>) |
| Dec 19–20, [RECOVERY](codex://threads/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6), [PLAN](codex://threads/01a29203-e7d8-72b0-a291-3d4eaa6bb09e), Hermes and sibling sessions | PLAN inherits RECOVERY before ordinal 6065. Lines 9851, 10820, 11955, 14250, 16627, 16935 and 17079 progressively demand connected proofs, executable inference, a sovereign runtime, no scheduler and no new native rules. The last correction changes the unit of persistence. [Grand Plan](../house-29203/Grand-Plan.md#L7) · [Runtime](../house-29203/network/sovereign/Runtime.md) · [Current recovery argument](../concordance-full-29078/Read.md) |

The decisive user statement at PLAN line 17079 is “Everything that occurs in an expression is .obl. The language is the logic is the math is the meaning is the memory”. Take it as a **closure requirement**. If a host operation changes which mathematical answers or future acts are possible, the operation and its dependencies need a corresponding formulation and check. Until then the host contribution is an explicit assumption or an open translation. Storage, access controls and display can implement the system without becoming extra mathematical axioms.

The instruction that “the dualities emerge” is a demand on an explanation. To start an actual calculation we must supply a domain, what can be probed and how outcomes are distinguished. Even the choice to represent outcomes by two values is a premise. Unknown, absent, refused and false must remain distinguishable whenever an interface can tell them apart.

The [ArkenOS register](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/ORDER.tsv) and [role-by-role comparison](../obl-settlement-20261220/authority/Authority.md) settle the relevant chronology. At [the author’s D7 turn](/Users/will/ArkenOS/qntm-oblsk/.arkenos/exports/elemental-foundations-transcript/transcript.txt#L239), execution and selection need justification beyond the query language. Optimus supplied the A1/A2 labels and a specific deterministic proposal in the next block. F18–F22 develop turn, crossing, trace and state. **F23 and F24 remain withdrawn.** The stronger self-enactment statement is explicitly open in [F22](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md).

The historical arc matters. The [October decisions](../obl-reconciliation-20261220/joined/rulings.tsv) distinguished content from expression relative to a reference, ordered moments from an independent time axis, and a theoretical agent from operating-system machinery. The earlier geometric and feedback programs proposed ways to prepare, compare and change a system. Claude records two expressions meeting, changing and remaining two. Cursor and Grok preserve overlapping copies of the commitment to programming a language. Gemini narrows the live expression to a continuing private session. RECOVERY rejects a global scheduler. [PLAN](/Users/will/.codex/sessions/2026/12/19/rollout-2026-12-19T23-54-19-01a29203-e7d8-72b0-a291-3d4eaa6bb09e.jsonl:17079) requires that what happens inside an expression be `.obl`. These are compatible once we separate the mathematical term, the persistent participant, the hardware or service that enables contact, and the occurrence that records it. [Timeline and primary links](../obl-reconciliation-20261220/Blueprint.md) · [Claude](../obl-reconciliation-20261220/claude/CLAUDE.md) · [Cursor](../obl-reconciliation-20261220/cursor/Cursor.md) · [Grok](../obl-reconciliation-20261220/grok/Grok.md)

The two v8 threads serve different functions. [Rust and Lean feasibility](codex://threads/01a288cc-d32f-75f3-a792-fdf4486cb123) takes the blueprint through cost corrections, a 209-definition reference, radical reduction, memory objections and shared ports. [Reduction to foundations](codex://threads/01a289f0-00d6-74c3-a43b-8905d026f5dc) restores mathematical conditions and exposes the implementation-to-proof boundary. Preserve the chronology of the [earlier reconstruction](../obl-blueprint-20261220/Blueprint.md). In particular, a causal dependency graph provides no scheduler, a noninvertible symmetry provides no general undo, and equal one-time statistics do not imply equal multistep responses. The reversible results below identify exactly where an inverse is used.

### What changed through the main conversation

| Main-thread message rows | What changed | Consequence for a build |
|---|---|---|
| 13 → 1356 | Initial architecture, 20 decisions, historical parser, proof audit, source graph | Preserve the full surface and the implementation discrepancies as migration evidence. |
| 1363 → 2860 | Resolve objections and test the proposals. The finite proof bridge, explicit growth simulation, contact law and finite inquiry supply new evidence. | Retire the claim that no exact bridge exists. Keep its scope bound to one registry. |
| 2867 → 2889 | Challenge to the assertion of complete provider coverage | Preserve inaccessible, metadata-only and mirrored histories. A repeated role label cannot confer authorship. |
| 2896 → 4442 | Reconcile sources, repair eight readings, distinguish a pair update from choosing among offers and test selective delivery. | Disclosure and restoration become separate checks. The larger menu experiment tests a conditional objective. |
| 4449 → 4512 | Derive A1 and A2 without extra premises. | Preserve the [first boundary proof](../obl-a1-a2-derivation/Findings.md). Identify admission, nontriviality, orientation, urgency and authority explicitly. |
| 4519 → 5828 | Generalize the symmetry proof, derive strict inquiry structure and connect information, custody and continuation. | Replace information gain as the general rule. Test the entire future at the point of choice. |
| 5835 → 6046 | The reader needs a usable phone edition. | Preserve the underlying ledger. Deliver readable pages and an offline interactive view as separate projections. |

Rows identify conversational messages, including the answer at 5828 absent from the earlier ledger. [Main-thread locators](../obl-implementation-edition/thread.tsv) contain digests and timestamps. [Authority reconstruction](../obl-settlement-20261220/authority/Authority.md) distinguishes direct author wording, amendments, proposals, copied text and withdrawal. D1–D7 and F1–F22 are the supplied register. Keep F23–F24 withdrawn. An available seed or deterministic tie convention in an earlier proposal supplies no universal rule.

## 03  The core and the boundary of a claim

### The calculus

For an ordered domain X and supplied Boolean probes, the semantic core of [D7](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) is

~~~text
q ::= input | other(q,q) | change(q,q)
other(p,q)(x)   = p(x) XOR q(x)
change(p,q)(x)  = p(x) AND q(x)
R → Q           iff every x,y in X with R(x)=R(y) have Q(x)=Q(y)
~~~

The last line defines the external judgment `recover(R,Q)`. It admits an exact constructive test on a finite attained table. Group rows by R. If any group has two answers, exhibit the least disagreeing pair in declared row order. Otherwise assign that group its unique answer. This proves equivalence with existence of a decoder on the attained records. An infinite or implicit domain needs a proof or a separate decision procedure. There is no observation in a vacuous case table.

In F1–F8, start with a symmetric, self-silent comparison M and allow recursive XOR of profiles. On a positive pair a,b the two rows restricted to a,b are 01 and 10. Together with their sum 11 and self-sum 00 they give all four readings. The names attached to each reading depend on the frame. The 11 here is local to those two tests. It gives no universal constant on an arbitrary domain. Fusion is pointwise XOR, so zero, cancellation, commutativity and associativity follow on profiles.

For m generators, the full comparison profile of coefficients x is Mx. Equality means that x and y differ by a member of ker M. Thus the generated comparison space is V = F₂ᵐ / ker M, with B([x],[y]) = xᵀMy. The form descends by symmetry, is alternating by cancellation, and separates vectors by construction. At rank r there are 2ʳ profiles. This construction requires no chosen metric, physical clock, orientation or energy. A label inhabiting a profile, an operation able to prepare it, and a recorded instance are further evidence. Extend three mutually unequal labels by a fourth. The sum of the first two initially agrees with the third and then differs on the new probe. An equivalence must name its observation domain.

### One test, two directions

F9–F17 supply the nonlinear extension, formulations, derivations and preservation. Keep [F12](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) intact. Use **X** for possible cases, **S** for available resources and probes, **T** for the target, **A** for allowed constructions, **C** for cost. Attach **E**, an explicit equality and observation contract, as an edition proposal. For a live task bind the owner, relevant future requests, grants, permitted failures, losses and public fields as well.

| Interface | Required preservation | A counterexample looks like |
|---|---|---|
| Representation | R → Q | Same record, different answer |
| Computation | Supplied inputs determine the result and an allowed term realizes it | A missing input, or an AND target outside an XOR span |
| Continuing state | Equal state implies equal replies and legality after every licensed future word | A common continuation separates two histories |
| Audience | (prior, message) → answer and (prior, answer) → message | A missing answer or an extra distinction |
| Action | One observation-based strategy works across every world still possible | Each world has a move but there is no shared viable move |
| Proof | The bound theorem entails the exact interpretation under the stated assumptions | A valid theorem about a different parameter, carrier or direction |

The first four rows use equality of observations directly. For the last two, preservation supplies necessary tests. A construction and a valid inference are still needed. This prevents the same word “recover” from silently assuming computability, physical access, permission, truth or progress.

**Execution ingredients.** Tₐ(x)=x+B(a,x)a is involutive because B(a,a)=0. Expanding B on transformed arguments cancels the two cross terms. Conjugation gives TₐTₓ=T_{Tₐ(x)}Tₐ, so moving (a,x) to (Tₐ(x),a) preserves the ordered composite. This proves an algebraic replacement. A rule that refuses silent pairs, a rule that swaps them and an agent that requests neither can all use that algebra. It does not choose among them. [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) · [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md)

**The resource boundary.** If two input-controlled values pA and qZ can be made available and B(A,Z)=1, then B(pA,qZ)=pq. Forming those controlled operands is R1. Bilinearity alone does not supply that ability. Count each distinct paid node in the stated acyclic program once, across all outputs. Reusing a binding differs from merging two live calls. Keep both original and optimized costs. [F9](../../../ArkenOS/qntm-oblsk/obelisk/spec/F9/text.md) · [F11](../../../ArkenOS/qntm-oblsk/obelisk/spec/F11/text.md)

### The formulation is the boundary of every result

Freeze F12's tuple **(X, S, T, A, C)**. Use a separately versioned required-equality field E in its envelope. This resolves O14.1 as a proposal and preserves the original five fields.

| Field | Required content | What could go wrong without it |
|---|---|---|
| X | Typed cases, admissibility, ordering and inhabited examples | A vacuous success or a different domain under the same name |
| S | Available readings, alignment, access, preparation, allowed constants and joint availability | Combining incompatible measurements into an imaginary record |
| T | Required output, observable permission, refusal, trace projection, continuation tests and quantifiers | Optimizing away the question a receiver will ask |
| A | Legal constructions, contacts, effect rules, execution law, selection policy if any | Confusing a permitted rewrite with an event that happened |
| C | Resource vector and optimization objective with ties | Hiding an expensive table, decoder, preparation or search |
| E | Which of syntactic, extensional, mechanical, trace, resource and contextual equality must hold | Treating equal current values as interchangeable participants |

A derivation records each rule application, ordered operands, side conditions, conclusion and cost. A proof establishes a proposition under explicit assumptions. A derivation that builds a term is not automatically a proof of the motivating assertion. [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) · [F13](../../../ArkenOS/qntm-oblsk/obelisk/spec/F13/text.md) · [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md)

### A discipline for new primitives

Require a candidate to name the cases it can distinguish or the capability it supplies. First try to express it using existing operations under exactly the same access and cost. If that succeeds, keep it as a definition with a derivation. If it fails, give a pair, a resource bound or two models agreeing on the old premises and disagreeing on the candidate. New access to an instrument, storage, an order, a live obligation or a grant belongs in the formulation. Adding syntax cannot provide it.

## 04  Logic, cost and computational completeness

### The one judgment reused throughout

Write R ⊢ q when equal retained values imply equal required answers on X. This is equivalent to a decoder on the attained image of R. Necessity follows by applying the decoder to both rows. For sufficiency choose the answer of any representative of each fibre. Constancy makes that choice immaterial. On failure return two cases with the same record and different answers. For multiple targets use their joint tuple. On an empty domain the global condition is vacuous. A claim of actual recovery requires an inhabited preparation.

For one value r compute the set of answers on R⁻¹(r). Preserve attainment and the least supporting witnesses.

| Support | Force result | What may follow |
|---|---|---|
| ∅ | Infeasible | Diagnose conflicting assumptions. Do not infer a bit. |
| {0} | Forced 0 | Return 0 and show an inhabitant and exclusion of 1. |
| {1} | Forced 1 | Return 1 and show an inhabitant and exclusion of 0. |
| {0,1} | Free | Give one case for each answer. |

A timeout, missing history or unsupported model returns no force verdict. These four statuses are independent of the four named charge profiles. The equally possible pairs {00,11} and {01,10} give the same free marginal answers and opposite forced parity. Retain joint support whenever a later operation can ask about correlations. Multiplicity, probability and relative phase demand richer data. [Association witness](../house-29203/network/meaning/words/Associations.obl) · [F16](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md)

**Finite completeness, with the construction.** S⊥ is the set of case pairs indistinguishable by all reads. S⊥⊥ contains queries constant on these pairs. Every term built pointwise from the reads preserves that agreement. Conversely, for every attained read pattern v whose forced answer is 1, form the product of sᵢ for each one and 1 XOR sᵢ for each zero. Exactly one such indicator can fire on any input. XOR them, using zero for an empty sum. The result agrees with q everywhere on X. This proves finite determination iff derivability given total aligned Boolean readings, a jointly accessible finite family, constants and unrestricted use of the paid product. A failure supplies a twin pair. The [Lean candidate](../fundamental-9d56c052/lean/ForceDictionary.lean#L663) constructs a formula or such a pair. Its displayed theorem guarantees soundness of the returned object. Leastness needs a separate ordering argument.

**Sharper boundary.** With no unit and at least one read, every term vanishes at the all-zero pattern. Conversely take a decoder on occupied patterns, extend missing patterns by zero and ensure g(0)=0. Expand it as a multilinear Boolean polynomial. Its constant coefficient is g(0), so it needs no unit. This gives the exact extra condition when 1 is absent. If the bank supplies 1 implicitly, annotate the import or verify the [zero-row translation](../arkenos-source-3e80/Read.md). With no leaves, define the availability of literal constants explicitly.

### The practical computation contract

| Claim | Status and reason |
|---|---|
| All comparison profiles | Exact within the linear span. XOR and constants give 8 affine functions of two independent bits. AND is outside it since its parity over the four corners is 1. |
| Arbitrary finite Boolean maps of accessible observations | Yes with the assumptions above. One shared ab term plus the affine bank gives all 16 two-bit functions. Indistinguishable inputs remain inseparable even with unlimited products. |
| Exact finite minimal state | Yes for a specified finite deterministic interface and all its completed continuations. This minimizes distinguishable states. Optimal probes, minimum gates and minimal reversible realization are separate problems. |
| Proof of arbitrary mathematics | A finite checker can validate a supplied proof in its declared system. It cannot be presumed to discover a proof or decide every unsupported statement. |
| General purpose computation | The finite term DAG has no unbounded loop or writable unbounded store. A finite-state closed instance eventually repeats. The candidate can describe bounded machine runs. These observations do not establish a universal interpreter in the authored language. |
| Autonomous novelty | Unbounded growth in distinguishable states needs unbounded representational capacity. The [rooted seed study](../house-29203/network/meaning/seed/Read.md#L43) spends a new cell on overflow and a moving head. After T returns it reports floor(log₂(T+1)) allocations. That is a conditional mechanism, with its own selection and growth law. |

### Completeness with exact quantifiers

With a nonempty bank, XOR gives zero and precisely its binary linear span. With AND and no unit, every expression vanishes at the all-zero reading if attained. Conversely any nonzero attained pattern has a positive coordinate to start a minterm. To require a further 1 multiply by its bit. To require a 0 replace the current partial indicator p by p XOR (p AND x). XOR the indicators for the desired patterns. Thus a target is expressible exactly when it factors through the bank and respects the attained zero constraint. A supplied unit removes that last restriction. This proves finite functional completeness on the declared inputs. Realizing multiplication through B(xa,yb)=xy additionally requires annihilating zeros, a positive pair and controlled placement. A positive comparison by itself is insufficient.

A fixed finite record under closed deterministic iteration eventually repeats if run indefinitely. A family of larger truth tables does not supply a reusable growing machine. The [uniform simulation](../obl-settlement-20261220/machine/Uniform.lean) compiles finite binary tape-control tables to terms and simulates each finite prefix with two growable lists, head, implicit blanks, controlled growth and authorized step. It preserves halting at the specified step. This is a conditional universal-machine construction once that store and iteration law are admitted. It gives no automatic discovery, unbounded resources at a fixed cost or guarantee that every computation halts.

**Cost.** Count distinct paid products in a named DAG, then separately report acquisition and preparation, joint access, comparisons, total gates, depth, peak live width, retained state, environment, messages, search, verification and proof bytes. For example the full adder has sum a⊕b⊕c and carry a⊕(a⊕b)(a⊕c). Expansion gives ab⊕ac⊕bc. Carry is nonlinear, so one product is optimal with free XOR. An optimized answer does not bound the time spent finding it.

`build` asks whether one bank fits a budget for all outputs. `encode` permits a panel of specified width and a decoder under its own charging rule. `switch` exposes whether a second branch is feasible. An explicit table scan can be cheap in its row count and exponential in a succinct input. Keep the machine before the universal input quantifier for P. NP requires a single polynomial-time verifier and polynomial witness bound. coNP concerns complements. Distinguish uniform construction from a small circuit at every size. A finite suffix cannot prove an eventual quantifier. The local `InFP` predicate needs a bridge to a single polynomial-time output algorithm before using it as standard FP. [Definitions and caveat](../substrate-29078/Read.md#L76) · [Budget judgments](../blueprint-01a288cc/cost.md#L7)

### What a growing implementation would have to expose

A finite program describes the controller. A configuration carries the two sides of the tape, the current symbol and the control state. The transition table is supplied, encoded consistently and implemented with unital Boolean control. The move exposes a stored symbol or a fresh blank. The simulation relates the two encodings before and after every authorized step, so induction covers every finite prefix. The [machine proof](../obl-settlement-20261220/machine/Uniform.lean) bounds growth by one cell per successful step and relates the halt tests. A computation requesting another cell on a capped host has exhausted its service. Treating this as the simulated machine halting would change the theorem. No finite evidence establishes unlimited physical storage.

## 05  Surface language, types and toolchain

**Use `.obl` as the semantic language, Rust as the implementation language and Lean 4 as the independent proof language.** Rust already has a working reader and evaluator for a bounded dialect. It gives explicit control of widths, representation, resource use and errors. Lean checks mathematical statements with a small trusted kernel. Keep the frozen Swift implementation for differential comparison on the intersection it implements. Use Python to construct experiments, derive witnesses and challenge the compiler. A host-computed result attached to a graph is insufficient evidence that an expression computed it. The new selector actually executes its decision circuit in `.obl`.

The [author register](../../../ArkenOS/qntm-oblsk/obelisk/STATUS.md) marks 29 items supplied. The [product layout](../../../ArkenOS/qntm-oblsk/obelisk/docs/design-v2.md) reserves separate implementation directories. The running work lives in several research trees. Their names overlap. Pin file bytes, compiler binary, dependent libraries and dialect in each run.

| Existing line | Use in the consolidated architecture |
|---|---|
| [Frozen Core](../../obelisk-core-frozen/README.md) | Swift 6.3 native reference package with JSON steps, selected results, ordered arrays and receipts. Preserve binary and supported limits. Use it as a differential reference only on overlapping semantics. |
| [v8](../../obelisk-v8/SPEC.md) | Five design layers cover comparison, reciprocal quotients, wiring and locality, realization obstructions and quantitative certificates. The Rust CLI dispatches `otherness`, `quotient`, `c76_wiring`, `shared_lift` and `trace_r`. Lean anchors selected claims. Specified syntax and numerical contracts exceed that CLI. |
| [Fundamental](../fundamental-9d56c052/rust/src/main.rs) | Rust 2021 `obelisk-lang` front end with `check`, `run`, `certify`, `emit`, dictionary and force paths. Imports v8's Rust library by path. Lean 4.36.0 sources and generated units. This is the compatibility target for real .obl files. |
| [Gamma fork](../gamma-compose-01a2913b/Report.md#L91) | Adds refusal-aware partial composition quotients. Preserve its stronger tests and independent digest. The same engine name can cover different semantics. |
| [ArkenOS product](../../../ArkenOS/qntm-oblsk/obelisk/lab/candidates/README.md) | Author-owned specification, separate lab candidates and provenance. The candidate 20-module closure and the full certificate imports are different dependency sets. Vendored snapshot reports seven passing and five failing tests. Do not infer this result for every copy. |
| [Observatory](../house-29203/network/sovereign/expression.py) | Python builds and extends executable source for each finite owner, invokes a pinned Rust evaluator and coordinates storage. SQLite and browser views serve evidence. A Swift model adapter supplies suggestions. This is a working finite integration. |

**Recommendation.** Write the production compiler and finite runtime in Rust. Existing parser, type checks, exact bit representations and native emitters lower migration cost. Rust also gives explicit control over ownership and allocation. It cannot by itself guarantee arithmetic bounds or determinism. Lean defines what a run means independently, proves selected general laws and checks exact witness objects. Keep a small dependency closure where possible, identifying all Mathlib imports where necessary. The [feasibility benchmarks](../rust-lean-review-01a288cc/languages/README.md) give no blanket speed argument against Swift. Python and browser code can propose work and present it. Any host algorithm that contributes a conclusion must be recorded and checked like any other dependency.

### All 32 words, in the order implemented

| Numbers | Vocabulary | Semantic role |
|---|---|---|
| 01–08 | `model port line case word bit read compare` | Finite scope, boundary, active line, ordered cases, signed word, constants, readings and comparison |
| 09–16 | `other change branch turn braid produce witness compose` | Disagreement, nonlinear product, pure multiplexer, transvection, factor passage, guarded production, incidence diagnostic and junction composition |
| 17–24 | `compile enact covers force switch perp cancel derive` | Future quotient, signed action, global recovery, local support, feasibility switch, hidden pairs, parity obstructions and synthesis |
| 25–32 | `reuse reversible build encode decide perp_inf prove refute` | Continuation congruence, two-sided test, cost search, width tradeoff, machine examples, asymptotic obligations and requested verdicts |

[All 32 definitions with source audit](../obl-blueprint-20261220/implementation/Source-Audit.md) · [Signatures, costs and example lines](../substrate-29078/Words.md) · [Current Rust table](../fundamental-9d56c052/rust/src/dictionary.rs)

Map `recover` to the global `covers` judgment, `force` to a specified fibre and `derive` to constructive realization where applicable. The candidate retires the token `recover`. Keep it in the mathematical account. `branch(r,y,n) = n XOR r·(y XOR n)` is valid on total aligned inputs. It cannot authorize effects in either arm. `compile` inside a program computes a quotient. Compiling a file also parses, checks and lowers it. `enact` in this implementation manipulates signed words and cannot stand in for an autonomous selector.

**Adopt two explicit compatibility boundaries.** Read existing `model Name { … }` as a file scope. In the live agent surface, an expression occurrence is the agent. There is no session-creating `model(...)` wrapper. Never rewrite the history to a fictitious deployed 31-token compiler. Retired state tables, `keep`, `wire`, `seq` and `par` remain historical syntax. If a translation cannot recover a lawful endogenous transform, keep the original dialect and mark the missing translation.

### Concrete syntax accepted by the candidate

This is a compact transcription of the [lexer and parser](../fundamental-9d56c052/rust/src/parser.rs#L43) with the [operator sets](../fundamental-9d56c052/rust/src/ast.rs#L172) factored out. Quoted symbols are literals. A question mark marks an optional group and a star permits repetition. `list(T)` means zero or more comma-separated T with a possible trailing comma after a nonempty sequence. `nonempty(T)` requires at least one. The subsequent type checker imposes further constraints.

```text
file      ::= sep model sep (statement sep)* EOF
sep       ::= ";"*
model     ::= "model" name "{" sep (member sep)* "}"
member    ::= "port" (portSpec | "[" list(portSpec) "]")
            | "case" "="? (positiveInt | "[" nonempty(name) "]")
            | "compare" ("=" term | "(" term ")")
portSpec  ::= name ("=" "[" int "," int "]")?
statement ::= tag? name "=" term | ("prove" | "refute") predicate args
tag       ::= "port" | "line" | "case" | "word" | "read"
term      ::= int | string | "[" list(term) "]" | name | "compare" | callable args
args      ::= "(" list(term) ")"
predicate ::= "covers" | "force" | "switch" | "perp" | "cancel" | "derive"
            | "reuse" | "reversible" | "witness" | "compose" | "compile"
            | "build" | "encode" | "decide" | "perp_inf"
```

The callable set contains the dictionary except `model`, `case`, `prove` and `refute`. User names match `[A-Za-z_][A-Za-z_0-9]*` and exclude dictionary and retired tokens. Integer literals are signed decimal i64 with an optional minus. The model admits at most one case specification and one comparison. The edge-list and matrix forms of comparison have different checks. Hash and double-slash line comments and non-nested slash-star blocks are skipped. Newlines are whitespace. Double-quoted strings are read byte by byte in the inspected implementation. Preserve those semantics for historical parsing and restrict portable source strings to ASCII until scalar decoding and escape behavior are specified. Keep multilingual human source beside its formalization without loss.

A subtle source-order risk follows from `parse_program`. It collects declarations and judgments in separate vectors even when their source lines alternate. Preserve an independent ordered statement stream and the original tokens for audit. Never treat the vector grouping as the chronology of an enacted interaction. Name occurrence numbers are local to a parse. Bind them to the source revision before creating permanent references.

**Package rule proposed for edition one.** One file, one model scope, one explicit dialect. No ambient search path. Resolve imports in the manifest by logical module name, exact source digest, exported type, required profile and permitted capability. Reject duplicate exports and cyclic static imports. Use explicit encounters for feedback. Link only checked projections between case spaces. A module cannot read a sibling’s owner state through a name resolution rule. Require the compiler to return the dependency closure as part of elaboration. These are new packaging proposals, with no claim that the current parser reads an import statement.


### A real source fragment

From [Derivation.obl](../house-29203/network/meaning/words/Derivation.obl). The ordered cases are ff, ft, tf, tt.

```text
model Derivation {
 case [ff,ft,tf,tt]
}
read a = [0,0,1,1]
read b = [0,1,0,1]
read both = change(a,b)
read eitherButNotBoth = other(a,b)
prove covers([a,b],both)
refute covers(eitherButNotBoth,both)
prove derive([a,b],both)
refute derive([eitherButNotBoth],both)
refute build([a,b],[both],0)
prove build([a,b],[both],1)
```

The XOR column collapses ff and tt, whose products differ. No decoder using only XOR can recover the product. Both original readings suffice. One paid node meets the budget. The source's `prove` and `refute` specify expected polarities. Record the actual verdict and whether the expectation was satisfied independently of any Lean check.

### What a type has to prevent

Keep the [v8 typing distinction](../../obelisk-v8/SPEC.md#L9) while lowering into the smaller vocabulary. In the proposed intermediate representation, write `F,E ; Γ ; H ⊢ e : τ ! ε`. F and E select the question and required equality. Γ resolves names to exact revisions. H is a set of authorized handles to occurrences. ε specifies what can be read, disclosed, consumed or changed and in which order. The notation belongs to the checker.

| Rule | Conditions and result |
|---|---|
| Supply | A declared, accessible reading over X gives `Query[X,Bit]`. Acquiring it can consume a preparation. Reading a previously supplied immutable column is pure. |
| Compare | Given p and q of that same type, a joint preparation witness and compatible effects, `other(p,q)` has that type and the combined dependencies. Matching row counts alone is insufficient. |
| Product | The same premises plus permission to use the stated nonlinear resource give `change(p,q)`. Cost is the union of paid node identities plus this node. Shared ancestors are counted once. |
| Panel | A jointly authorized tuple has type `Record[X,τ₁×…×τₙ]`. Retain its order and nesting. A heterogeneous tuple is never an untyped vector of bits. |
| Judge | For `R : Record[X,Y]` and `q : Query[X,Z]`, produce evidence of factorization or a counterexample, with an explicit scope. A verdict is evidence about an expression. Using it as an input reading requires a declared encoding and grant. |
| Encounter | A typed request to a port checks permission against the relevant heads, then produces an observable reply or refusal and a vector of successor heads. A contact proposal has no write effect until commit. |

**Two diagnostic examples.** Given a column from yesterday's case order and another from a reordered copy, reject pointwise comparison until a permutation identifies the rows and is applied to both the values and evidence. Given two authorized calls to the same destructive measurement, a common name cannot justify eliminating the second call. A stored result may be read twice only under its own reuse contract. These rules also explain why an archival source ID cannot become an extra model sensor.


### Compiler contract to freeze

1. **Capture.** Save exact bytes and source revision before parsing. Require the dialect and dependency manifest. Never infer semantics from the filename alone.
2. **Parse.** Preserve ordered occurrences and half-open source ranges. A parser-local integer is scoped to that source revision. Assign stable owner identity outside the syntax tree.
3. **Resolve and type.** Use qualified bindings and finite nonempty case lists for inhabited claims. Distinguish a bit, an ordered column indexed by X, a profile in D, a signed word with width and phase, a port, a line, a tuple, a partial transform and a judgment. Require explicit transport between domains. Reject unbound reads, duplicate declarations, misaligned columns and illicit use of a judgment as a bit.
4. **Elaborate.** Lower named definitions to a typed acyclic graph with ordered operand slots. Preserve each occurrence-to-node mapping. Validate effects and joint accessibility. Keep pure calculations distinct from consuming, revealing, measuring and issuing actions.
5. **Check and optimize.** Attach the required E, proof obligation, counterexample path and cost vector to every replacement. Share pure paid nodes only under declared sharing. Preserve duplicates when multiplicity, history, ownership or cost is observable.
6. **Evaluate.** Use exact finite operators. Return a decoder, collision, successor quotient, derivation, witness or explicit failure. Capture all assumptions supplied by the host, including generated input columns.
7. **Validate and lower.** Bind the actual source, elaborated term, operands, target, witness, statement, imports and generated instructions. Verify the declared projection after lowering. Unsupported targets must decline that operation.
8. **Continue.** Commit the resulting expression revision, evidence and permitted outward view together. A receiver brings its own input and additional questions. Its response becomes a new occurrence linked to the original exchange.

Preserve this vocabulary as a versioned historical surface. In particular `model` opens file scope in the existing reader. It does not create a session. For the first trusted edition accept a declared finite case order, aligned supplied reads, ordered tuples, named pure definitions, `other`, `change`, and checked positive or negative judgments for coverage and force. Require explicit feature tags for algebraic, execution, synthesis and quantum profiles. Reject a program requesting unsupported semantics before effects. This is a release proposal and leaves the historical dialect readable under its own edition.

### Freeze the first executable boundary

Use an outer manifest for the dialect, exact implementation and proof environment. The following profile names are proposed configuration values. They add no keywords. The parser can recognize a legacy term and still refuse to admit it to a narrower target.

| Profile | Allowed contract | Admission test |
|---|---|---|
| finite-1 | One explicit nonempty ordered case bank. Supplied aligned Boolean columns and unit only if declared. Ordered records, named acyclic terms, XOR, paid AND, signed requests for coverage or force. | Type, source and budget checks plus an attained witness or collision. Reject opaque generated reads as derived facts. |
| legacy-32 | Preserve the candidate grammar, implementation digest, feature set and historical result. | Isolated reader. Require per-command validation before importing any result into finite-1. |
| guard-1 | A declared guarded crossing on oriented sites, finite menu, tracked original question, grants and request budgets. Finite strategies lower to core circuits when justified. | Replay every legal branch against the contract. Absent a checked lowering, identify the strategy generator as external. |
| growth, signed or physical | Separate store and iteration, signed lift or device access. | Outside the first release. Each requires its own evidence and resource accounting. |

For finite-1 require an exact case key for every supplied value. Reject mismatched domains even when their lengths agree. Reject empty input domains, negative prices, unsupported mandatory extensions, unbound references and circular definitions before evaluation. Keep an empty *fibre* as an explicit result on an inhabited domain. Require a declared coercion and witness to turn a multibit record into a bit. Keep effects outside evaluation of the pure DAG. A caller cannot manufacture a right by writing a port name.

## 06  A1 and A2 · Interaction, cause and choice

**Separate applying a query, transforming a target, admitting an encounter and making it occur.** Once the query and input are given its value follows. A comparison answers a question about the pair. A positive value alone supplies neither a right to act nor a schedule.

### A stronger classification of interaction

The [previous argument](../obl-a1-a2-derivation/Findings.md) assumed in advance that a target could only stay put or add the actor. That restriction can be derived. The replacement hypothesis is an explicit symmetry requirement. It has independent content.

Take the separated alternating comparison space above, a visible actor a with B(a,z)=1 for some z, and a total transformation F of the targets. Require preservation of B between **every pair** of targets. Require F to commute with each comparison-preserving involution that fixes a. In words, if we change coordinates in a way that leaves the distinguished actor and all comparisons intact, the rule cannot secretly depend on a second distinguished object. Arbitrary permutations of the original labels may give a much smaller symmetry group. The hypothesis concerns the whole generated space.

**Theorem.** These two conditions hold exactly for identity and

~~~text
T_a(x) = x + B(a,x) a .
~~~

No linearity of F, local form, finite dimension or previously enacted turn is assumed. [Lean equivalence](../obl-final-20261220/Rigidity.lean) · [Axiom record](../obl-final-20261220/Rigidity.log)

1. Preservation and separation make F injective. For any c, the mathematical map T_c is an involution preserving B. Expanding gives two identical cross terms, which cancel, and B(c,c)=0. These are symmetry tests available in the proof. No agent has to execute them.
2. When B(a,c)=0, T_c fixes a and commutes with F. Injectivity implies that T_c fixes x exactly when it fixes F(x). Therefore B(x,c)=B(F(x),c) for every c silent to a.
3. Choose z with B(a,z)=1. Every other nonsilent c has c+z silent to a. Apply the equality there. The difference between the two profiles is a single bit f(x)=B(F(x),z) XOR B(x,z) times the profile of a. Separation gives F(x)=x+f(x)a.
4. Substitute this form in preservation. One obtains f(x)B(a,y)=f(y)B(a,x). Setting y=z gives f(x)=f(z)B(a,x). The bit f(z) chooses identity or turn. Both commute with the required symmetries. A preserving involution is onto and respects addition by separation, proving the converse.

If a is silent to everything in the separated space the same fixed-point argument with every c forces identity. Before quotienting, a hidden radical component can change undetected. If only B(a,x) must survive, x and x+a always give the same actor comparison. If a second reference c is available, T_c can supply a different preserving transformation. If preservation is dropped, the constant map to a respects the stated symmetries. These countermodels locate the real assumptions.

### Crossing, admission and occurrence

**Nonidentity for a visible actor** selects the turn under those hypotheses. It is effective exactly on positive comparisons. To move a past x while retaining the ordered product of turns, the new front turn must be T_a T_x T_a⁻¹ = T_{T_a(x)}. Choosing the label T_a(x) gives the F19 forward crossing (T_a(x),a). Identifying a specific representative needs faithfulness or a convention. A silent F19 crossing swaps the ordered slots. The guarded law used below refuses silently paired motion and returns zero with both slots unchanged. These are different operational choices. An admitted reading can also report success without changing the measured object.

For first-edition live encounters use an immutable causal cut. An offer declares actor, recipient, orientation, capability, law version, port type, multiplicity, cost, field access, visible refusals and validity at both heads. Check authority, assent, preparation and compatibility on that cut. A sender asserting a known value must have a nonempty support on which it is constant. A measurement instrument may instead lawfully acquire a fresh result. Reserve consumed resources, revalidate at commit and issue one atomic local revision per affected owner under the selected protocol. Record conflict, denial, silence and provider failure separately. A research method that needs simultaneous multi-owner commit owes a protocol for that stronger property.

Keep all comparisons, maps and grants fixed. A service receiving no invocation can remain idle. Invoke it once and it can make an admissible transition. The static premises have the same truth values in both histories. Even a rule saying a transition exists at every point does not assert its occurrence. **A1 gives a conditional transition. Progress needs a further commitment.**

Distinguish a stored question from an accepted live obligation. A stored question is a capacity. Create a standing obligation only through an authorized event. Under that obligation, an unresolved question with a certified finite continuation must be served while its assumptions hold. This is the smallest progress rule I recommend adding. It is a design decision. A rule requiring all questions everywhere to pursue their own answers would create obligations from quotation, speculation, mutually incompatible goals and unaffordable tasks.

### Derive a policy before optimizing it

Let C contain the worlds with the same present permitted view. Track the original world alongside its current state whenever the question concerns the past. Include the remaining budget, commitments, grants and required final capabilities. A prescribed single act must lie in the intersection of the successful menus across C. Knowing that each world has some successful act changes the quantifier order and is insufficient.

For finite inquiry, initialize W₀ with classes where a common decoder can return the required answer now and the final conditions hold. To form Wₖ₊₁ keep Wₖ and add classes admitting an action which

1. is legal across the class and within budget,
2. respects all present disclosure, execution and future-use constraints, and
3. takes **every attainable reply** to a class in Wₖ after updating both the physical state and the permitted knowledge.

Necessity follows by cutting off the first step of any valid bounded plan. For sufficiency attach the winning continuation for each observable reply. The least k is the worst-case reply depth under unit price. Inductively selecting a rank-decreasing act terminates within that many steps **if execution actually services each step** and the environment honors the contract. For weighted cost change the recurrence. For potentially unbounded recognition, failure of a truncated search means only that no plan was found within that bound. A finite closed search can certify impossibility.

An accepted obligation plus a unique viable first act forces that choice. Several viable acts leave a set. Merge orders only under a proved interchange law for the selected observations. A deterministic choice respecting relabeling must be fixed by every symmetry of the visible situation. On a finite orbit a fixed representative suffices by transport. If symmetry defeats individual choice, retain the invariant set, use an authorized priority or record an unresolved conflict. If waiting is allowed, make it explicit. If progress is required and no plan exists, record an unmet obligation. Abstention does not discharge it.

A counterexample to the previous scoring default fits in four worlds. Given two independent bits, a request for their parity and a one-reply budget, each individual bit and a parity instrument split the worlds evenly. Only the parity instrument answers the question. It must actually be available. If two replies are permitted the two individual probes suffice in either order. [One-reply source](../obl-a1-a2-derivation/Decision.obl) · [Menu-dependence counterexample](../obl-reconciliation-20261220/live/Pair.obl)

### A public binary inquiry has a forced form

Fix one prior class and an unresolved binary answer q about the original world. Suppose the available instrument at each declared action deterministically returns a bit and updates state. A finite strategy sees only its previous replies. The reader sees the whole request/reply sequence and its end. Require recovery and no further distinctions within an answer class. Legality must hold throughout the reached branch.

**Theorem. A successful strategy exists exactly when there is a finite common sequence of legal requests with constant replies over the surviving worlds, followed by one legal request whose reply is q or its complement.** The preparatory requests may change every state. They must do so without separating any worlds in the class.

Before the first varying reply every request is common. If all replies were constant the two answers could never be distinguished. At the first varying reply, any separation of equal-answer worlds would already be a permanent difference in the transcript. Two answer classes and two possible replies force either the answer or its complement. Conversely stop at such a request and decode it. [General Lean equivalence](../obl-final-20261220/First.lean) · [Axiom record](../obl-final-20261220/First.log)

This is stronger than the one-reply result. It covers state changes and arbitrary finite adaptive strategies. Deterministic requests and stopping are reconstructed from the reply list in the proof. Time, variable prices, sender identity, explicit denials and external traces require additional observations if exposed. With a required postcondition you may have to continue after learning the answer. With more answers the first split can be any permitted partition of those answers. With private intermediate observations the restriction is much weaker.

**Practical effect.** A policy that refuses every request with zero immediate information gain can reject every valid first move. The complete strict strategy for task 30 obtains three predetermined replies before learning its one bit. Progress here is decreasing remaining work, even while the uncertainty about the answer stays exactly the same.

### Tie handling in the presence of an obligation

The set of winning actions is computed over the participant’s permitted view. It can be a singleton, several representatives of one proved interchange class, several genuinely different futures, or empty. Keep the set in the receipt. Permit a stable representative of an equivalence class only if the contract authorizes it and E hides the differences. If a promised deadline demands one of several distinct futures, specify arbitration *when the obligation is accepted*. If no lawful arbitration exists, report the missing right before accepting that service. Indefinite abstention after promising progress fails the service. A hidden ID ordering and an unrecorded host scheduler both change the specification.

Use an explicit rank for a bounded duty. If the participant follows a winning witness, each actual reply decreases its remaining rank and the base case discharges the obligation. A failure of delivery, missing reply or unavailable resource is covered only if it appeared in the branch model. The environment must actually grant the promised opportunities to step. Queue fairness and remote completion require a separate implementation argument.

## 07  Contact, autonomy and the evidence against split-first

### Contact, independence and feedback

Preserve four structures that are often all drawn as a graph.

| Structure | Vertex or carrier | Relation with actual meaning |
|---|---|---|
| Comparison | Items and induced profiles | D or lifted B records which pair compares positively. |
| Contact | Live occurrences and boundary ports | One port incident to several occurrences is a single joint attachment. Pairwise projections may lose a common witness and future reattachment behavior. |
| Causation | Attempts, authorized observations and committed events | A result was available to, consumed by or changed a later act. Causal influence needs a specified intervention and control. |
| Evidence | Versioned formulations, claims, derivations and checks | A named obligation was supported, limited, superseded or refuted under particular assumptions. |

An elementary exterior agent in the two-port realization has two distinct ends. Sharing a port permits a contact test. Generalize to incidence sets without replacing them by cliques. Three agents at one common port and three agents sharing three pair-specific ports can have the same pair graph. Only the first has a triple junction. In the specified matrix model the shared-one test needs a **nonzero** commutator N with N²=0. Then its kernel identifies the common direction under the model's premises. A vanishing scalar alone can be degenerate. Require incidence before using proximity or coupling strength to weight a witness. [Hypergraph](../../obelisk-v7/core/Obelisk/Readings/Games/Hypergraph.lean#L11) · [PortGraph](../../obelisk-v7/core/Obelisk/Readings/Games/PortGraph.lean#L9) · [SharedPort](../../obelisk-v7/core/ObeliskV6/Forms/SharedPort.lean#L248)

Distinguish composing query expressions by substitution, composing admitted transformations in order, and joining owners at a port. For substitution check carrier, orientation, effect, alignment and resource assumptions. For transformation require the intermediate state to be in the next domain. For owners check authority and mutual acceptance at the same parent cut. Read old heads together, produce both new heads together. A link never grants ambient access to a neighboring context. A proposed zero-delay cycle needs a unique certified solution or a defined refusal. Otherwise feed the reply into a later version. A cycle in the conceptual network can have an acyclic sequence of enacted versions.

### A concrete inhabited execution law to consider

**Recommendation for the first finite profile, not a new native instruction.** Generalize the existing [room](../house-29203/network/sovereign/Runtime.md) and [admission example](../house-29203/network/sovereign/Admission.obl). Each owner i has a nonempty set Hᵢ of candidate functions on a fixed finite ordered key domain, represented by an executable Boolean membership column mᵢ. Initially all functions are possible. Each key k has a supplied column pₖ of its answers. A receiver can have different prior observations. Any two domains require an explicit key and answer mapping.

1. A request identifies parent heads, participants, port, direction, key, scope, valid grant, budget and request identity. An offer may carry b only if `force(mᵢ,1,pₖ)` forces b. A guessed answer is a proposal and imposes no constraint.
2. For an allowed offer, a receiver computes its next expression as `change(mⱼ,pₖ)` for b=1 and `change(mⱼ,other(unit,pₖ))` for b=0. Test nonemptiness and receiver assent. For multiple offers compute all intersections from the pre-event snapshot. Never let a newly received answer retroactively qualify an offer in that same exchange.
3. If a guard fails, record the refusal and leave the mathematical heads unchanged. If all guards hold, commit the separate new expression heads and the event atomically. A genuine repeated reading changes history even when the support is unchanged. A duplicate delivery of the same request changes neither mathematical history nor effect count.
4. On a singleton table synthesize a term and verify its values on every key. A later participant can execute that term on its own key. Keep the full owner lineage even if several expressions induce the same table.

**Concrete instance.** On keys 00,01,10,11, AB holds 0,1,?,? and BC holds ?,?,1,0. Each has four candidates. Their shared port B admits reciprocal transfers of 00 against 10, then 01 against 11 under the room's other guards. Each owner's support goes 4 → 2 → 1. The resulting function is x XOR y. AB and CD lack a direct contact. A contradiction must refuse. Repeating the accepted 00 reading preserves the singleton while extending the source. [Existing implementation](../house-29203/network/sovereign/expression.py#L14) · [81 partial-table test cases and controls](../house-29203/network/sovereign/test_expression.py)

**Why this gives a function.** Once request, guards, parent states and exogenous replies are fixed, all supports, force answers and intersections are unique. A specified priority over simultaneous error reasons yields one refusal result. Atomic commitment leaves one successor tuple. Induction gives one mathematical trajectory for an ordered request sequence. This is an argument for the specified relation. The deployed transaction layer and a general law for all Obelisk phenomena require their own validation.

### Additional laws can force local decisions

An event log can preserve a timestamp without admitting a clock into the theory. A causal order can have several minimal differing events. A minimal event relative to two histories requires the histories, a difference and a suitable ancestry condition. The empty history is still compatible with the comparison equations. [First crossing argument](../01a2820c-untracked-v7/first-event/Causality.md#L36)

In the Palomar ten-port inverse-origin construction, constrain an unknown common law to R(k) AND F(j), with k the minimum neighbor degree at the receiver and j counting common neighbors passing an unknown comparison of degrees. Demand a singleton at the first three positions of that law's own trajectory on the specified preparation. The surviving 256 descriptions agree on the reachable continuation. The first sends are 7→0 and 5→7. The turn is algebraically reversible while its inverse can become inadmissible. A broader law or changed initial edge has rival behavior. [Hypotheses, witnesses and competing models](../obl-settlement-20261220/foundations/FOUNDATIONS.md)

- On the supplied eight-contact graph, 97 preparations can continue. A record that must direct one common viable action and determine its own successor has a unique minimum of 29 classes, with 24 forced classes and five binary choices. Every named request needs a different 33-class record. The reversible factor is yet another 32-value object. The underlying graph alone supplies no required action and retaining full named choices is stronger than sustaining one path. [Minimum operating record](/Users/will/Developer/obelisk-v6-wt/gamma-necessity-01a2913b/Report.md:5)
- Repeating the actual ordered F19 crossing on the same two factors allows zero second moves for the old receiver, even though allowing a different sender leaves all 32 policies. For the supplied guard on simple graphs, indefinite repetition at a fixed receiver selects at most one partner wherever one exists. Making repetition possible in both directions by the least virtual extension selects policy 31 in the original wiring. At preparation 150 it chooses G, while the demand to certify the original source chooses E. Requiring both as hard goals leaves no policy. [Guard and conditional selector](/Users/will/Developer/obelisk-v6-wt/gamma-joint-01a2913b/Report.md:5), [decisive conflicting decision](/Users/will/Developer/obelisk-v6-wt/gamma-joint-01a2913b/Report.md:112)

### A small counterexample that fixes the boundary

In [Pair.obl](../obl-reconciliation-20261220/live/Pair.obl), receiver R has worlds 0,1,2,3. Sender A can supply the low bit at price one and has value one. B could offer the high bit for free. Both split R two against two. Hold A, R and their rights fixed. Vary the status of B and its hidden value.

| B ready | B value | A chosen | Selected next support |
|---|---|---|---|
| No | 1 | Yes | 1, 3 |
| No | 0 | Yes | 1, 3 |
| Yes | 1 | No | 2, 3 |
| Yes | 0 | No | 0, 1 |

The first and third rows have the same A–R inputs with different selections. A decision function of that pair alone is impossible here. The visible menu determines selection without B’s private value. The last two rows show why it cannot also determine the purchased result. With a selection bit, A’s gated contribution is pair-local in this example. All seven native judgments check these distinctions. The two-person Markov encounter survives as a conditional update. A competition among three participants needs the missing information, even if the winning transfer is dyadic.

### The previous 108,000 rows missed a branch

The [earlier trial](../obl-settlement-20261220/runtime/README.md) had two independent binary keys over four worlds. On two surviving worlds every informative split is 1 against 1, on three it is 1 against 2, and on all four each key splits 2 against 2. Thus when two informative offers compete, the worst remaining size always ties. A price-first defect could pass the whole set.

The reconciliation study generated a [native Boolean circuit](../obl-reconciliation-20261220/live/decision.py) for each finite width using `other` and `change`. It forms readiness, unary cardinality thresholds, the ranking, abstention, debit and next support. A separate set implementation compares all outputs. The two-key regression gives 54,000 no offers, 20,880 no progress, 3,456 ties and 29,664 selections. A second family uses all 255 nonempty subsets of eight worlds, two offered coordinates, three specified sender preparations each and all binary costs and credit. Of 18,360 rows, **1,280 compare unequal worst sizes and 256 select the more expensive answer**. Another 1,024 vary the eight rights and readiness inputs over a fixed support and four source-value combinations.

For example, T = {0,1,3,4}. The low bit splits 2 against 2. The next bit splits 3 against 1. The declared objective buys the low bit even though the other is free. These trials exercise a decision that could previously be silently dropped. They measure neither general optimality nor honesty of the sensor. The circuit computes candidate updates. Reservation and external commitment are still host obligations.

The larger run covers 127,384 cases across these three families. It validates the declared split objective on those inputs. Keep it as a regression test for that objective. Its selection circuit cannot be used as the general A2 law. An uninformative positive move may prepare the only lawful next split. A cheap, informative move can disclose an unauthorized distinction. A pair-local update may be well defined even when a third participant changes which pair is approached.

The original [two-offer simulator](../obl-blueprint-20261220/index.html) is historical. The current decision tool in this edition prices acquisition and checks postconditions. The [larger reconciliation reader](../obl-reconciliation-20261220/index.html) preserves the evidence behind the change.

## 08  Inquiry under locality and disclosure constraints

Use the following specific A1 law. A site holds a formal binary vector. Request an oriented edge with source x and target y. Return B(x,y). On zero leave both unchanged. On one replace the ordered pair by (x+y,x). Three positive applications restore the pair. The guard is the observed bit even if the entire displayed comparison table happens to be unchanged. Distinguish the observation, its effect on formal vectors and its projection into a table.

### When the interior is private

For a chain of ordered slots, start with singleton intervals. Merge adjacent intervals when some original cross comparison is one. Repeat to stability. The finest stable partition and the full within-block forms are the **exact state for all finite words of these guarded requests**. Consecutive blocks are mutually silent. Remote entries can be discarded for this interface. Order independence follows because every proposed merge stays inside every stable partition. The nontrivial necessity direction uses the spanning property of attainable endpoints of solid frames to expose any retained difference. [All-length argument](../obl-settlement-20261220/contacts/Theorem.md) · [Endpoint proof](../obl-settlement-20261220/foundations/EndpointSpan.md) · [Second derivation](../obl-settlement-20261220/inquiry/tree.md)

If the adjacent comparisons alone are initially known, every other entry is free and one original chord is requested, an unrestricted private adaptive inquiry succeeds exactly when there is at most one silent adjacency between the endpoints. With two silent cuts, set all other unknowns to zero except the remote requested chord. Varying that chord cannot enable either cut. With at most one cut the two sides can be prepared internally and their endpoint bases tested. The inverse operations restore the frame as needed. The prior finite census checked every pairing through seven slots. The all-length claim rests on the argument.

### When the complete inquiry is visible

Generalize the chain to a finite tree. Fix one direction for each edge. Supply all initial tree-edge comparisons. Leave **every nonedge bit independent**. Ask for one original nonedge using the same guarded requests, with no permitted disclosure beyond its value. There are no final-state requirements in this theorem.

| Distance along the unique path | Necessary and sufficient | Shortest requests |
|---|---|---|
| 1 | Already known | 0 |
| 2 | At least one of the two edges is positive | 2 |
| 3 | Both outside edges are positive | 3 plus one for each outside edge directed from the inner vertex toward the far endpoint |
| 4 or more | Impossible | No finite strategy |

**Proof.** While every reply is still constant, the only changed components can be disjoint positive pairs, each in one of the two noninitial rotations. This follows by induction. In a rotated pair, either slot includes the original vector of its partner. A request crossing from such a slot to a different component necessarily contains a free nonedge term. Indeed two adjacent disjoint connected components of a tree have just one original edge between them. Every additional pair in the expansion is a nonedge. Supports lie in disjoint sets so these terms occur once each and cannot cancel. The reply varies. Within a pair, another rotation or a return to the original basis is possible. Between untouched singletons a positive edge creates a new pair. This proves the invariant.

The decisive reply must contain precisely the target as its only free coefficient. A request sees at most two paired components and hence at most four vertices on a path. At distance two a single rotation at either positive edge brings the required far endpoint into the comparison, possibly adding a known bit. At distance three both outside edges have to rotate. Each inner slot must contain only the corresponding far endpoint, since a sum would include an extra unknown at distance two. A far source moves inward after one rotation. A far target needs two. The middle test finishes. These constructions meet the lower bounds. The result uses a tree and the free completion domain. Cycles, side information, restricted worlds and new instruments require a fresh analysis.

For a left-to-right chain the distance-three price is four. For 0–3, request edges **0, 2, 2, 1** on an initially positive left and right pair. The two inner slots now contain exactly the original vectors 0 and 3. Their comparison is the answer. A fully positive path of length four is solvable privately, yet impossible under this exact public contract. [Chain check through ten sites](../obl-final-20261220/locality.json) · [Tree check](../obl-final-20261220/trees.json) · [Independent symbolic representation](../obl-final-20261220/trees.py)

Take four slots with only 1–2 positive. A hidden 1–3 can activate the neighboring boundary. If that bit is zero and both 1–3 and 2–3 vanish, no internal change at 1–2 can cross into 3. Provided 3–4 is also silent, 1–4 and 2–4 are forever invisible to this interface. The final sizes 2,1,1 admit four assignments of the two hidden bits with exactly one reply language. Receiving a new external port exposing 1–4 would invalidate that erasure.

The proof shows that every merged block can be brought to a configuration with all adjacent comparisons positive. Its two ends can expose bases of the entire block. Independent excursions in neighboring blocks then test their whole cross rectangle. A stable boundary can never be activated by internal moves. The resulting counts of distinct future states for lengths 1 through 8 are **1, 2, 7, 50, 788, 26,282, 1,771,437 and 237,243,586**. At seven, 21 fixed bits still suffice and are necessary globally even though many preparations have invisible entries. There is no promise of uniform savings in bit width.

[The theorem and counting formula](../obl-settlement-20261220/contacts/Theorem.md) · [Triangular-form proof](../obl-settlement-20261220/foundations/EndpointSpan.md) · [Second proof](../obl-settlement-20261220/inquiry/tree.md) · [Exact census](../obl-settlement-20261220/contacts/census.txt) · [Learn by contact only](../obl-settlement-20261220/contacts/decoder.py)

The decoder uses n and a reply callback. It plans a basis of endpoint exposures inside each known block, asks all crossing tests with restoration, then changes basis and merges. It returned the exact record and restored the initial basis in all 33,867 cases through six positions and 100 sampled cases each at seven and eight. Its search can be expensive. A state representation and an optimal plan to acquire it are different deliverables.

### The five-request benchmark and its scope

Under the [bounded protocol](../obl-settlement-20261220/inquiry/Protocol.md), an adaptive receiver can answer 57 of 96 tasks in at most five calls versus 54 for fixed words. The difference consists of 63, 65 and 66. An independent receiver answered 456 of 456 in-scope cases. The same policies achieved 2,424 of 3,192 on the additional worlds, with 20 of the 57 policies perfect on their entire wider test class. Keep this result separate from the unbounded request and public disclosure experiments below.

### Follow task 63 through the stack

The agent has possible worlds 632, 594, 882, 598, 852, 630, 818 and 638. They share adjacent mask 10. Ask positions 1,1,0. After a zero at the third request, ask 2 and complement that answer. After a one, ask 1 then 2 and return the last answer. This tree works in four or five requests, without consulting a world ID. It gets 40 of the other 56 right. Mask 10 has two silent links on the requested interval, so no amount of continued contact could make one policy correct on the entire 64-world class.

[Earlier finite source](../obl-settlement-20261220/inquiry/native/task63.obl) · [All 57 native results](../obl-settlement-20261220/inquiry/run.json) · [Lean declarations](../obl-settlement-20261220/inquiry/Policies.lean) · [Checked dependencies](../obl-settlement-20261220/inquiry/Policies.log)

The [translator](../obl-settlement-20261220/inquiry/compile.py) unrolls the guarded world update and the reply tree into finite Boolean columns. Each node emits an active bit, two action bits and a reply bit. Unused trailing slots are zero. The pinned Rust evaluator reproduced all 3,648 traces, including off-menu cases. On a further [same-host repeat](../obl-settlement-20261220/audit.json), all 57 complete native response byte strings matched their saved hashes. The policy's decision logic uses reply bits. The simulator has the full world table. The scoring column compares with the original target. The final `prove force(inside,1,errorBit,0)` constrains the eight declared worlds. Lean checks that finite equality for each new source. It does not prove a physical device made those contacts or that the other 56 outputs are correct. A receiver that can inspect the simulator's private columns would violate the experiment.

### Remove the depth cap, then constrain the audience

The prepared bank contains 96 tasks, each with eight candidate five-site forms sharing the adjacent comparisons. Bit positions enumerate the upper triangle in lexicographic order. The target is original bit 2, comparison 0–3. An action j means the current pair j,j+1, numbered from zero. Candidate restriction can make shorter solutions possible than the free-completion theorem. This is a retrospective exact calculation on the named bank.

| Minimum distinct complete transcripts for an exact answer | Tasks | Consequence |
|---:|---:|---|
| 2 | 26 | One observable transcript per answer |
| 3 | 15 | At least one answer splits into multiple transcripts |
| 4 | 23 | Includes task 63 |
| 5 | 5 | Includes alternative tradeoffs between answer classes |
| 6 | 2 | At least six leaves |
| Impossible | 25 | No exact policy even with private intermediate readings under this model |

**71** can be answered with private intermediates. **45** of those require a broader public distinction or a genuinely private interior. The minimum worst number of transcripts attached to a single answer is one for 26, two for 38 and three for seven. This is a combinatorial measure of distinctions. It is neither an expected information measure nor a fixed wire length.

### Why the minimum is exact

At any subset of original worlds with one answer, stop with one leaf of that polarity. Otherwise explore to closure all ordered tuples of current states attainable by requests returning a common bit on that subset. Keep the original hypothesis index even as the current table changes. Each varying reply defines a split of the subset. If there is no separating path, no successful policy can have its first split there.

For each split solve both smaller subsets and add their two-component leaf counts. Delete dominated pairs. It is sound here to start each child back at its original preparation. Every positive update has inverse equal to two more requests on that edge. Refusals are self-loops. The path and all its replies are already known on the branch. Restoring in reverse order adds no variation. Conversely replaying the path from the original worlds reaches the child states without adding distinctions. This proves optimality by induction, in both directions. It does not minimize requests. Reversibility, fixed access and no time limit matter. Do not import this reduction into a consumable or irreversible protocol.

Two implementations agreed on all 96 frontiers. One stores ordered world tuples. The other stores transposed bit columns. An additional replay uses explicit vectors, checks every actual inverse and compares each whole trace with its compact code. The 71 new `.obl` circuits compute their guards, branch decisions and answers on all 568 prepared rows. For each circuit the native evaluator and Lean check answer equality, recovery from the trace code, and the correct polarity of the converse. These are finite mathematical simulations on supplied world tables. A live receiver has no access to the realized world index. [Search](../obl-final-20261220/exposure.py) · [Independent solver](../obl-final-20261220/independent.py) · [Paths](../obl-final-20261220/paths.json) · [Compiled studies](../obl-final-20261220/Policies.lean)

### Three tasks expose the architecture

**30. Preparation without immediate gain.** Each of 0221, 2021 and 2201 is shortest. The 0 operation commutes with each 2 because the two pairs are disjoint. The final 1 requires both preparations. A dependency diagram captures one order constraint and one independent operation. Record the actual order when it is visible. If a shared grant or observable cost makes the two orders differ, prove interchange again.

**63. Computability can exceed the release right.** Worlds 632 and 594 both have answer zero. The minimum-leaf example starts by asking 1 then 0. It sees 10 in the first world and 11 in the second. This already discloses an extra distinction. The exhaustive search reaches nine common-prefix tuples and finds no target-only split. The minimum is two transcripts per answer. The previous depth-five policy answers this menu privately. Publishing its route changes the contract. [New policy](../obl-final-20261220/policies/Policy63.obl) · [Earlier depth policy](../obl-settlement-20261220/inquiry/native/task63.obl)

**85. The obligation chooses.** Write x,y,z for initial slots 1,2,3. Both local comparisons are one. Sequence 12 reads B(x,z) second. Sequence 21 reads B(x,y+z)=1 XOR B(x,z). On this menu the former is the complement of the answer and the latter the answer. Sequence 12 leaves comparison 1 positive on all eight rows and comparison 2 variable. Sequence 21 reverses that guarantee. In world 726 the successors are tables 885 and 404, immediately distinguishable by request 0. The two shortest orders implement different futures. Requiring the left or right edge to stay ready resolves the tie within the two-step service. Requiring both rules out both shortest choices.

**How much does it cost to keep both promises?** Exactly three requests in the worst case. Start with 12. If the second reply is one, both contacts are ready. If it is zero, the middle triple is (x+y,x,z). Request 1 again. This gives (y,x+y,z), with B(y,x+y)=1 and B(x+y,z)=0 XOR 1. The extra step depends only on the answer, so no new distinction leaks. The two shortest candidates above both fail the joint demand, proving the lower bound.

**How much to put the entire frame back?** Exactly six in the worst case here. After 12, undo request 2 with two more copies if it succeeded, then undo 1 with two copies. The full request and reply sequence remains determined by the answer. For the lower bound, any strict strategy has a common prefix through the decisive split. On each answer branch all further replies must be constant within that branch. Delete zero self-loops. Exhaust the remaining positive words on both branches up to the proposed total depth. No policy of depth five or less even restores the initial comparison table. One search used formal frames and another used ten-bit comparison tables. This is a finite optimality result. The native and Lean checks prove the two upper constructions on the eight rows including all nine coefficients of the affected triple. The external searches supply the lower bounds. [Depth witnesses](../obl-final-20261220/continuation.json) · [Frame search](../obl-final-20261220/continuation.py) · [Independent table search](../obl-final-20261220/post.py) · [Program](../obl-final-20261220/Return85.obl) · [Kernel checks](../obl-final-20261220/Postcondition.lean)

The [receiver-side selector](../obl-final-20261220/Choice.obl) itself uses only the eight hypothetical forms of each task, without a realized index. It considers every word of length one through four, verifies common positive preparations, checks the final split up to complement and emits the set of shortest first actions, a tie flag and a failure flag. Constant-zero preparations may be removed since they do nothing. The external full closure independently certifies that length four suffices for every success **in this bank**. Two tasks, 31 and 49, have one shortest first act. Twenty-three share the commuting orders, one is task 85 and 70 have no strict plan. [Six checked output columns](../obl-final-20261220/Selector.lean) · [All shortest words](../obl-final-20261220/selection.json)

## 09  Memory, release and recovery under loss

### Memory without an extra storage primitive

For a history h, leave the future open. Write Qₕ(t) = view(ht) for the specified observation at the end of a trace. A last-reply view includes an observable refusal. Evaluating the view on every prefix recovers the intervening replies. If a full transcript is itself observable, include it explicitly in the view. Use a common request alphabet with refusal results so differing permissions cannot disappear by comparing only the intersection of legal futures. Two histories share a mechanical state exactly when all these observations agree. The update is the shift Qₕₐ(t)=Qₕ(at). Equality on every t makes the update well-defined. Any sufficient implementation must separate two histories whenever one t tells them apart. Storing the equivalence class suffices. This proves minimality up to renaming of occupied classes for this interface. [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) · [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md)

For a supplied finite deterministic machine, split initially by required present views. Refine by the tuple of old class and each action's permission, reply and successor class, ordered by the declared action list. Iterate until no class splits. A split yields a separating request followed by the prior separator. Breadth-first search on pairs gives a shortest such word, breaking ties by the declared order. Termination follows since each strict refinement increases the number of classes up to the number of states. This works even with unbounded continuation length. A fixed-depth sample without closure cannot establish it.

Three obligations must stay separate.

- **Sufficiency.** Equal R implies equal required futures. R may retain redundant distinctions.
- **Update closure.** Equal R and the same request imply equal permission, required reply and successor R. A one-state machine with an extra bit recording “length exactly three” is sufficient. Lengths one and two have identical records, then the same step separates them. No update on that record alone works.
- **Reversibility.** To recover a predecessor, require injectivity on the admitted quotient for the known action or declare the missing environment. Finite total injective maps are permutations. A partial injection alone gives an inverse on its image.

**Proposed VII.23 wording.** An expression remembers a distinction when what survives an encounter can still distinguish the relevant alternatives under an admitted future use. Its exact mechanical state is the class of all histories with those same observable futures. A representation offered as continuing memory must support that use and its lawful update. A record of earlier outputs is one possible representation. This wording leaves the [rollback](../../../ArkenOS/qntm-oblsk/obelisk/spec/archive/F23-F24-rolled-back.md) intact. It does not mandate that space itself keeps a wiring table.

If N>0 future classes are reachable, arbitrary injective binary coding with unrestricted decoding needs and suffices with ceil(log₂ N) fixed bits. For an existing record, the minimum extra alphabet to recover a target is the largest number of distinct target values in one occupied fibre, assuming labels can be reused across fibres. Necessity is pigeonhole. Sufficiency numbers the targets within each fibre. Sensor availability, update closure and reversible use can raise cost. A graph of legal actions with overlapping feasible outputs can require choosing compatible actions rather than recovering a unique class. Do not conflate those optimizations.

### An exact price for forgetting who holds the answer

The [concurrent Observatory study](../Observatory-01a289a3/Sharing.md) supplies a particularly strong test for the ontology. Two named owners each know an arbitrary subset of a four-entry truth table. At one entry the pair has nine possible states, from unknown/unknown through every pair of bits. Seven are compatible. Of 6,561 ordered preparations, 2,401 are compatible and 4,160 conflict. For compatible preparations a pooled answer with r known positions has **3ʳ** preimages. At a known position either owner alone or both may know it. At an unknown position neither knows it.

Consequently a complete public answer hides **81 possible ownership patterns**. If the pooled answer is already given, identifying the two private knowledge states takes exactly seven extra fixed bits in the worst compatible case. Necessity follows from 64 < 81. Sufficiency follows by numbering the patterns separately within each answer. I recomputed all 6,561 cases from the definition and checked the [81 stored masks](../Observatory-01a289a3/evidence.json) against the independent count. [Check](../obl-blueprint-20261220/followup.py) · [Counts](../obl-blueprint-20261220/followup.json)

That result has a direct design consequence. If the next request can ask a named owner to offer what it knows, pooling the answer destroys a future distinction even with zero answer uncertainty. Preserve the two private heads and their permissioned incidence. Seven bits is an information bound for an authorized observer in this example. It confers no right to disclose those bits. Collapsing every conflict into the same empty support is valid for a pooled feasibility question. A refused exchange that retains both owners needs their original heads.

### Why “forever” changes the memory obligation

A stored answer may cover the next H requests without supporting another H requests after a single update. Consider the [FUSION return calculation](../Observatory-01a289a3/Frontier.md). For nonnegative x,y the next pair is (x+1,y−1) when y is positive and (0,x+1) otherwise. Observe whether y is zero. Starting from the origin, each level x+y is traversed in full. Allow the receiver to start at any reachable point.

The first two positive offsets are y and x+2y+2. Clip both at H. These offsets determine the whole H-reading window, since two actual hits reveal x and y, while zero or one hit already describes the window. The converse follows by reading the offsets. There is one empty window and H single-hit windows. For gap g from 2 to H−1, the first hit r satisfies both r ≤ g−2 and r ≤ H−1−g, with each nonnegative solution realized by (g−2−r,r). Summing the counts min(g−1,H−g) gives floor((H−1)²/4). The exact initial count is therefore **1 + H + floor((H−1)²/4)**, assuming a supplied read position. It is 73 for 16 readings and 82 for 17. Both fit seven bits.

Now promise 16 fresh readings after every step. Iterating the update would answer arbitrarily long windows. The return gaps keep increasing, while a finite closed deterministic generator would eventually cycle. No fixed finite number of states works. Require every retention policy to specify a fixed endpoint, a renewable service, or continuation under all authorized futures. A renewable service can need expandable storage even when each individual answer is a bit. The [adjacent reader](../Observatory-01a289a3/index.html) preserves the wider research argument.

### A constructive answer to the weak part of F22

**Claim under an explicit finite execution law.** One fixed machine for a finite ordered case space X can realize every generated Boolean query on X as a residual observation on encoded continuations. It can do so while keeping any two different answer profiles mechanically distinct. This resolves the representation question under the law below. Its construction does not force any request to occur.

Let n be the positive size of X. Start empty. Admit n successive one-bit deliveries, filling positions 0 through n−1. Then admit `ask(i)` for each position, returning its bit and preserving the filled table. Define the view on a trace by its last reply, with a separate symbol for loading and for refusal. Reject invalid requests without changing the stored table. The external protocol, order and capacity are supplied in A1. The encoder takes a term q, evaluates q(xᵢ) at each allowed argument and delivers those n bits in order. Call that trace h(q).

For every i, **Qₕ₍q₎(ask(i)) = q(xᵢ)**. Proof by induction on the number of deliveries gives the exact prefix after each step. The read rule yields the identity. Repeated legal asks yield the corresponding sequence, so this is reusable. Two equal tables have equal responses to every suffix by induction on suffix length. Unequal tables are separated by one ask. Thus among the just-loaded histories h(q) the future classes are exactly the attainable profiles. If a bank realizes M profiles, any realization supporting these asks must have at least M distinguishable loaded states. The table uses n data bits, which is sharp on the full bank of 2ⁿ profiles. Control, input, last reply, provenance and assembly costs are additional.

This construction deliberately spends complete access to the table. A finite Boolean multiplexer for a valid one-hot request e is XORᵢ(eᵢ AND q(xᵢ)). Validation, recording the delivery and the trigger are separate obligations. This is a possible model of interaction. It does not add a primitive to D7 or establish that the positive-crossing law can implement this protocol. It fails as a general solution for a private black box, a restricted probe budget or a coherent state that cannot be read jointly. It preserves answers and repeated asks. It need not preserve derivation, trace, cost or the original agent's full future. Keep the construction and its authority with the owning expression.

**Strong reading.** Take the identical static bank and a law that declines every delivery, returning one fixed reply for every request. A nonconstant q cannot occur as a residual in that machine. Even requiring one useful action does not force universal realization. For a bank with two distinct nonconstant profiles, let a read-only law implement just one fixed profile on the stipulated ask encoding, with no operation that changes it. Algebra alone therefore cannot entail automatic enactment. A productive research question survives. Which restricted native interactions implement the encoding, with which overhead and selection rule, while preserving the required E?

For a history h and continuation t define Qₕ(t) to include the observations the contract promises, including legality or refusals when visible. The [F22 state](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) identifies precisely histories with equal Qₕ. If ha is allowed, Qₕₐ(t)=Qₕ(at). Equal profiles therefore update consistently on common admissible moves, provided admissibility itself is preserved. An exact deterministic implementation cannot merge two different profiles because some continuation separates them. Storing the profile class suffices. This proves minimality as a set of distinguishable states. It supplies neither a finite algorithm in general nor the action a.

For finite deterministic systems, partition by current observations, then split by permission, reply and current successor class for every action until stable. A failed merge yields a distinguishing word by following the split back. A successful merge licenses forgetting only for that interface. For one earlier bank of 97 preparations, preserving every named request costs 33 classes while one continuing controller uses 29. Restricting the duty changes the state requirement. Adding a future test can split an old class again. [State calculations](../obl-settlement-20261220/foundations/FOUNDATIONS.md)

Keep four records separate.

* The **working state** supports the promised future of a continuing participant.
* The **private archive** holds authorized evidence, uncompressed material when required, pending intentions and recovery information.
* The **history** records which events occurred, including re-observation, dissent and corrections.
* A **release** is the specific transcript an audience may learn. Its form depends on the recipient’s prior view and permitted future failures.

### A conservation law for inquiry and continuation

This joins A1, A2, F22 and custody. Fix the interface of all finite guarded request words. Let P be the pre-inquiry behavioral state, T the full request and reply transcript of a deterministic finite policy, and P′ the final behavioral state. The policy has a fixed prior and no secret side inputs. Assume each used request has a left inverse on behavioral states. In this system a request repeated twice is that inverse, because three applications of the same request are identity even in the silent case.

**The pair (T,P′) has exactly the distinctions of P.** The forward direction follows by running the policy from P. For the reverse, read the requested actions backward and apply their left inverses to P′. In particular, on one transcript two different starting states can never have become one continuing state. [General proof](../obl-final-20261220/Conservation.lean) · [No axioms reported](../obl-final-20261220/Conservation.log)

Suppose the physical object is lost and a custodian who keeps the transcript must resume the behavior in software. With a fixed public transcript policy, the smallest extra private alphabet equals the largest number of initial profile classes appearing under any one transcript. Fewer labels must merge two different residual behaviors. Conversely number those states independently inside each transcript and decode the final state from that label and T. This upper bound presumes access to the private distinction before loss. A custodian restricted to the public transcript cannot conjure the missing index. An answer-only recipient with unrestricted use of the continuable object could subsequently extract an unauthorized distinction, so a future interface is itself a release.

**Concrete separation.** In task 85, starting forms 726 and 924 both answer one. In the order 12 their visible replies are both 10. Their successor forms are 885 and 636. Request 0 immediately separates them. Across the whole task there are eight behavioral classes, four per answer. In addition to the public answer bit, two private bits are necessary and sufficient for exact resumption within this menu if the actual device will be lost. This counts state distinctions with a known menu and decoder. Preserving the full archive, identity or hardware would cost something else.

**How the custodian actually acquires the two bits.** Give the custodian private access to the device after the public order 12. In the eight-row menu the fixed word 0,1,1,3,3,2,1,0 separates every remaining class when paired with the public answer. Exhaustion finds no shorter fixed word for that purpose from this checkpoint. This price concerns a fixed diagnostic word. Section 10 solves the adaptive acquisition problem for the specified shortest public words. The private contacts occur before loss. If they are publicly visible, the answer-only ceiling fails.

[Acquire85.obl](../obl-final-20261220/Acquire85.obl) maps the permitted diagnostic readings and the answer to two private label bits. [Resume85.obl](../obl-final-20261220/Resume85.obl) uses the answer, those two bits, the fixed menu decoder and a fresh request. It rebuilds the ten comparisons at the public checkpoint and calculates the new reply and successor. The checkpoint precedes private diagnostics. One can undo those diagnostics in reverse order if the physical state must also be returned. Static decoder size and private acquisition work are charged separately from the three stored bits. The host prepared the candidate tables and compiled the fixed decoder. It supplies no realized world index to the resumed computation.

For answer 1, private label 00 restores table 885 from origin 726. Contact 0 replies one. Label 01 restores 636 from origin 924. The same contact replies zero. The [30 finite checks](../obl-final-20261220/Handoff.lean) cover encoding, insufficiency of each truncated label and the full transition on all 32 combinations of a record and an adjacent request. This is a constructive miniature of the entire proposed system. It establishes continuation of the five-site comparison behavior under declared access. It does not recreate a person, an AI provider or a lost quantum state.

**Tradeoff when the inquiry can change.** Allow up to k private state labels per transcript. Stop the decision-tree recurrence exactly when the answer is constant **and** no more than k profiles remain. Otherwise keep querying, even if the answer is known. A first split into two subsets costs the sum of their leaf minima. Restoration and replay justify solving each child from its original states. The result is the minimum number of distinct public transcripts subject to the private storage limit. This changes the disclosure contract whenever the minimum exceeds two.

| Task | One label, no private bit | Two labels | Three labels | Four labels |
|---|---:|---:|---:|---:|
| 30 | 8 | 4 | 4 | 2 |
| 49 | 4 | 3 | 2 | 2 |
| 63 | 8 | 5 | 4 | 4 |
| 85 | 8 | 4 | 4 | 2 |

Eight classes and two private labels suggest four public transcripts might suffice. **Task 63 needs five.** Even a numerically adequate encoding can be impossible with the available actions. This is the difference between a static partition and a partition that a lawful inquiry can actually produce.

Refinement of all 1,024 five-site comparison tables stabilizes at 788 behavioral classes. Every one of the 25 impossible tasks contains equal-profile worlds with opposite answers. In the 26 strict successes, 25 menus have four profiles per answer and task 49 has three versus one. Hence **all 26 require two fixed private bits beyond the answer for complete behavioral resumption** under the specified loss model. With only two private labels, none can retain that strict public contract. Both searches agreed across every solvable menu and all four capacities. [Class witnesses](../obl-final-20261220/custody.json) · [Optimal trees](../obl-final-20261220/frontier.json) · [Column check](../obl-final-20261220/frontier_check.py)

More generally, under this reversible law, a finite prior admits private adaptive recovery exactly when the answer is constant on the initial behavioral classes. Necessity is behavioral equality. For sufficiency pick a distinguishing word for each pair of classes with different answers, run it, undo it and continue. The combined replies determine the answer. That proof explains the private endpoint and why exposing every intermediate reply can change it.


### The same equation governs sharing, acquisition and privacy

Write S for the encoder’s actual observations, W for the retained state and L for the complete visible release to a reader with prior R and authorized answer Q. Under deterministic exact disclosure require

~~~text
S → W       W → L       (R,L) → Q       (R,Q) → L .
~~~

The first two arrows require supply. The third requires recovery. The fourth prevents the reader distinguishing any cases beyond its own view and answer. Include route, refusals, timing, evidence, metadata and other visible fields in L when present. A deterministic proof certificate can itself violate the ceiling. A coalition requires its own joint test. For a sequence, verify each visible prefix against what is authorized by that deadline. A later disclosure cannot repair an earlier violation.

For a fixed encoder and multiple readers sharing one output, glue rows equal at the encoder. Also glue each pair equal in both prior and answer for any reader. Take transitive closure. Each equal-prior different-answer pair is a conflict. A conflict inside one glued class rules out a common message of any size. Otherwise naming the class works. With finitely many labels, color the conflict graph of classes. Necessity follows along equality chains and sufficiency by assigning the color. [General theorem and verified proof](../obl-reconciliation-20261220/Release.md)

In [study 59](../obl-reconciliation-20261220/proof/stores/Store59.obl), the rows are A alone, B alone and both. Pooled availability is 111. The two rights are 101 and 011. The first forces the first and last rows together, the second forces the second and last together. Now no conflict can be separated. A trusted internal state with three labels and separate outputs solves it. Among the 62 banks, 24 lack even enough pooled input to supply the required tuple, 27 need separate audiences and 16 suffer both. Storage cannot create an unavailable measurement.

### A new exact tolerance curve

The [concurrent loss study](../Grand150/Return.md) computed the empty-prior endpoint. The preceding study rederived it, checked the programs, and solved the intermediate problem. A recipient can lose any k of its original columns and knows which remain. The same release must work without learning what was lost. This is erasure, with locations known. An incorrect value, a changed right or a lost credential is a different case.

**Erase k columns and two rows can become identical to that reader precisely when their prior vectors differ in at most k positions.** Erase those positions for sufficiency. At least one mismatch remains otherwise. On exactly those pairs require equality of release values if and only if the answers agree. Apply the same glue-and-conflict theorem to all such pairs simultaneously. For a proposed store W force equal-storage rows together in every output. A partial assignment causing a conflict can never be rescued by further merging.

| Receiver guarantee across 62 independent banks | Minimum jointly packed private bits | Minimum total reader groups | Old releases meeting both tests, out of 175 |
|---|---:|---:|---:|
| All original columns retained | 87 | 91 | 175 |
| Any one column lost | **100** | **108** | 124 |
| Any two columns lost | **102** | **108** | 121 |
| Entire original prior lost | **102** | **108** | 120 |

The two minima in each row are separate optimization questions. In the one-loss case a construction attaining both uses the answer partitions wherever the one-loss and full-loss store sizes agree, and the exceptional study has one reader. For fixed prior, see the [earlier joint calculation](../obl-reconciliation-20261220/Release.md). The 84-bit number from a different contract permits excess disclosure. The archive itself has no such size estimate.

**Why one to two losses is the entire remaining change.** Nineteen banks grow after a single loss. For every bank except [study 7](../obl-final-20261220/Erasure.obl) the resulting minimum already equals its empty-prior minimum. Study 7 has six prior columns with exactly one 1 per row. Losing one leaves a recoverable position, so two private states suffice. Losing two can make *any given pair* coincide, since their positions differ in at most two places. The same release has to serve every loss pattern. It must therefore distinguish all five attained answer classes and expose nothing extra. The alphabet ratio is 5/2. This proves saturation after two for the optimum. The [pairwise audit](../obl-final-20261220/radius.json) shows a different threshold for already issued labels. Study 62, demand 1 numbered from zero, still recovers with two erasures and first fails at three.

When all prior knowledge may disappear, L → Q and Q → L are necessary and sufficient. A common output is possible precisely for readers with the same answer partition. A complete private state numbers the distinct answer tuples. Equal-state rows with differing tuples would fail some future request. Across independent preparations all combinations of the local release tuples occur. Even if the central encoder sees every bank, each local output must be constant when its local prior and answer are fixed. Thus a central store must distinguish the product of the local tuple counts, and mixed-radix numbering attains it. The one-loss product is 1,205,996,615,352,181,102,113,246,412,800. Complete loss gives 3,014,991,538,380,452,755,283,116,032,000. Round upward once after multiplying.

Of the old outputs tested at complete loss, nine fail recovery only, two exceed the ceiling only and 44 fail both. In [study 40](../Grand150/return/40.obl) the old shared 0122 still lets each reader recover its answer. It reveals too much to each. Reader-specific 0011 and 0111 meet the strict contract. At one lost column the corresponding failure counts are 12, six and 33. [Solver and witnesses](../obl-final-20261220/loss.py) · [All banks](../obl-final-20261220/loss.json) · [Compiled replacements](../obl-final-20261220/CompiledCheck.lean) · [Detailed old-output checks](../obl-final-20261220/ReturnCheck.lean)

## 10  A new bound · Buying the right to resume

The prior handoff proved that two private bits plus the answer suffice for task 85 and supplied a fixed eight-request acquisition. A storage bound leaves a second question unanswered. **Can the custodian obtain the bits by the deadline, using only permitted requests?** This matters before the public order is chosen. The following calculation is new to this edition.

### Contract and result

Use the existing eight worlds, the original question B(0,3) and exactly two public requests. The complete public transcript may distinguish only the answer. The private operator may know the answer, may use all four guarded adjacent requests before loss, and must be able to continue the behavior at the **public checkpoint**, after loss, in software. The realized index is hidden. Count requests including silent ones. Charge no physical undo. Assume the private observations and any hidden route stay within the authorized boundary. The original packet explicitly fixes 12. A change of order requires a revised contract and decoder.

| Public order | Guaranteed ready | Public decoding | Minimum private depth if 0 | Minimum if 1 | Worst total |
|---|---|---|---:|---:|---:|
| 12 | left | complement final reply | 4 | 8 | 10 |
| 21 | right | final reply | 7 | 7 | 9 |

Both preserve four possible futures per answer. Both therefore require four extra labels in the worst case. With two public and seven private requests, 21 works for a right or unconstrained checkpoint. A left guarantee is impossible at that budget. With eight private requests both orders work if either checkpoint is acceptable. With six neither works. Asking for both contacts changes the minimum public length to three as shown in Section 8. A larger public budget, a demand for the physical device to be rewound, a schedule fixed before the answer, or lost access before diagnostics is a different problem.

### Checkable schedules

Each digit denotes the left site of an adjacent request, using sites 0 through 4. Read each word left to right. These schedules depend only on the public order and answer. Even if the schedule is visible, the word and its length disclose no extra distinction within an answer. The replies, private evidence and access to the continuing object must still be protected.

| Order | Answer | Private word | Decoder input |
|---|---:|---|---|
| 12 | 0 | `0123` | order, answer, four replies |
| 12 | 1 | `01133210` | order, answer, eight replies |
| 21 | 0 | `2210132` | order, answer, seven replies |
| 21 | 1 | `3210321` | order, answer, seven replies |

The answer and private replies select a row *within the fixed menu*. Number rows within each answer in menu order from zero, least significant bit first. Store the answer and that two-bit label with access to the immutable decoder and checkpoint contract. Never use the origin index at runtime. For 726 the answer is 1 and the label is 00 in both orders. The checkpoint is 885 after 12 and 404 after 21. Omit the order from the contract and even the correct three bits can resume the wrong machine. This is a direct reason to bind a record to its interpretation.

### Proof of the finite optimum

Write a table as ten bits indexed by lexicographically ordered pairs (0,1), (0,2), …, (3,4), with the first bit least significant. On a positive comparison replace the two frame entries (x,y) by (x+y,x). A silent request keeps them fixed. The ordered public sequence and reply determine a common frame for each branch.

For the set H of possible current behavioral classes on that branch, let Win(H,d) mean that the class can be identified with at most d further requests. Start true for at most one class and false for a larger set at zero depth. At positive depth try each allowed request j. For each attainable reply b form the successor set by retaining only states giving b and advancing those states. Require every such child to win at depth d−1. A constant-reply child can advance the frame, so keep it. Histories with the same replies have the same applied request word. Each step is invertible on profiles, which allows the identified state to be transported back to the checkpoint. Without this property the solver must carry original checkpoint labels along every branch.

Any lawful depth-d tree supplies the first request and its winning children. Conversely join those children under the chosen request. This proves the recurrence by induction. Failure at d−1 excludes even adaptive policies of that depth. Successful schedules in the table attain d using only the answer to choose the word. Thus the bounds are exact for this contract. The two-bit count alone gives a weak lower bound of two requests.

The [first search](../obl-implementation-edition/custody.py) refines all 1,024 comparison tables into 788 behavioral classes and searches reply trees. The [second](../obl-implementation-edition/frames.py) stores the original preparations and symbolic frames, checks equality by following pairs of tables under all four actions, and checks the obtained depth and the preceding depth independently. It uses the first solver’s proposed bounds as challenges. Both use the same public menus and action convention. The second checks the fixed schedules against the preparations and computes 64 next transitions. These are finite Python checks. The prior 30 Lean claims concern the earlier 12 packet only. This menu-label variant has no source-bound Lean proof. The raw-reply variant below receives separate checks.

Across the 26 strictly answerable menus the study checks all 73 previously enumerated shortest strict words and 146 answer branches. The distribution of worst additional private requests is 12 words at depth 3, 25 at 4, 22 at 5, six at 6, one at 7, one at 8 and six at 9. **Only task 85 changes the worst depth among alternative shortest words in this set.** Task 49 has four behavioral classes across eight preparations. Its answer-one branch needs zero private requests. Demanding the preparation index there would overstate the obligation.

[All strategies](../obl-implementation-edition/custody.json) · [Two orders and 64 successors](../obl-implementation-edition/successors.json) · [Independent checks](../obl-implementation-edition/frames.log)

### A smaller interface for 21, implemented and tested

There is a further simplification. Change the answer-one diagnostic from 3210321 to **3233210**. Leave the answer-zero word at **2210132**. Store the **fifth and seventh replies** in that order. The other five replies can be discarded when no audit or other future requires them. They need never enter the successor’s decoder. The seven requests still have to run. This is an alternate encoding with its own edition, called TwoTap in the example.

| Original table | Answer | Seven replies | Stored private bits | Checkpoint |
|---|---:|---|---|---:|
| 726 | 1 | `0111111` | `11` | 404 |
| 1018 | 0 | `1111010` | `00` | 750 |
| 760 | 0 | `1110111` | `11` | 488 |
| 924 | 1 | `1111010` | `00` | 665 |
| 946 | 0 | `1111011` | `01` | 678 |
| 1016 | 0 | `1110110` | `10` | 744 |
| 916 | 1 | `1111011` | `01` | 657 |
| 734 | 1 | `0111110` | `10` | 412 |

The three retained bits run through all eight codes exactly once. The two private bits are minimal because each answer still has four different futures. The two positions are also special. Searching every seven-request word over four edges, the viable pairs of **one-based** reply positions are (4,7), (5,7), (6,7) when the answer is zero, and (1,7), (5,7) when it is one. The intersection is exactly (5,7). This uniqueness concerns taking two unmodified replies at common positions in fixed schedules chosen by answer. It makes no assertion about arbitrary Boolean recoding. The [search log](../obl-implementation-edition/twotap.log) numbers positions from zero.

**Versioning trap.** Under the menu-order convention 726 stores answer 1 and label 00. In the new schedule it stores 1 and 11. Feeding the old bits to the new decoder silently returns 665, the checkpoint for 924. Every three-bit pattern is valid. There is no spare invalid code to catch that error. Pin the schedule, decoder, bit order and target checkpoint in the authenticated envelope, and reject a mismatched envelope before decoding.

**Worked implementation.** [TwoTap.obl](../obl-implementation-edition/TwoTap.obl) takes a supplied unit, answer, fifth and seventh bits, and two bits of a fresh request (low first). It uses equality indicators to decode all ten comparisons. For each possible request it computes the guard and the actual transformed comparisons by XOR and product, then selects the requested result. It checks ten pre-state bits, ten successor bits and one reply across 32 rows. The expected columns occur only in the assertion suffix. Coverage of the checkpoint by three bits succeeds. Each two-bit truncation fails. The [pinned Rust run](../obl-implementation-edition/TwoTap.receipt.json) satisfied all 25 commands. The program declares 88 products under the named-node convention. This count excludes compilation, measurement, storage and checking. No gate-minimality claim is made.

The [separate reader](../obl-implementation-edition/check_taps.py) recomputes 241 named values, tests dependency restrictions on all 21 outputs, checks all 672 output cells and regroups the four coverage questions. [Lean](../obl-implementation-edition/TwoTap.lean) checks 86 distinct concrete local transitions using an explicit guarded update and 193 closed bit-plane operations. The source reader connects these checks, the eight preparations and the Rust result. Its parsing, assembly of the traces and finite search are still trusted Python work. The Lean checks do not prove the compiler, the minimax lower bound, or a live capture of any device. This is executable finite evidence for a proposal. [Schedule rows](../obl-implementation-edition/taps.json) · [Proof log](../obl-implementation-edition/proofs.log)

### Transfer across a clean process

A [new profile](../obl-implementation-edition/Handoff.json) binds the order, schedule, bit positions, access assumptions, decoder image and input conventions. A fresh Python interpreter running only the [successor](../obl-implementation-edition/resume.py) received the fixed edition identifier and records, without the world list, private histories or source evaluator as inputs. It returned the right checkpoint, reply and successor in all 32 cases. The guarded update separately matched the transition table at all 1,024 possible states and four requests per state. The host test pre-provisions the expected identifier and simulates permission. It is a software handoff test, without a real trust service or isolated hardware boundary.

The [fault tests](../obl-implementation-edition/handoff.log) reject eight different contract mutations under the old pin, absent permission, four malformed requests and five malformed records. If a caller falsely labels the menu-order records as raw replies, **five of eight** rows silently restore the wrong checkpoint. All **24 of 24** single-bit flips of the unprotected three-bit data also select a valid but wrong checkpoint. Bind the actual data and the edition together. A profile check alone does not protect the stored bits. Exact storage minima measure semantic distinctions under reliable storage. Redundancy, integrity evidence, recovery copies and rights cost extra.

### One rule for a multistage service

Use the private winning set as the terminal test of the public search. A public leaf is acceptable only if it has a correct decoder, meets its public postcondition, satisfies the audience ceiling through that prefix and admits a private plan into the promised storage and restoration budget. Admit a public move only when every attainable reply can reach such a leaf. Necessity follows by restricting any joint policy to each public leaf. Sufficiency follows by attaching its private policy at each leaf where the custodian knows the authorized branch. If several leaves look identical to that custodian they must share a feasible policy using its view. Extra public metadata can couple the private subproblems too. Carry the joint constraints instead of solving them independently.

This reduction explains how to implement continuation without an invented utility score. Work backward from the next use. The private bit limit, the acquisition limit and the public disclosure ceiling enter the same acceptance test at different stages.

## 11  Deterministic execution and the interface to freeze

### What “100% deterministic” can mean

For a canonical byte result, bind the source closure, dialect, numeric semantics, normalization, ordered world rows, capabilities, private head, relevant pre-state, law, menu, choice and tie profile, resource bounds, external events and their causal order, output schema and checker versions. Use exact bits, sized integers with checked range, rational or specified exact algebraic values. Fix witness order, encoding, failure precedence and exhaustion behavior. Keep host timestamps, allocator order, local paths and thread completion out of semantic results. Record a model answer, hardware sample or new external observation as an input event. If external bytes can change, the complete input changed.

Determinism of each bound step yields replay by induction. For unordered concurrent steps either prove a diamond preserving results, resources and observations, supply an admitted causal order, or produce an explicit conflict. Sorting identifiers to serialize evidence cannot itself choose an encounter. Predicting a new physical sample, reproducing a lost provider mind and delivering a network effect exactly once are distinct claims.

**Release gates remain real.** Use a wider count or explicit refusal for 2⁶⁴ at rank 64. Separate the zero-commutator test from a common endpoint. Preserve actual width and budget in negative `encode` proofs. Audit partial-action refusal semantics across forks. Require executable lowering where a circuit is claimed, since a QASM annotation does not enact a transition. Compare canonical successes, counterexamples, refusals and resource failures across independent hosts. These gaps rule out certifying the whole historical implementation as universally deterministic today.

**Concurrency.** Preserve precedence by actual dependencies, ports and resource conflicts. Two writes can commute on values yet differ in disclosures, costs or future grants. Admit an unordered batch only with a diamond for the full required E, including permissions after either order, outputs and successor revisions modulo an explicitly allowed trace equivalence. Otherwise require an ordered input or report a conflict. Preserve the original linearization when order itself is required. A topological sort can render a partial order deterministically. It does not prove a physical order. See the [concurrent-contact study](../../../ArkenOS/obelisk-v7-ship/palomar/.work/concurrent-contact/README.md) and [first-occurrence controls](../whole-3e80-obl/Proof.md#L78).

### The exact promise to publish only after conformance

```text
Input  = (language edition, elaborated program, dependency closure,
          formulation + E, ordered preparation, owner state, admitted requests,
          access snapshot, law, selector, external outcomes, resource limits)
Output = (typed result or failure, decisions, required port trace,
          next expression commitments, witnesses, logical cost)
For every admitted input there is exactly one canonical Output.
Every conforming implementation emits those same semantic bytes.
```

Prove existence for bounded well-formed inputs, functionality of a relation that actually represents the choices, and correspondence from the executable. Determinism of a chosen evaluator by reflexivity alone does not settle the relation. For an unbounded run require uniqueness of each finite prefix and distinguish termination from uniqueness. If the machine dies before producing an answer, classify an infrastructure failure. A racing wall-clock timeout cannot become a mathematical counterexample.

**Canonicalization proposal.** UTF-8, LF for canonical source display, exact raw bytes retained separately. Use a versioned typed encoding with fixed tags, length-prefixed fields, ordered arrays, unique map keys sorted by encoded bytes, explicit signed integers of unbounded mathematical range and reduced rationals with positive denominator. Reject duplicate keys, malformed text, unknown mandatory fields, floating NaNs and implicit truncation. Use ASCII identifiers in the first portable dialect. Preserve original human symbols at source spans. Fix bit order, signed phase convention, input enumeration, empty-set behavior, truth-table completion and formula traversal. Raw provenance, run ID, local paths, timing, diagnostic stdout and hardware identifiers belong in the execution envelope. Include them in semantics only when explicitly observable. Hash versioned canonical payloads by object type. Retain bytes for independent comparison.

**Witness ordering matters.** For R=[0,1,1,0] and q=[0,0,1,1], both (0,3) and (1,2) are collisions. The Fundamental nested loop prefers (0,3). v8's first conflict as rows arrive is (1,2). Both refute recovery. Adopt lexicographic (i,j) with i<j for portable receipts. A streaming implementation must retain the best pair across all fibres. Order decoders and quotient names by first occupied case. For force return the first case of each attained bit. For derivation freeze the variable order, branch order, missing-pattern completion and constant-folding rules independently of minimum-cost search. [Source comparison and arithmetic failures](../obl-blueprint-20261220/implementation/Source-Audit.md)

**Inputs from the world.** A model completion, human decision, device result or external timing measurement is an input occurrence. Store exactly the authorized response, its interface and evidence of origin. Private state remains under its owner. Replaying the same admitted response can reproduce the semantics. Calling the model again is a fresh acquisition. A seed is sufficient only when the generator, arithmetic, stream partition and consumption order are specified. A changing private agent cannot promise independent regeneration from public evidence alone. Expose a public verification claim with its narrower scope.

**Proof of conformance still owed.** Compare an independent Lean reference and Rust on the same manifest, across at least two environments. Include parser round trips, byte fixtures, invalid inputs, ties and permutations, partial actions, shared-port races, repeated requests, 64-bit boundaries, very large coordinates, unsupported targets, resource exhaustion and changed theorem parameters. Record the first divergent trace position. The current Rust in-process comparison checks values and derived hyperedges. This is materially narrower than the [mission](../../../ArkenOS/qntm-oblsk/obelisk/project/MISSION.md).

### Proposed normative interface for the first build

Reserve a versioned boundary between evidence, pure evaluation and effects. The following is an interface specification. The field names describe records outside the parser. They are proposals for implementation review.

~~~text
Source   = rawBytesId, sourceRevision, spans, issuer, allowedUses
Compile  = source, dialectId, dependencyIds[], formulationId, features[]
Plan     = typedNodes[], orderedSlots[], questions[], sourceMap, costBasis
Admit    = planId, expectedHeads[], duty, ports[], grants[], approvedBudget
Observe  = requestId, predecessor, actor, audience, exactReplyOrFailure
Result   = questionId, polarity, classification, witness, cost, proofBindings[]
Commit   = intentId, parents[], observations[], results[], grantsAtUse[],
           headTransitions[], pendingEffects[], exposures[], obligations[]
Resume   = cut, policyId, principal, purpose, authorizedState, decoderIds[],
           pending[], knownGaps[], continuationTests[]
~~~

Every list is ordered or has a declared canonical sorting rule. The parser supplies occurrence IDs before optimization. The semantic identity binds the declared profile, typed input and required equality. The event identity binds a distinct occurrence and causal parents. A message ID identifies an attempt within an issuer namespace. A retry is a delivery of that intent. An independent repetition receives a new occurrence even if the source bytes match.

| State | Required operation | Halt or return |
|---|---|---|
| Received | Check bounded envelope, supported edition and authority to inspect. | Deny without exposing protected existence if the caller lacks access. |
| Parsed | Resolve names, roles, imports, row order and types. | First diagnostic by stage, source range, code and operand position. |
| Prepared | Validate assumptions, actual jointly available readings and resource ceilings. | Missing input, invalid preparation or exhausted budget. |
| Judged | Calculate exact quotient, fibre or policy and witness. | Semantic answer, negative witness, open search or closed obstruction. |
| Admitted | Validate policy for this audience and a grant for each effect. Recheck parents. | Stale head, denied, conflicting intent or unresolved alternative. |
| Pending | Persist intent before sending. Bind one authorized external reply or uncertainty. | Await, reconcile or fail according to the declared protocol. |
| Committed | Atomically install successor heads, receipts, obligations and authorized outbox. | Return previously committed semantic result on a valid retry, subject to fresh access checks. |

**Exact local convention to test.** Use an edition tag and explicit field count. Encode lengths and indices as unsigned 64-bit big-endian values with a preallocation bound. Integers use a sign byte followed by the length and big-endian minimal magnitude, zero has positive sign and length zero. Reject negative zero and leading zeros. Rationals have a positive denominator and are reduced. Bit planes put row zero in the low bit of byte zero and pad high unused bits with zeros. Distinguish an absent optional field from an empty vector. Store raw text bytes separately, with no implicit normalization of identifiers. Preserve list order including duplicates. Use sorted keys for genuine maps only. Freeze a tag registry, limits and golden bytes before calling two implementations interoperable. A hash is a locator under the chosen digest policy. Retain the bytes and version.

**Totality of a bounded evaluator.** On an admitted finite DAG, topological evaluation is defined by the supplied leaves. Each node's value is a function of its typed predecessors, so induction proves uniqueness. Exact finite loops have declared traversal order. Bounded search decreases a depth, work or state budget on each expansion and emits a canonical answer or exhaustion. A local commit on a specified snapshot has one outcome if the conflict rule and input event order are fixed. Induction over committed events yields unique prefixes. The premise does real work. An arrival race, external choice, undefined iteration order, arithmetic overflow or changing permissions can supply different inputs. Host starvation and process failure belong in the operational envelope unless the service models them as observable outcomes.

**Operational defects that must be impossible by construction.** A refutation with an empty fibre never supplies a live sender bit. Unknown is distinct from false. A choice computed from the actual hidden row is rejected even if it wins on each row separately. A canonical tie order never resolves an unapproved substantive conflict. A timeout yields unfinished search. A digest match cannot override expiry. A stale reply may be recorded as received without applying it to the new head.

## 12  The research graph from first occurrence to renewed custody

The unit of live identity is the private continuing expression. Its birth is an authorized occurrence with an owner and a lineage. A call may start it. A later call may service it. Neither provider ID nor identical source is sufficient evidence of continuity. A subexpression remains a term unless separately given a continuing head, capabilities and responsibility for future events. Make the session’s private logical context continuous through its revisions. A bounded provider window is one view into that context. Summarization can support a narrower future only after its sufficiency has been justified.

[Task85.json](../obl-final-20261220/Task85.json) is a machine-readable private example. It binds the actual question, ordered preparation menu, available inputs by role, public and private words, target, costs, continuation equality, artifacts, native receipts, proof ordinals, assumptions and ledger IDs. Its [binding test](../obl-final-20261220/package85.py) checks every mapped declaration and rejects a changed audience, reversed move order, reversed judgment order, missing source version and changed edition. This tests one pinned record. It grants no rights.

Start capture **before** formalization. A mistaken formulation can be the only surviving evidence of what the next proof repaired. Keep the original inquiry, actor commitment, expression, realization, attempt, encounter, claim, evidence and decision vocabulary of [What an inquiry must remember](https://chatgpt.com/space/page_0f14a19a233c81918e4518380d73eee2). The following schema turns those distinctions into a proposed local implementation. These are storage and reasoning roles, not new reserved words.

### Identity rules

| Identity | Bind it to | Never merge it merely because |
|---|---|---|
| Content | Exact immutable bytes, hash algorithm, digest and length | A normalized rendering agrees |
| Occurrence | Provider, native thread or object, segment, native revision or position, parent cut, actor and byte span | The body has already appeared in another branch |
| Owner | Durable opaque expression identity with its own authority and private lineage | Another owner has the same profile or state |
| Revision | Immutable body, schema, ordered parent revisions, dependency versions and scope | The display title or file path stayed constant |
| Denotation | Carrier, formulation, alignment and result under the required equality | Syntax, embeddings or outcome on one example agree |
| Enactment | Request identity, pre-state, contact, decision and post-state | A repeated reading produces no new information |
| Claim | Exact typed proposition, binders, domains, assumptions, equality and quantifier order | Theorem names, abstracts or generated labels match |
| Evidence | Attempt or check, exact subject revision, witness, environment and verdict | The same claim was checked on another edition |

A source occurrence may give rise to competing formulations. A single formulation may have many realizations, proofs or refutations. A proof may establish several explicitly identified consequences. A version can have multiple parents. Keep the recorded time, native order, causal predecessors and local journal position separately. A later discovery of an older manuscript changes what the Observatory knows today without rewriting what a researcher could have known yesterday.

### Relations are themselves accountable objects

Represent a relationship as a typed application with **ordered, named participant slots**. Give it an ID so that a later challenge can target the mapping itself. Preserve repeated operands and distinguish one n-way incidence from several binary links. Use ordinary edges as a projection for navigation. The relation record carries its issuer, source, formulation, scope of validity, evidence, positive or opposing polarity and review state.

| Relationship family | Direction and admissible inference |
|---|---|
| Origin | `occursIn`, `copiedFrom`, `forkedAt`, `revises`, `supersedes` connect editions and exact spans. A copy supplies another occurrence, never independent corroboration. |
| Meaning | `formalizes`, `defines`, `realizes`, `interprets`, `restricts` connect terms to typed domains. Require a mapping and loss statement. A reading can be contested. |
| Derivation | `assumes`, `usesDefinition`, `applies`, `discharges`, `concludes` point to exact premises and conclusions in a rule instance. Label dependencies extracted from checked proof terms separately from spelling matches. |
| Interaction | `attachedAt`, `offers`, `receives`, `refuses`, `consumes`, `produces` include all parties, pre/post heads and permitted disclosures. A possible contact is not an event. |
| Equivalence | `sameUnder(E)` requires a scoped witness. `simulates` is directional. `separates` names an input, differing observation and budget. `analogousTo` only proposes investigation. |
| Verification | `generatedFrom`, `ranOn`, `checks`, `supports`, `refutes`, `blocks`, `dependsOn` carry subject digests and scope. Refuting a universal claim needs a valid instance. Refuting one proof need not refute its conclusion. |
| Authority | `proposes`, `adopts`, `withdraws`, `authorizes`, `revokes`, `publishes` name an actor, object revision, use, audience and effective interval. Review never grants publication authority. |

**Ground the relationship without infinite regress.** Keep a finite, pinned basis of typed relation schemas and the programs checking them. Each ordinary object has a direct Record case. Each stored relation has an indexed Link case and evidence pointer. Those case assignments are fields of the versioned representation. They do not recursively create new evidence of their own validity. A challenge to an assignment is another ordinary event. State the trusted base for the terminal checks. The existing [Record](../house-29203/network/formal/contract/Record.obl) and [Link](../house-29203/network/formal/contract/Link.obl) definitions suffice for this layer.

### What makes two pieces of research semantically connected

A proposed bridge between formulations must state its case mapping, retained readings, target translation, admissible action mapping, equality and resource effect. Show each translated input is admissible. Check that observations commute with translation. For reusable bridges, check permissions, replies and related successors on every admitted request. Record any hidden preparation or extra state. A reverse direction or full abstraction needs another argument. A projection can preserve outputs while destroying the ability to continue.

For example let f send source states to target states, g translate requests and d decode replies. Require view₁(x)=d(view₂(f(x))). For every authorized source request a, check the corresponding permission and decoded response, then f(step₁(x,a))=step₂(f(x),g(a)) on success. Include refusal effects where applicable. If the target has additional actions, say whether they are hidden or supply a reverse correspondence. Compose validated maps only when the intermediate assumptions, domains and access policies match. Add costs using the declared model. A finite table check supports the finite restriction that it covers.

**Which arrows can carry proof?** A textual mention generates a candidate. An exact declaration reference establishes identity. A checked application discharges a typed obligation. A theorem transfers across a bridge only for the property the bridge preserves. For an existential witness, transport the witness. For a claim about every target case, supply preimages or a separate coverage proof. Numeric coincidences and graph proximity carry no theorem.

### How to update dependent claims without erasing good work

At a fixed edition, choose the exact statement revision, admissible axioms, evidence policy and visibility. Compute positive support by a least fixed point on the finite proof graph. Seed it with the permitted axioms as assumptions and the verified closed leaves. Add the conclusion of a checked rule only when **all** required premise slots have support and all side conditions hold. **Any** complete derivation can supply positive support. Keep a separate derivation set for the negated statement. The resulting pair of support bits distinguishes neither side, positive only, negative only and both. The last triggers review of conflicting assumptions or translations. It does not authorize arbitrary conclusions. These are evidence statuses, separate from the force statuses of a Boolean fibre.

A reference cycle alone earns no support under this rule. A genuine induction or coinduction needs its own checked principle and side conditions. On withdrawal, find affected conclusions through dependency slots, clear their derived support for the new cut, then recompute that region with the surviving boundary premises. Blindly decrementing a count can leave a circular pair supporting itself. A revoked grant can block a new act even if an older theorem still has a valid derivation. Maintain authority as an independent decision.

For a concrete revision, let P be the statement that the two input columns determine AND. Let Q say a program in the permitted bank realizes AND, and R that this can be done for at most one product. The occupied-fibre proof supports P independently of the nonlinear permission. Under the unital paid bank, the term `change(a,b)` supports Q and R. A new affine-only formulation keeps the same input-target table and the proof of P. It requires new Q and R statements. The four-corner parity obstruction refutes both. Store the original statement, restriction map and new obstruction together. This is why a single red or green indicator on “AND” would be wrong.

### Where an occurrence begins in each source

| Adapter | Durable locator and next event |
|---|---|
| Codex or another segmented transcript | Preserve native session ID, physical segment, raw revision, physical line and logical ordinal. Attach a fork to the exclusive parent cut. Distinguish an actual utterance from a copied quote, compaction or injected context. |
| Hermes, Antigravity or other database-backed threads | Bind the provider, profile, conversation, native message or step identity, position and content revision. Keep backup copies as distinct source occurrences with a possible shared origin. Preserve edited and retried replies. |
| ArkenOS specification and Git worktrees | Bind repository, path, commit and exact worktree bytes, including untracked files. Record author decisions separately from proposed text. Moving an item from spec to lab is an authority event. |
| Downloads, Pages, papers and manual work | Record container and member or document and block revision, page or text range, extraction method and original bytes when permitted. Preserve figure regions and uncertain transcription separately. A title match proposes a link. |
| Compiler and proof tools | Capture one occurrence for the request and one for the result, including failure. Record the elaborated command, term dependencies, emitted declaration and checker verdict as soon as each becomes available. |

Apply each adapter to both historical and newly committed data. A backfill produces the same type of occurrence with a later capture time and often weaker knowledge of execution. Recording an event now cannot restore evidence of an unlogged historical action.


### Local architecture and transaction boundary

Adopt an immutable byte store, a local SQLite journal and transactional heads, with rebuildable search, graphs and documents. Keep the original archive and the current Observatory authoritative for their covered editions until migration has passed restore tests. The independent checker must work with the native engine disconnected. The native implementation should be able to challenge the host's projections through the same permitted inputs. [Software boundaries](https://chatgpt.com/space/page_cd7cec2328288191b12bcf66ebef6177) · [Checker contract](https://chatgpt.com/space/page_49b4a246f10c81919cfcbc9a46afea32)

```text
source adapters → durable inbox → immutable blobs + occurrence journal
                                  ↓
                         formulation revision
                     ↙             ↓              ↘
           typed derivation   live expression    claim + rivals
                     ↘             ↓              ↙
                   run, proof, intervention, decision
                                  ↓
             accepted consequence + affected branches
                                  ↓
            permitted receiver → next expression revision
```

1. **Intake.** Register provider, allowed roots, consent, exclusions, cursor semantics, exporter and gaps. Read a stable revision or a complete append-only prefix. Stage and verify bytes first. Commit source position, digests, lineage and cursor in one transaction. Do not advance past an unread gap. Preserve malformed and interrupted material with status.
2. **Historical import.** Track compressed and raw segments, forks with exclusive parent ordinal, quoted prior conversations, compactions, attachments, uncommitted edits, notebook cells, pasted proofs and code-generated files. Preserve both container and member locators. Store byte offsets plus a declared text index for human spans. Backfill missing parents by exact reference. Do not invent a causal link from timestamps.
3. **Formulation.** Record the originator's words, proposed interpretation, assumptions, positive example, strongest rival and separating test. Mark an interpretation as proposed until adopted. Keep a loss register for opaque prose, untranslatable operations, missing providers and scope changes.
4. **Work.** At the moment of computation capture input revision, actual accessible data, commands or term graph, environment, budget, failed attempts, output and diagnostics. At proof elaboration capture statement identity, imports, exact declaration dependencies, axioms, generated source and check result. A later extraction has its own date and confidence.
5. **Commit.** Compare expected parent heads and grant at use. Stage outputs, then atomically append decisions, relation slots, successor heads and any proposed continuation. Same idempotency key with different payload is a conflict. Retain duplicate delivery history. Keep interrupted preparations unreachable until reconciled. A remote side effect needs its own acknowledged delivery record and idempotent recipient.
6. **Challenge.** Append a superseding definition or a refutation. Walk reverse hard dependencies to identify potentially affected descendants. A proof remains historical evidence under its original premises. Mark the new edition pending until rechecked. Preserve a claim's support if another complete independent proof remains. Informational references get a review flag, not automatic invalidation.
7. **Reconstruct.** Select inquiry, edition, journal position, actor and purpose. Rebuild the source timeline, dependency view, proof obligations, prior exposure, costs, dissent and authorized outgoing capabilities. Apply visibility before traversal, counts or search. Never expose a private context through downstream summaries or graph adjacency.
8. **Preserve.** Seal manifests with raw and normalized digests, schema and toolchain versions, source availability, licenses and restore instructions. Maintain independent copies under approved custody. Periodically test restoration by explicit operation, including a missing segment and altered dependency. Append migration mappings and compare both old and new decoded behavior before switching heads. Preserve tombstones and permitted lineage if private material must be removed. A digest alone cannot restore lost bytes.

For distributed histories, retain each source's order and explicit causal links. Use a local append position for consistent reads. Concurrent edits form divergent children until an authorized merge specifies an interpretation. Implementation order is not the physical time of the theory. Continuous capture should be triggered by source commits, explicit imports or handoffs. A dormant expression need not be polled.

### How the research system uses one record

The **Observatory** reconstructs a question and its alternatives at a chosen cut. The **treatise** projects accepted statements, dependencies, proofs and explicit limitations. The **laboratory** issues a scoped packet to an independent owner. The **workshop** lets a person revise, challenge and reuse a result. The **research population** preserves competing lineages, refusals, resource costs and post-contact autonomy. Review and publication apply to named editions. All views point back to the same occurrences.

The [original handoff example](../house-29203/Grand-Plan.md#L15) illustrates why the receiver matters. Two procedures agree on a blank preparation. On the receiver's A0100 input, a final A1100 test returns ∅ versus {6,14}. Any such nonempty bit separates the procedures. Compare three controls independently by exchanging only the cached result, removing the receiver's own input, and making the translation constant. Commit the precise point at which the difference vanishes. A closed replay, a new input, a new probe and a genuinely new consequence deserve different credit.

A small grounding result makes the limit precise. Suppose each node has two possible local histories represented by a hidden bit. Each link reveals only endpoint XOR. Consistent cycle parities let one recover every relative assignment by path XOR. Flipping an entire connected component leaves every link unchanged. A requested parity needs one absolute anchor in exactly the components where it includes an odd number of vertices. More relative links within a component cannot supply that anchor. In the actual research graph specify which observation or authoritative source supplies the missing reference. This proof applies to the [binary linkage model](../Pass62/Grand62.md). General semantic correspondence needs its own evidence.

### Durable continuation

Persist each accepted local intent with its expected head, grant, request identity and result. Revalidate active rights even when returning cached evidence. A remote side effect needs a durable pending record and a recipient able to recognize the request or reconcile uncertain completion. If completion is ambiguous, preserve uncertainty until resolved. Do not blindly repeat an irreversible effect. For disjoint updates prove independence over reads, writes, grants, costs and visible order. For a conflicting fork preserve both heads and an explicit reconciliation decision.

In the [four-owner trial](../obl-reconciliation-20261220/live/history.json), A learns X, B learns Y and receives X from A, C receives X from B and D acquires X independently. A, C and D can have identical executable contents with different histories. Repeated evidence can add an occurrence without shrinking uncertainty. A [fresh local process](../obl-reconciliation-20261220/live/restore.json) restored C, accepted Y and performed a new XOR inquiry. The earlier study tested four crash points and one committed receipt after retry. It exercised local recovery with one writer. Independent custodians, provider retirement and remote exactly-once effects remain open.

A migration package should bind the previous head, licensed evidence closure, private executable state, language and checker editions, rights, retention rules, pending intents, outstanding questions, prior replies, dependency status and future tests. Verify the package under new custody, reproduce an earlier result and carry out a genuinely new authorized operation. If the old rights or state cannot be attested, mark the gap or create a descendant. Preserve what is permitted, including a minimal tombstone for withdrawn material when allowed. An unlimited guarantee would require surviving every unforeseen observation, every authority loss and physical destruction. The meaningful guarantee is renewable conformance at each handoff.

### A test for carrying a result between two formulations

For source X and proposed target Y name the direction of transport. To reuse a universal statement on X for all y in Y, provide a map h from admissible Y cases into X. Check its premises at h(y), translate ordered inputs and outputs and prove agreement with the target observation at y. This pulls the theorem back along h. A single source counterexample transfers only with an inhabited preimage or another certified counterexample construction. To claim equivalence in both directions supply the return transport and the required round trips under E. A stage that forgets a bit may validate an output and still break a later experiment.

For a transition claim also require that every admitted target action is simulated by the mapped source action or a specified word. Compare permission, result, termination, exposed fields, transformed cost, and successor relation at every step. Induction gives preservation for finite traces. Reverse simulation or a separate reflection theorem is needed for a two-way claim about capability. Re-evaluate authority at the destination even for a mathematically lossless transport.

A contradiction needs the same typed assertion, compatible scope, polarity and inhabited premises. Two reported answers under different calibration, source versions or probe banks first create a comparison obligation. One successful refutation of a universal proposition does not refute every restricted case. A change of rights can block access while leaving truth untouched. The user interface should say precisely which event caused which kind of review.

## 13  Grounding actual work and inspecting the new graph

The [current private database](../obl-implementation-edition/evidence.sqlite) has **67,623 objects and 144,236 ordered operand slots**. It preserves the 66,650 objects and 133,890 slots from the previous ledger. It adds the complete conversational locator set through row 6,049, versioned decisions, release gates, explicit interpretation scopes, program bundles, acquisition bounds, the schedule variants for task 85 and the new circuit evidence. The snapshot is a research projection, without production access control. A row’s presence gives no permission to distribute the file.

Start from `current_decision`, `release_gate` or `claim_scope`. The historical `decision04` still describes worst remaining support followed by price. `current.04` binds the viability rule, its evidence and the conditions that can falsify an implementation. The old object is retained through a nonpropagating history link. `message.5828` now addresses the missing final research reply. It answers `message.4519`. The provider’s adjacent completion events use different row numbers. An occurrence, a completion and a claim derived from either have distinct IDs.

The original ordinary research graph, formal index, interpretation register, program bundle and historical decision ledger answer different questions. Never sum their row counts to estimate independent evidence.

### What the original audit found at its own cutoff

The table below describes the original archive. Its zero cross-index join is historically correct. The separate later check immediately below it supersedes that limitation for one frozen edition.

| Level | Recount | Exact interpretation |
|---|---:|---|
| Ordinary graph | 95,581 nodes, 271,405 relationships | Exactly one Record edge per node. All endpoints, Link indices and packed case bytes agree. Of the relationships, 95,581 are those Record edges. Only 26 have the ordinary graph's explicit dependency mode. |
| Ordinary proof alignment | 0 | The map computes Link with exact correspondence set false. This is deliberate. A graph edge never doubles as the compiler proof bridge. |
| Formal index | 12,011 judgment-to-generated-theorem links | 684 meet the saved alignment predicate. These cover 660 distinct source judgments, 679 distinct targets and 124 program units. Of the 684 links, 682 are from units marked kernel checked and 2 from binder-renamed checks. |
| Translation register | 407 entries on 394 distinct versioned spans | The first audit matched each text slice to its captured version, checked the source digests of 224 distinct programs, and counted 3,936 requested judgments. |
| Actual program availability | 308 checked or verified entries with a program, 39 partial with a program, 60 without one | The last group includes 13 marked checked, 28 partial and 19 unsupported. “Checked” by itself cannot answer whether a source is executable. |
| Cross-index join | **0 of 224** | No full SHA-256 of a registered source in this edition matches a `run.digest` in this formal database. This does not exclude analogous proofs, a differently generated file or a later run elsewhere. |
| Separate finite obligation audit | 11,026 stored comparisons | 3,213 use reconstructed source expressions, 7,813 rely on receipt values. All are recorded as matched. One match confirms an unsatisfied positive assertion. This is an audit of a different population. |

### The later proof bridge and what remains open

The [separate bridge](../obl-settlement-20261220/bridge/README.md) generated a new checkable bank for the exact sources. The 224 programs contain 3,936 checks. Of these, 2,380 are coverage, 1,542 force, eight build, three derive and three reuse. The bridge checks all 23 Lean modules, records the actual axiom reports and independently validates 7,670 translated planes. Its second reader detects mutations of polarity, operands, budget, identity and source. This edition rechecks the exact files, command order, text, mode, projection, goal, declaration, recorded dependencies, module location and witness links. The numerical tests may still be weaker than their motivating sentence. No global parser correctness theorem follows.

The later group of 5,211 recorded Lean judgments concerns 77 new programs with 289 claims and 290 projected programs with 4,922 claims. Some results are reused. Keep the 163 additional timeline calculations on a separate evidence axis. The 25 new TwoTap commands have their own native and finite-check status. The [coverage appendix](Coverage.md) separates current work from earlier runs.

**Keep successful negative evidence.** The archived [reject.obl](../c76-fusion-2cat/obelisk-gauging-reduction/obl-composition/reject.obl#L11) assertion expects the joint record to cover the target. Cases 0 and 3 share record 0 and have answers 0 and 1. The verifier can correctly reproduce this collision while the positive claim fails. Store the checker outcome, the claim's truth on that instance and the source expectation as three fields.

### Two exact chains, with their stopping points

**A. From a sentence to a finite test.** Rust and Lean continuation line 1934, Unicode positions [8360,8903), states the finite derivability equivalence. Registry entry `span.34` matches its exact assistant text and is marked partial. [Derivation.obl](../house-29203/network/meaning/words/Derivation.obl) has digest `10ad8358…`. Its saved [result](../house-29203/network/meaning/words/results.json) carries the same receipt ID as the registry, `7b5aee2b…`. It witnesses the four-row bank. The general constructive argument in section 04 and the Lean source at line 677 are separately scoped evidence. A statement of the general result is not the four-case program.

**B. From a concrete mathematical loss to a generated theorem.** [The written return argument](../active-01a2915b/Proof.md#L55) studies two starts h=0,1. In [Return.obl](../active-01a2915b/Return.obl#L15), both finish with retained pair (0,0) and different y. Thus the pair cannot determine h. Adding y separates the cases and 1 XOR y decodes h. The [native receipt](../active-01a2915b/Return.json) reports the collision and decoder. The [Lean unit](../active-01a2915b/Return.lean#L11) refutes Covers on the numeric rows, then checks the refined record. The [certificate](../active-01a2915b/Return.cert.json) records five declarations. The original audit recomputed the source, payload and certificate digests and checked the five indexed links. A general theorem about arbitrary shared bijections needs the additional argument in [Probe.lean](../active-01a2915b/Probe.lean). Transferring from the generated numeric lists to the source calculation still needs the translation check.

[Historical bridge](../obl-settlement-20261220/bridge/README.md) covers 394 captured spans, 407 interpretations, 224 programs and 3,936 ordered finite obligations. [All 99 incomplete translations](../obl-reconciliation-20261220/Residuals.tsv) retain their original claim, locator, limitation, proposed repair and unresolved correspondence. The subsequent [eight detailed studies](../obl-reconciliation-20261220/Repairs.md) advance 63, 69, 70, 72, 117 and 151–153. They cover indirect comparison, controlled product and join, NAND with a unit, finite relational composition, a trail-family construction and two counts of 56 with an obstruction to a natural identification. A single trail cannot have four odd endpoints. Equal cardinalities do not imply compatibility with reversal. These qualifications are part of the claims.

Accept those constructions at their demonstrated scope as technical evidence. Keep the other 91 on individual review and the eight broader historical interpretations conditional wherever the source warrants it. The later 99 illustrative programs from the 150-thread synthesis form a **different collection**. Their 228 finite judgments cannot clear the historical backlog by matching a count.

### Two traversals an implementer should be able to reproduce

* **Derivability.** From `scope.c34` follow `c34` to `s34` and its source, and follow `bundle.p222` to six ordered judgments. `p222#0` is the first coverage question. Its L suffix records the goal, K the kernel binding and V the separate witness. Read `work34` for the remaining interpretation obligation. On a changed K record, reverse reachability flags c9, c23, c26, c30, c31, c34 and c37 because they share a program. That is conservative review at program granularity. It does not logically refute seven statements.
* **Continuation.** From `current.20` follow `pass.tapvalidation` through the 25 `tap.command.*` objects to the source, Rust response and acquisition plan. Follow `pass.tapplan` to `diagnosis.85.21` and the menu in `trial.85`. The historical `Handoff.Resume85.review` is evidence for another encoding. It cannot supply the proof of the new one. A change of menu now reopens the choice, admission and continuation recommendations. The older projection had a narrower impact because it lacked the new transfer dependency.

The object that depends on something is `application`. Its prerequisite is `target`. The ordered position distinguishes repeated slots. Propagation means “review on change.” The database does not implement automatic truth maintenance or operate the actual journal. [Queries](../obl-implementation-edition/queries.sql) · [Builder](../obl-implementation-edition/register.py) · [Consistency and impact results](../obl-implementation-edition/register.log) · [Historical graph explorer](../obl-blueprint-20261220/index.html#proofs)

## 14  How the research programs connect

The same preservation test travels across domains only after the objects, available probes and permitted consequences have been identified. Keep each realization as a separately versioned collection of definitions, constructions, bridge statements, controls and receipts. The [session evidence appendix](../obl-blueprint-20261220/pinned/EVIDENCE.md) ties these examples to originals, continuations and forks. The quantitative results below are scoped research records, not fresh experimental reruns.

| Research | What the language has to represent | Decisive test or limit |
|---|---|---|
| Charge, distinctions, ports and boundaries | Preserve the frame, comparison, attachment and legal handoff separately. | I→O and O→I can share charge and induced action while only one permits XZ next. The [source argument](../house-29203/Grand-Plan.md#L66) reports 24 free aggregate/action pairs, 13 from composable paths and 18 arrows retaining permissions. |
| Recovery and long horizons | An admitted word of requests itself defines a query. A distinguishing continuation is evidence against erasure. | The [six-slot study](../concordance-full-29078/Read.md#L34) starts from 32,768 comparisons and reports 26,282 classes. Inputs 712 and 728 agree through depth 14, then differ on request 5 after a common prefix. The 15-bit code width and depth 15 answer different questions. |
| Reciprocal memory, phase and repair | Ask whether the receiver can reconstruct, continue or reverse the work. Specify what is available at the start. | [v8 mixed writes](../../obelisk-v8/SPEC.md#L63) gives 33 anonymous patterns and 99 values under a stronger reciprocal task on specified starts. A repair restoring the present answer must also survive retesting. |
| Causal nets, participation and backreaction | Attach the observer, record whether it can act, and intervene by removing a contact while retaining later requests. | At n=5 the [two-cycle example](../house-29203/network/Latest.md#L7) gives 15 mover classes, 30 with witness eligibility and 120 once consequences of its send are observed. A different initial cut requires 136 in the combined experiment. |
| Formation and selection | Keep generating a query, realizing its effect through old actors, admitting its own socket and enacting it separate. | [MODES](../fourth-moment-all-n/formation-of-enactment/README.md) uses a supplied unique-positive-contact condition. [Palomar](../../../ArkenOS/obelisk-v7-ship/palomar/.work/admission-path/README.md) separates admission from effect. The Γ study under the Birch title establishes a finite permission result. It supplies no number-theory conclusion by title. |
| RULIO and research evolution | Account for the growing carrier, partner support, writes, controls and retention after disconnection. | A growing chain can generate more indispensable distinctions. Its rule, seed and supply of cells are inputs. Compare retention cost, acquisition cost and discovery cost. [Seed mechanism](../house-29203/network/meaning/seed/Read.md) |
| Entropy, orthogonality, clock and stochastic indivisibility | Specify the prior, the object paired, the instrument and what survives. Existential union uses OR, which differs from XOR. | [ENT ORTH](../reground-29199/Read.md) separates support from weights. In the [two-cell study](../house-29203/network/meaning/stochastic/Read.md), equal midpoint probability columns later split. No one stochastic map on those columns can give both returns. Monitoring is a different operation. |
| Geometry, curvature, light and memory | Attach coordinates, metric, observer frame, launch conditions and calibration to the model. | [Five velocities](../house-29203/network/meaning/angles/Read.md) recover 19 components in the stated angle protocol. An extra volume reading fixes the scalar. The finite programs check modular products. A later higher-derivative reading changes the instrument. [Four pulse signs](../house-29203/network/meaning/light/Read.md) can share an exit and differ at interior samples. |
| Non-invertible symmetry, monoidal composition and signed coherence | Keep multiplicity, branch, phase, recoupling and admissible exchange data. Preserve the distinction between a fusion ring and a coherent implementation. | [N²=I+ψ](../house-29203/network/meaning/symmetry/Read.md) counts branches. Replacing formal sums by Boolean XOR can erase multiplicity. The [junction argument](../house-29203/network/formal/Argument.md) requires separate calibration and transport data. |
| Complexity, asymptote and pattern counts | Preserve the input family, bound, order of quantifiers and notion of separation. | [Two different 56s](../blueprint-01a288cc/README.md#L164) count length-three multiplicities and productive rules. Length four gives 126 multiplicities. Under the tested actions, fixed-point counts 2 and 56 preclude the proposed equivariant identification. No global 56-word ceiling follows. |
| Claims becoming publications | Separate an occurrence, paper edition, formal statement, proof status, review and released artifact. | The newer [paper reconciliation](../obelisk-paper-discovery-20261220/Reconciliation.md) distinguishes a six-mode global written argument from the earlier restricted family. A stronger manuscript may update scope without automatically upgrading formal verification. |

### Quantum and physical implementations

For a finite encoded bit query a reversible use acts on (x,y) by (x,y XOR q(x)). Applying it twice returns the original pair. Its phase version multiplies a basis component by (−1)^q(x). Disagreement composes these phases. Neither construction chooses a measurement outcome. A comparison profile can forget a sign or a phase that an interferometric continuation detects. Keep the recording of a sign reference, a basis, the allowed coherent operations, measurement instrument and scope of global-phase equivalence.

The candidate signed form uses two n-bit vectors and a phase modulo four. Multiplication of (x,z,p) by (u,v,q) gives (x⊕u,z⊕v,p+q+2⟨z,u⟩ mod 4) in its order convention. That gives 4·4ⁿ tuples before restrictions. A two-phase subset gives 2·4ⁿ. An unsigned pairing does not settle D8 versus Q8. Retain both named lifts until a stated square/sign experiment and its accessible reference select one. The phase cost of a particular gate family needs its own translation theorem.

**Recommendation.** Give the first quantum profile exact signed and stabilizer operations plus declared finite oracle constructions. For general amplitudes require an explicit exact number domain or certified bounds. Return the whole outcome law and conditional next states when available. A physical measurement is an input event. Reject approximations that straddle a decision boundary as unresolved. Reversibility requires retained inputs, garbage, environment or an actual inverse. Never equate a Boolean OR, classical support, multiset fusion and coherent amplitude addition.

**Backend proof obligations.** The candidate emits OpenQASM, Stim, Bristol and dual-rail production rules for supported subsets. Record gate spans and actual state transitions, plus ancillas, reset, uncomputation, reference frames, spacers, input/output mapping and discarded distinctions. A comment describing a quotient does not implement it. Partial composition is explicitly declined by the inspected fork's emitters. The MONOIDAL handoff includes a host stitching step. Check it as a dependency. A shared Boolean product count is not a proof of Clifford cost, latency or energy. [Backend audit](../obl-blueprint-20261220/implementation/Source-Audit.md) · [Authority ledger](../../../ArkenOS/qntm-oblsk/obelisk/docs/ledger-2026-12-18.md#L61)

The old geometric, algebraic and empirical programs earn a place by specifying extra operations or observables. They cannot be identified just because their diagrams look alike. A cone projection can preserve azimuth away from singularities and discard radial excess. A binary alternating form gives no intrinsic length scale. A metric, normalization, reference direction, allowed frame changes, observation map and treatment of the apex must be supplied before transferring a geometric claim. An inhabited instance matters as much as an implication. [Foundations](../Grand150/Foundations.md) · [Scientific comparisons](../Grand150/Science.md)

**Quantum example.** With W(x,z,p)=iᵖXˣZᶻ, composition contributes the extra phase 2zu in multiplying by W(u,v,q). Reversal sees the alternating comparison zu XOR xv. Square signs retain more. The lifts generated by X,Z and by iX,iZ have the same quotient comparison but six and two elements respectively squaring to identity. The ordinary channels of X and iX agree. Supply a calibrated coherent reference arm and two controlled copies of the chosen representative. Relative +I versus −I makes the final X read certain in opposite directions. Dephasing the reference or reading the arm before recombination gives identical balanced distributions. A commutator-only test also misses the square distinction. [Exact model, proof and controls](../obl-settlement-20261220/foundations/phase/README.md)

The historical Q₈ × C₂ model retains a distinct nappe operation with a separating action. Commutation and involution alone do not force that extension. Keep projective profile, signed representative, channel, coherent implementation, exact distribution and sampled occurrence as separate types. One cannot compile a coherent reference from bare channel access. The controlled-square comparison is the right first realization test because its positive result and negative controls depend on an identifiable additional capability.

**Discovery example.** Under the earlier five-request cap, 57 of 96 prepared tasks were solved adaptively versus 54 by fixed words. The issued receiver recovered 456 of 456 in-scope answers and 2,424 of 3,192 on additional worlds sharing the adjacent readings. Only 20 policies transferred perfectly. Those figures, the unrestricted private 71 and the strict 26 answer different questions. [Protocol](../obl-settlement-20261220/inquiry/Protocol.md) · [Receiver results](../obl-settlement-20261220/inquiry/receiver-notes.md)

The wider record gives a similarly useful distinction. In the Gaussian feedback example a zero first reading leaves the mean fixed while changing covariance. The next local reading produces (3/7,−1/7) instead of (1/2,0). Removing the return mechanism removes the remote effect. Wider comparisons include a geometry-free cache winning total cost in all 40 paired runs, a weather gain with an interval crossing zero and an apparent advantage disappearing after calibration costs. These are results from the earlier studies. This pass did not rerun the experiments. They argue for a prospective pairing-by-contact test against calibrated flat and connected alternatives with a return-cut control. [Scientific record and links to underlying studies](../Grand150/Science.md)

**First use.** Give a successor a formulation, capabilities and a genuinely unseen challenge. Require it to choose an authorized inquiry, return evidence or an explicit obstruction, continue after disconnection and handle a new test. Freeze prior exposure, action and storage budgets, sensing, calibration, delivery costs, allowable information, endpoints and negative controls before measuring. Evaluate both the scientific answer and the ability to continue. A system can pass one and fail the other.

### What to demand from a claimed discovery

Preserve the hypothesis before looking at holdout outcomes. Identify the earlier definitions, transport assumptions and actual resource parity. Keep the winning calculation, negative controls and exposure trace for every attempted case. A held-out challenge must survive changes of labels, plausible leakage channels and a competent cheap baseline. A new owner must be able to use the result for an unannounced next problem. Report a mathematical separation, simulation, measured advantage and physical realization on different axes. A private service can be useful on the first two while declining claims about the others.

## 15  Proof admission, release gates and implementation order

Assign independent dimensions to each result. Track **source fidelity**, **formalization fidelity**, **execution**, **proof**, **scope**, **review** and **authorization**. A theorem may be kernel-checked, aimed at the wrong claim, superseded and withheld simultaneously. A proof about one domain can remain valid after a broader conjecture fails. Store these facts as separate assertions at named revisions.

**Minimum proof packet.** Include source bytes, parser edition, typed expression graph, pinned imports, binder types and quantifiers, approved statement digest, exact assumptions and inhabited witness, input and result digests, command index, polarity, computed witness, generated Lean unit, checker version, dependency and axiom report, evidence of replay, intended negative control and result. Retain the compiler's own output even when rejected.

| Check | Reject or restrict when |
|---|---|
| Bytes → syntax → semantics | Different parsing, missing span, duplicate binding, changed ordering, orientation or implicit bank constant changes the question. |
| Semantics → numerical input | The host precomputes a column without a derivation or independent translation check. Label the proof as conditional on that column. |
| Judgment → emitted proposition | A width, budget, sign, model, argument or negation changed. Compare approved types and parameters before granting credit. |
| Emitted proposition → kernel proof | Check all declarations and permitted axioms, pinned imports, kernel replay, forbidden escapes, inhabited hypotheses and a well-formed false mutant. A compile error alone proves no mathematical negation. |
| Proof → downstream use | A required premise, grant, environment, witness availability or equality profile differs. Return the first missing condition or separating case. |
| Backend → physical claim | Metadata replaces instructions, a target is unsupported, or phase, discarded outputs and environmental assumptions are unaccounted for. |

**Immediate defects to gate.** In the inspected candidate negative `encode` export can substitute width 1 and budget 1 for a different request. A repeated line can make the commutator zero and mislabel a witness. A rank-64 count cannot fit in its `u64` report field. Squaring large accepted coordinates risks overflow. Enforce exact arithmetic or preflight a typed bound. Test a changed budget, repeated and disjoint ends, full-rank alternating blocks and large coordinates. Require an actual wrong-proposition rejection and correct source-bound replacement. The [source appendix](../obl-blueprint-20261220/implementation/Source-Audit.md) identifies the files and control cases.

**Trust policy.** Separate a constructive fragment from claims that rely on standard classical axioms. The Return certificate itself reports Classical.choice. “The kernel accepted a declaration” needs the toolchain and axiom policy. “The compiled program correctly implements the specification” additionally needs the correspondence chain above. Keep the [ArkenOS checker requirements](../../../ArkenOS/qntm-oblsk/obelisk/docs/design-v2.md#L35) and retain the status of the actual run. Do not retroactively confer those stronger guarantees on prior checks.

### Recommended build sequence

| Stage | Deliverable | Exit criterion |
|---|---|---|
| 0 · Contract | Edition registry, byte rules, grant model, resource units, source map and typed failures | An independent reviewer can reconstruct the exact question, including E, before seeing a result. |
| 1 · Pure core | Rust finite-1 parser, checker, evaluator and an independently specified reference | Match canonical success, refusal, exhaustion, force support and least collision on two environments. Exclude the broken legacy paths. |
| 2 · Evidence | Capture a fresh claim, formalization, rejected rival, exact source, generated goal, proof and scoped review in one journal | Rebuild both graphs. Mutating a premise reopens the right users. A new grant cannot silently change an earlier release. |
| 3 · Choice | Compile the 30, 63 and 85 obligations with the permitted observer and budgets | Preserve necessary preparation, expose the impossible strict menu and select or refuse by future and acquisition deadline. No hidden row in decision logic. |
| 4 · Transfer | Run 21 with the two raw replies in a clean recipient. Repeat 12 under its own version. | Match all transitions after deleting origin access. Reject swapped decoders and unauthorized routes. Test crashes, conflicts and ambiguous sends. |
| 5 · Pilot | An unseen private research task with a second custodian and an approved contract | Independently check the packet, recover and do new work. Report all failures. Keep physical, public and unbounded services separately gated. |

**Hard release blockers.** Freeze the wire tags and ceilings. Prove or bound arithmetic safety. Resolve or disable incorrect legacy proof paths. Validate the independent reference against every enabled lowering. Require evidence for authority, recovery, observation of side effects and conflict handling on the actual service. The finite demonstration supplies a target for these tests. No real owner has authorized the sample transfer.

**Implementation boundary.** Start with one local writer per authority domain and versioned outbox recipients. Keep content-addressed evidence separate from rebuildable indexes. A source body can be subject to retention constraints, including removal. A digest or locator can itself be sensitive. Preserve only permitted evidence of the loss. A sanitized public view must be freshly derived and tested against the audience rule. Never publish the private SQLite file, provider paths or internal proof packet by default.

## 16  Disposition and the decisions still requiring authority

There is enough to implement a bounded, exact core. Choose the smallest independently testable service with a genuine next use. Require every future extension to supply the access, operation, resource and correspondence evidence it needs.

| Decision still owed | Recommended disposition for the private pilot | What would change it |
|---|---|---|
| Who obligates whom to act? | Explicit accepted duties with budget, expiry and arbitration, including preauthorized standing duties. | A new adopted enactment law with a progress argument. |
| What may each observer learn? | Whole-transcript ceiling per audience and coalition, private diagnostics only under a grant. | An approved weaker ceiling or a more restrictive real channel. |
| Who can continue the same participant? | Lineage plus preserved capabilities and authority. Otherwise make a descendant or record a gap. | A tested succession and revocation protocol under the intended failure model. |
| What constitutes conformance? | finite-1 only, bytes and semantic witnesses compared independently. | Passing cross-host tests for an explicitly enlarged profile. |
| Who may promote historical claims? | Keep scoped evidence and original speakers. Route all 99 limited interpretations through review. | A source-specific interpretation witness and the relevant authority. |
| What discovery or physical claim will ship? | First prove reusable finite inquiry in a prospective trial. Keep controlled phase separate. | Preregistered, independently reproduced performance or physical evidence. |

The [decision register](Decisions.md) gives all twenty defaults, a test for each, the six authority and evidence boundaries and the 33 original questions. The [implementation audit](Implementation.md) preserves the 32-word compatibility reference. The [coverage appendix](Coverage.md) explains how each source and proof was treated.

**Final recommendation.** Make a successful first build answer one question, justify the legal path to that answer, deny an excessive release, survive the loss of the original process and answer a new question. At each point another person should be able to identify the assumptions, inspect the evidence and say exactly what would break the claim. That is the smallest end-to-end implementation that tests the architecture.


# Decision register · implementation edition

[Blueprint](Blueprint.md) · [Query the register](../obl-implementation-edition/queries.sql) · [Acceptance matrix](../obl-implementation-edition/tests.tsv)

**Decision 04 is the controlling correction.** Filter by the whole obligation before ranking. Require every remaining branch to discharge the question on time, respect the audience and leave the promised future. Price only viable plans. Decision 20 now includes a concrete before-loss acquisition bound. Decisions 11 and 12 require a binding between the stored bits and the exact decoder. None of these recommendations asserts fresh owner ratification.

## Six outstanding areas, disposed individually

A proof needs no vote about its conclusion given its premises. An owner can choose which premises describe a service. A historical assertion, working device or empirical advantage needs evidence even after the service is approved. The following defaults make the candidate implementable without assigning the author an unrecorded decision.

| Area | Recommended rule now | What genuinely needs authority | What still needs evidence |
|---|---|---|---|
| 1 · Activation and choice | A1 is a named conditional law. A2 serves an accepted unresolved obligation by a legal rank-decreasing plan. Allow preparatory work. Preserve viable alternatives when promises do not choose. | May a live formulation bind its owner without a separate acceptance? Which future, spending limit, arbitration and right to stop govern it? I favor explicit acceptance, including preauthorized standing duties. | Show that an endogenous trigger actually occurs if it is claimed as a law of the foundations. Demonstrate a real progress and conflict protocol. |
| 2 · Audience and survival | Use the strict whole-transcript rule. Price access to a continuable object as disclosure of its observable futures. For durable handoff tolerate loss of the recipient’s original readings. Permit private intermediates only within a declared trust boundary. | Who may learn route, proof, timing, price, sender, refusals and combined answers? Who may keep raw evidence and for how long? | Audit the actual channel including observable metadata, intermediaries, retries and coalitions. The finite label theorem covers only modeled observables. |
| 3 · Identity and custody | An owner controls one private line of accepted revisions. Forks receive descendant identities. Migration preserves identity only with verified lineage, capability and authority continuity. | Designate a successor authority, recovery and revocation rights, a lawful retention policy and acceptable degradation after provider loss. | Independent-custodian migration, lost keys or grants, ambiguous remote completion and a new operation after restoration. |
| 4 · Implementation release | Ship a bounded, versioned, exact finite profile. Keep the historical reader behind compatibility tags. Require independent goal checking and canonical refusals. | Freeze supported grammar, numeric ranges, cost units, allowed checker assumptions and what constitutes byte equality for this release. | Close known backend discrepancies, verify source-to-goal fidelity and reproduce canonical bytes across independent targets. |
| 5 · Historical ratification | Admit scoped constructions as technical evidence. Preserve all 99 records and the F23–F24 rollback. Keep broader interpretations conditional. | Who can ratify which span, supersede a formulation or publish a derivative? | Complete each missing correspondence. The eight improved rows do not turn the remaining 91 into proofs. |
| 6 · Discovery and physical realization | First research task is a reusable finite inquiry with a clean successor. First phase task is the controlled square with dephased and uncontrolled controls. | Choose the target, permitted apparatus and disclosure, challenge owner, resource accounting and success threshold in advance. | Unseen challenges, independently calibrated competitors, hardware access, replication and transfer. |

## Twenty decisions and falsifiable acceptance tests

These are test specifications. The coverage record identifies executed checks. The corresponding database view is `current_decision`.

### 01 · Identity

One continuing private participant per live expression. Keep term and occurrence identity separate.

**Basis and limit.** Recorded direction. Birth and attestation protocol proposed.

**Acceptance.** Open two owners with the same term. Reject a write against a stale parent. A fork keeps both origins and gains a new owner.

### 02 · Memory

Use fixed-future profile equality for state. Keep separate working state, private evidence, history and release.

**Basis and limit.** Derived for declared futures. F23–F24 remain withdrawn.

**Acceptance.** Coalesce histories with identical allowed futures. Add a new query that separates them. Restore from licensed evidence or report missing state.

### 03 · A1

Classify actor-only transformations by preservation and symmetry. Require explicit admission and orientation.

**Basis and limit.** Theorem on separated comparison space. Guarded motion is one chosen profile.

**Acceptance.** Check the positive and silent branches, an invisible actor and a reversed orientation. A silent branch must preserve the ordered frame in the guarded profile.

### 04 · A2

Determine viable plans for the actual obligation before ranking by cost. Permit constant-reply preparation.

**Basis and limit.** Supersedes generic split-first ranking. Worst remaining support is optional for that particular objective.

**Acceptance.** Keep all three preparations for 30. Refuse strict 63 with a closed obstruction. For 85 with two public calls and private cap seven admit only 21 if either checkpoint is allowed. Refuse a left guarantee.

### 05 · Trace

Keep causal ancestry, actual order, inherited prefixes and observed traces distinct.

**Basis and limit.** Interchange needs a proof for the whole contract.

**Acceptance.** Swap independent contacts and then give them one consumable shared grant. Only the first swap may pass if order is hidden. Preserve both actual histories.

### 06 · Ports

A port declares role, polarity, multiplicity, authority, fields, reply and conflicts.

**Basis and limit.** Historical occurrence alone confers no grant.

**Acceptance.** Reject wrong polarity, multiplicity, expired grant and same-round circular justification. Prove no message escaped on rejection beyond the permitted refusal.

### 07 · Surface

D7 core with a locked dialect and explicit effects. A file declaration has no power to create an agent.

**Basis and limit.** Compatibility syntax identified separately.

**Acceptance.** Parse the pinned positive fragment. Reject a call from another dialect, mismatched row keys and a missing unit. Reading model never creates an owner.

### 08 · First use

Pilot transferable exact research claims with a fresh successor.

**Basis and limit.** Controlled phase trial requires additional physical access.

**Acceptance.** Hide the realized row. A clean recipient must use the licensed package to answer an unannounced next request. A transcript-only control must fail on 726 versus 924.

### 09 · Bank

Supply ordered aligned probes, unit where needed and controlled placements when physically claimed.

**Basis and limit.** The finite zero-pattern criterion is exact.

**Acceptance.** Enumerate occupied patterns including all zero. Test one target true at zero with no unit. Repeat with a unit and with zero absent.

### 10 · Equality and cost

Retain X,S,T,A,C and attach E. Charge named shared paid nodes and actual measurements under separate units.

**Basis and limit.** Proposed convention. Preserve duplicate occurrence slots.

**Acceptance.** Compare two uses of one named product, two separate commissioned products and two visible readings. Preserve operand multiplicity and distinguish all three cost accounts.

### 11 · Determinism

Bind exact inputs, versions, orders, costs, failures and witnesses.

**Basis and limit.** Deterministic replay is conditional. Historical cross-platform conformance remains open.

**Acceptance.** Match independent semantic bytes on success, refusal, empty fibre, resource exhaustion, permutation and a collision with competing witness pairs. Require (0,3) in the published example.

### 12 · Admission

Bind proof by edition, source, ordinal, polarity, assumptions and environment.

**Basis and limit.** Require a separate interpretation bridge and feasibility witness.

**Acceptance.** Mutate polarity, width, budget, declaration index, import, goal and one source byte independently. No prior proof may clear the changed binding.

### 13 · Implementation

Rust implements, Lean checks, Swift remains a frozen comparator and Python supports experiments.

**Basis and limit.** Semantic choices within expressions execute in `.obl`.

**Acceptance.** Feed Rust and an independent reference the same locked input. Compare ordered output and first divergence. Fail closed for unimplemented lowering.

### 14 · Evidence

Use versioned objects and ordered role slots over immutable events.

**Basis and limit.** Implemented private projection. Recheck rights on each use.

**Acceptance.** Rebuild from the event cut. Traverse c34 through the exact six commands and back. A changed command flags the dependent interpretation without revoking unrelated proofs.

### 15 · Adoption

Keep separate statuses for proposal, adoption, proof, execution, replication, withdrawal and supersession.

**Basis and limit.** One authority and scope per ruled assertion.

**Acceptance.** Enter a withdrawal and a dissent after proof. Historical reads still show the proof. The current policy denies a fresh release. Copied agent text has no author vote.

### 16 · Enactment

Require progress on accepted obligations with available plans.

**Basis and limit.** New normative commitment. Idle behavior is consistent with the bare calculus.

**Acceptance.** Compare an unaccepted proposal, an accepted bounded duty with a legal strategy and one with no safe plan. Record inactivity, decreasing rank and a justified block respectively.

### 17 · Geometry and quantum

Type geometry, pairing, signed lift, channel, controlled use, distribution and sample separately.

**Basis and limit.** Preserve the earlier model’s chosen extension only in that scope.

**Acceptance.** Check equal unsigned actions with different controlled signs and repeat after dephasing. Refuse physical conclusions if controlled access or calibration is absent.

### 18 · Completeness

Claim finite functional completeness on supplied banks. Admit growing store and iteration separately.

**Basis and limit.** Conditional tape simulation. No claim of self-enactment.

**Acceptance.** Reproduce the two-input truth bank with and without a unit. Separate bounded exhaustion from halt and test head movement past both ends in the growing profile.

### 19 · Discovery

Require sealed prospective trials and a successor that performs new work.

**Basis and limit.** Retrospective inquiry and matched controls have limited scope.

**Acceptance.** Seal an unseen target, scoring rule and matched budgets before discovery. Require independent reuse and record all failures including no improvement.

### 20 · Continuation

Preserve declared abilities and rights at every transfer. Support full prior loss for durable exact handoffs.

**Basis and limit.** The finite minima measure one contract. Renewal requires custody, storage and continuing evidence.

**Acceptance.** Strip one required bit, revoke a right, retire the old process and interrupt a remote effect independently. Demand a new permitted successor action or a typed gap on each run.

## All 33 numbered questions

The grouping below preserves the original identifiers. Use the new dispositions above for the current recommendation.

| Original labels | Present resolution |
|---|---|
| O1.1, O2.3, O3.2, O13.1, O14.1 | 01, 05, 10. Separate occurrence, extensional value, trace and construction. |
| O1.2, O1.3, O1.4, O1.5, O1.6 | 06, 07, 09, 18. Typed banks and finite terms, explicit additional storage for recurrence. |
| O2.1, O3.1, O3.4 | 06, 07, 11. Bind alignment and order. Standardize the wire format before production. |
| O2.2, O3.3, O5.1, OF.1 | 09, 10. XOR span, paid product, unit and attained zero criterion. |
| O4.1, O4.2, O4.5, O7.1, O7.2, O7.3, OF.2 | 02, 11, 12, 20. Finite recovery plus witnesses, extra ceilings for handoff, unsupported infinite claims explicit. |
| O4.3, O6.1, O22.1 | 03, 04, 05, 16. Execution and choice need supplied laws. |
| O4.4, O6.2, OF.3 | 08, 17. Define the exact permitted measurement and controls. |
| O5.2, O5.3 | 09, 10. Named DAG sharing and charged objective. |
| O6.3 | 16, 17. Preserve conditional algebraic constructions, separately justify geometry and enactment. |

## One disposition per original question

The question text here is a short paraphrase. The linked register item preserves its wording. Each rule is the recommended interpretation for this edition. The database maps each proposal to its source and decision group.

| Register item | Question | Disposition |
|---|---|---|
| [O1.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D1/text.md#L18) · D1 | What counts as meaning? | Use the profile for extensional meaning. Preserve construction, occurrence and execution separately. |
| [O1.2](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D1/text.md#L19) · D1 | Which arguments are admitted? | Start with a finite nonempty ordered domain and explicit encodings. A wider carrier requires a new decision procedure or proof. |
| [O1.3](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D1/text.md#L20) · D1 | Are arguments queries? | Treat a case as supplied data. Reifying a query as an argument requires a specified code, type and evaluation relation. |
| [O1.4](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D1/text.md#L21) · D1 | Why does evaluation finish? | Structural evaluation on a finite acyclic term terminates. Bound search separately and distinguish exhaustion from falsity. |
| [O1.5](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D1/text.md#L22) · D1 | How are wider results expressed? | Use ordered tuples of aligned bit queries with declared encoding, width and order. |
| [O1.6](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D1/text.md#L23) · D1 | Can evaluation act? | Queries are pure in the first profile. A named, admitted crossing or measurement is a separate transition. |
| [O2.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D2/text.md#L25) · D2 | What supplies the leaves? | Declare a probe bank, source, role, preparation and common case keys. No implicit universal observation. |
| [O2.2](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D2/text.md#L26) · D2 | What can recursive disagreement express? | Exactly the binary linear span of a nonempty bank. Supply products and a unit where needed for broader targets. |
| [O2.3](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D2/text.md#L27) · D2 | Does commutativity identify source terms? | It identifies their pure values. Preserve the order of slots, expense and observation events where visible. |
| [O3.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D3/text.md#L31) · D3 | What does input denote? | Resolve it to a typed leaf identifier in a specified bank. An argument coordinate and an anchored comparison are different bindings. |
| [O3.2](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D3/text.md#L32) · D3 | How can a bit carry a construction? | The bit is the answer at one argument. The typed DAG and source tree carry the program. |
| [O3.3](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D3/text.md#L33) · D3 | Where do constants and products originate? | Supply a unit explicitly or prove it available on the attained patterns. Record paid change nodes and controlled access. |
| [O3.4](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D3/text.md#L21) · D3 | How is comparison named? | Bind ordered item IDs, the relation and anchor ID. Expand edges to one canonical matrix after validating symmetry, diagonal and the positive witness when required. |
| [O4.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md#L34) · D4 | What is a record? | A deterministic function on cases. A tuple is a common realization. Its fibres induce the equality used by recovery. |
| [O4.2](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md#L35) · D4 | How is preservation checked? | Group attained finite rows. Require a supplied proof or a separately admitted decision procedure on unbounded carriers. |
| [O4.3](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md#L36) · D4 | Where does time enter? | Use causal precedence, the actual admitted event sequence and observable trace. Static evaluation supplies no clock. |
| [O4.4](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md#L37) · D4 | What does a quantum record justify? | Condition recovery on the declared measurement outcomes. State preparation, compatible access and disturbance each require evidence. |
| [O4.5](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md#L38) · D4 | Which collision is canonical? | Choose the least ordered pair of original indices i less than j in lexicographic order across all fibres. |
| [O5.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D5/text.md#L48) · D5 | Is one available? | Never implicitly. Without a unit check factorization and the attained all-zero constraint. On a nonempty bank missing zero, one is constructible. |
| [O5.2](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D5/text.md#L49) · D5 | Which products cost? | Count distinct named paid definitions in the agreed sharing scope. Charge observations, retained bits and physical operations separately. |
| [O5.3](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D5/text.md#L50) · D5 | Which normal form controls cost? | A semantic normal form fixes value under declared completion. Charge the submitted implementation or a separately verified rewrite. |
| [O6.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md#L33) · D6 | What makes an interaction happen? | An authorized event under a named law at a specific causal cut. A static crossing equation does not initiate it. |
| [O6.2](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md#L34) · D6 | How do quantum operations enter? | Version each realization with its preparation, controlled use, output interpretation and resource witnesses. |
| [O6.3](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md#L35) · D6 | Which former primitives are accounted for? | Derive pair-relative profiles, zero, fusion and pairing in the comparison model. Turn and crossing need the stated symmetry or factor premises. Require separate matches to every older use of charge. |
| [O7.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md#L32) · D7 | What does recovery return? | Return the attained decoder or separating pair with polarity, status and proof binding. Unsupported or exhausted is a separate outcome. |
| [O7.2](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md#L33) · D7 | How is a record supplied? | Allow ordered computed queries and typed observed columns. An external record remains a premise until its origin is established. |
| [O7.3](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md#L34) · D7 | Where is recovery decidable? | The pilot decides explicit finite instances. Do not promote a finite prefix check into a universal result. |
| [OF.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F4/text.md#L20) · F4 | Does a positive pair give a global constant? | It supplies 11 on the selected two tests only. Establish the whole-domain unit independently. |
| [OF.2](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F4/text.md#L21) · F4 | Must the item collection be finite? | No such general conclusion. The table checker needs a finite enumeration or a checked finite sufficient quotient. |
| [OF.3](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F4/text.md#L22) · F4 | What is the status of the Pauli model? | A realization of the pairing. Signed lifts, phase controls and the physical channel require additional choices. |
| [O13.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F13/text.md#L26) · F13 | May equivalent pure terms be merged? | Share under a specific equality and cost contract. Keep occurrence-to-definition mappings even where cancellation erases a term. |
| [O14.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md#L31) · F14 | Where does required equality live? | Attach E in the versioned envelope of the five-field formulation. Missing E blocks any claim relying on an unspecified substitution. |
| [O22.1](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md#L17) · F22 | Does comparison enforce its own execution? | The finite realization is constructive under an admitted law. Idle and invoked histories agree on the static premises, so a duty to act needs an additional rule. |

## How to record a ruling

Append an event identifying the actor, scope, exact decision version, chosen alternative, effective causal cut, expiry, dissent, and any superseded authority. Bind the supporting evidence and conditions for reconsideration. Re-evaluate the dependent grants and claims. A signature activates only its named scope. A checked theorem continues to depend on its own assumptions. A later choice changes which theorem is useful without changing its proof.

[Original decision questions](../obl-blueprint-20261220/Decisions.md) · [Historical grounds](../obl-reconciliation-20261220/grounds.tsv) · [Previous synthesis](../obl-final-20261220/Decisions.md)


# Implementation audit · what the first build can trust

[Blueprint](Blueprint.md) · [Release decisions](Decisions.md) · [Proof log](../obl-implementation-edition/proofs.log)

## Current disposition

Treat Rust as the host for the first compiler and exact evaluator. Lean checks the independently stated core and submitted finite evidence. Use the Python and JavaScript tools to construct, challenge and inspect evidence. The semantic result of a live choice must be supplied by an admitted term or be recorded as a distinct external input. Retain frozen Swift on the shared test domain. Do not make the research browser or graph a source of mathematical truth.

The full token inventory below covers compatibility. The trusted pilot admits only the finite-1 subset in section 5 of the blueprint. Guarded inquiry requires a declared extension. A live owner exists by an authorized event. The model declaration has file scope.

| Item | Evidence now | Limit to preserve |
|---|---|---|
| D7 input, other, change and recovery | Construction on finite attained patterns with explicit access, constants and costs | The access and cost model are supplied. |
| 224-program bridge | 3,936 exact scoped checks bound to 23 banks | One finite edition. Host projection and prose correspondence remain separate. |
| Later programs | Static binding check against records of 5,211 Lean judgments across 367 program entries | No claim of 5,211 independent inventions. |
| New TwoTap example | 25 Rust judgments, 86 transition and 193 Boolean gate equalities in Lean | The reader binds the tests. A proof of arbitrary source elaboration is open. |
| Live service | Earlier controlled local commits, restore and new inquiry | No remotely durable succession or exactly-once guarantee. |

### Dependency and failure policy

Keep unimplemented terms parseable under their declared legacy dialect. Reject their execution in the pilot before side effects. For each supported target require a feature manifest, a total preflight of bounds, canonical failure semantics, independent source-to-goal checks, authorized axiom policy, mutation controls and byte comparisons. No generic fallback to an approximate or more permissive implementation. Preserve negative results in the same index as successes.

### The exact new case

[TwoTap source](../obl-implementation-edition/TwoTap.obl) · [Rust result](../obl-implementation-edition/TwoTap.receipt.json) · [Transition and gate checks](../obl-implementation-edition/TwoTap.lean) · [Separate reader](../obl-implementation-edition/check_taps.py) · [Eight acquisitions](../obl-implementation-edition/taps.json)

The first six supplied columns are the unit, answer, two selected private replies and two request bits. All computed outputs precede the expected-answer suffix. Decoding the state does not use the request. Guarded transition uses that decoded state and one decoded request. The suffix is test evidence, restricted to the harness. The finite batch is a truth table. A production participant would receive its own permitted readings and a revised packet with a licensed decoder, never a public dump of the table.

## Historical parser and backend audit

The following source survey is retained at the original inspection cutoff. Later results in the table above qualify its release assessment. File anchors refer to the versions then inspected.

The recursive language has two expression constructors beyond the supplied probe, counting the paid extension. The 32-word compiler is an executable candidate surface. The v8 executable takes five kinds of finite JSON requests. The three interfaces have separate source contracts. A conforming implementation of the author's full mission still needs an inhabited execution law, a specified selector and a canonical trace. This audit reads source and archived evidence. It performs no build, fixture replay, hardware run or fresh Lean check.

## 1. Source and version map

| Source | Interface that actually exists | Authority and extent |
|---|---|---|
| ArkenOS author register | `input`, `other(q,q)`, paid `change(q,q)` and external `recover(R,q)` | D2/D3 give recursion and the supplied probe family. D4/D7 put preservation outside expressions. F20–F22 define traces and the shift of future observations conditional on admitted actions. Exact probe encoding, certificate order, execution and agent selection need a contract. [D3](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D3/text.md:3) · [D7](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md:3) · [F20](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md:1) |
| `fundamental-9d56c052` | Rust `obelisk-lang` reads source files for `check`, `run`, `certify`, `emit`. `dict` and `force` use separate CLI paths. | The full text parser and five examples live here. It depends on the v8 Rust core. Language verdicts, Lean certificate generation and hardware emitters are distinct entry points. [Rust library](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/lib.rs:21) · [CLI](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/main.rs:175) · [Cargo manifest](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/Cargo.toml) |
| ArkenOS vendored candidate | Same parser and evaluator source as Fundamental in the compared `src/` trees. `lean_cert.rs` differs. | Documentation reports seven tests passing and five certificate-path failures in its snapshot. The candidate deliberately lives under `lab/candidates`. The author-language and runtime directories are placeholders. A separate 20-module Mathlib-free Lean closure exists as a candidate. [Runtime candidate](/Users/will/ArkenOS/qntm-oblsk/obelisk/lab/candidates/fundamental-9d56c052-runtime/README.md:3) · [Runtime status](/Users/will/ArkenOS/qntm-oblsk/obelisk/runtime/README.md:3) · [Language status](/Users/will/ArkenOS/qntm-oblsk/obelisk/language/README.md:3) · [Lean closure](/Users/will/ArkenOS/qntm-oblsk/obelisk/lab/candidates/forcedictionary-closure/README.md:3) |
| `gamma-compose-01a2913b` | Later isolated fork of the same Rust source language. | Parser, AST and checker match the inspected Fundamental files. Engine, dictionary, Lean emitter and hardware emitter differ. The fork implements refusal-aware composition quotients. Both emitters refuse those partial quotients. It shares the same receipt engine label, so provenance needs a compiler version or digest. The common v8 receipt envelope has a fixed version field for its schema. [Receipt envelope](/Users/will/Developer/obelisk-v8/rust/crates/obelisk-core/src/lib.rs:9) [Fork changes and saved checks](/Users/will/Developer/obelisk-v6-wt/gamma-compose-01a2913b/Report.md:91) |
| `obelisk-v8` | Rust `obelisk-cli otherness, quotient, c76_wiring, shared_lift, trace_r`, with preset data or the supported JSON input schemas. | The five-layer spec has its own EBNF and type/effect judgment. The bootstrap dispatches the five JSON engines directly. Its kernel file proves selected generic laws and local examples. Numeric censuses, higher cocycle and tensor calculations have separate evidence. [Grammar and scope](/Users/will/Developer/obelisk-v8/SPEC.md:7) · [Actual command dispatch](/Users/will/Developer/obelisk-v8/rust/crates/obelisk-cli/src/main.rs:10) · [Evidence split](/Users/will/Developer/obelisk-v8/README.md:46) |
| v6/v7, Swift Core and Obelisk Local | The Lean repositories carry definitions and results. The frozen Swift package runs bounded JSON computations. Obelisk Local is an offline CLI/Python/MCP catalogue and harness. | These make independently usable and historically pinned backends. Their tool and proof coverage is separate from either textual language. Swift Core's force-switch compiler and phase solver also have distinct algorithms from the 32-word dictionary's direct finite mask search. [v7 package and canon](/Users/will/Developer/obelisk-v7/README.md:128) · [Swift Core schema and limits](/Users/will/Developer/obelisk-v6-wt/obelisk-core/README.md:19) · [Python/MCP input boundary](/Users/will/Developer/obelisk-v6-wt/obelisk-local/README.md:66) |

The v8 EBNF has `assume`, `allow`, `seq`, `par`, `sample`, `superpose`, and `prove ... by cert(...)`. The 32-word parser explicitly rejects many of those tokens as retired. The actual Fundamental model block accepts `port`, `case`, and `compare`. Top level allows typed or bare declarations and `prove/refute goal(arguments)`. Terms are names, bounded integer or string literals, lists, and dictionary calls. The parser is recursive descent. Source AST nodes carry occurrence IDs and spans, then the engine evaluates declarations before judgments. D3 requires its own mapping from probe syntax to the case and comparison data. [v8 EBNF](/Users/will/Developer/obelisk-v8/SPEC.md:13) · [Retired tokens](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/ast.rs:198) · [Actual parser](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/parser.rs:338) · [AST and types](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/ast.rs:225)

## 2. The verified token list, with intended meanings

The ordered spellings match the Rust parser map, Rust dictionary table, Lean token map and Markdown register. The Lean theorem checks cardinality and uniqueness of the token names. Each description below paraphrases the candidate's operation or declaration. Some dictionary signatures are mathematical descriptions with executable fragments or restricted implementations, as detailed below. [Rust AST](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/ast.rs:54) · [Rust dictionary](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/dictionary.rs:19) · [Lean token theorem](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/ForceDictionary.lean:743) · [Full signature and cost register](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/DICTIONARY.md:107)

| # | Token | Candidate meaning |
|---:|---|---|
| 1 | `model` | Declare the namespace and supplied domain, ports and comparison. |
| 2 | `port` | Boundary atom or nonzero coordinate direction. |
| 3 | `line` | Two distinct ends, with projectively equal directions rejected when coordinates are used. |
| 4 | `case` | Ordered finite case domain or binding. |
| 5 | `word` | Exact signed word in binary X/Z coordinates and phase mod four. |
| 6 | `bit` | Constant Boolean formula. |
| 7 | `read` | Aligned input formula or finite record declaration, according to context. |
| 8 | `compare` | Supplied comparison on originals, extended by the inferred pairing on profiles. |
| 9 | `other` | XOR/disagreement, including addition of aligned profiles. |
| 10 | `change` | Binary Boolean product, charged one. |
| 11 | `branch` | Conditional expressed as the no branch XOR the condition times the difference, with simplification. |
| 12 | `turn` | Transvection x ↦ x + B(a,x)a. |
| 13 | `braid` | Move the actor through the pair, returning (turn(a,x),a). |
| 14 | `produce` | B(x,y)(x+y), yielding the zero profile on silence. |
| 15 | `witness` | Triple-line commutator calculation. Its intended incidence interpretation requires additional hypotheses. |
| 16 | `compose` | Compose two lines at a shared junction, with a refusal case. |
| 17 | `compile` | Refine the finite observation partition to a continuation quotient. |
| 18 | `enact` | Signed-word operations, including LWR, dual, inverse and sign in the evaluator. |
| 19 | `covers` | Decide whether the target is constant on record fibres. |
| 20 | `force` | On one fibre, distinguish empty, all zero, all one and mixed. |
| 21 | `switch` | 3-CNF force-switch by enumeration of masks in the candidate. |
| 22 | `perp` | Pairs agreeing on all supplied reads. |
| 23 | `cancel` | Nonempty even subsets annihilating every supplied reading under parity. |
| 24 | `derive` | A finite decoder formula or a collision. |
| 25 | `reuse` | Decide whether continuation permissions and successor readings descend to the record. |
| 26 | `reversible` | Test two-sided congruence of a retained record for the given transitions. |
| 27 | `build` | Search for a shared product DAG within a finite gate budget. |
| 28 | `encode` | Search for a width-constrained panel that recovers a target within the budget. |
| 29 | `decide` | Run a clocked machine on supplied finite test vectors, with a separate recognized parity theorem path. |
| 30 | `perp_inf` | Test a supplied finite suffix of pairs or produce a designated diagonal prefix. The uniform statement requires separate proof. |
| 31 | `prove` | State an expected positive judgment. The `certify` command invokes Lean separately. |
| 32 | `refute` | State an expected negative judgment with the same separate certificate boundary. |

The author register treats force, memory, reuse, state and minimality as derived uses of D4. DICT.1–6 were moved from the author register to candidate material when their Codex-export provenance was established. [Author register provenance](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/README.md:5) A compiler may expose these as checking commands, derived forms or foreign operations with explicit semantics. A 32-token proof cannot authorize those operations. There is a smaller coincident algebra. On finite probes, D3 yields the GF(2) span. D5 adds ANF relative to the jointly available probes, with constant-one needed for arbitrary values at the all-zero probe pattern. The candidate's affine-bank implementation supplies all-ones automatically. A strict program admitting no such probe needs an explicit bank contract or the zero-row translation, which preserves the paid minimum by centering every intermediate wire at the artificial row. [D4](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md:11) · [D5](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D5/text.md:22) · [Affine bank](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/dictionary.rs:1266) · [Zero-row proof and certificate scope](/Users/will/Developer/obelisk-v6-wt/arkenos-source-3e80/Read.md:5)

## 3. Determinism and completeness that the source actually supports

**Decidable finite fibers.** Exact equality on finite, aligned rows supports a decoder, an explicit twin collision and a four-valued force answer. Lean proves finite `deriveFormula` through a coverage test and recursive formula construction. A covering Boolean record with constants and controlled products supports any Boolean target constant on its fibres. The transfer to physical access needs a model of which inputs can be read jointly. Bounded proof search, finite tests of a uniform machine and compilation of a reported theorem are distinct statements. In particular `decide` scans supplied tests, and general `perp_inf` scans supplied pairs at and after a cutoff. [Lean formula and force](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/ForceDictionary.lean:367) · [Lean derive](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/ForceDictionary.lean:667) · [Runtime decides finite tests](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/engine.rs:2788) · [Finite suffix](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/engine.rs:2880)

**A concrete cross-engine disagreement.** For the identical ordered case rows `R=[0,1,1,0]`, `q=[0,0,1,1]`, the Fundamental `covers` kernel scans first index then second and returns collision `(0,3)`. v8 pushes the first conflict encountered during an arrival scan and returns `(1,2)`. Both are valid witnesses. The discrepancy follows directly from reading the two loops. Their deterministic local conventions are different, so an externally agreed witness order is necessary even for the smallest proof objects. [Fundamental pair scan](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/dictionary.rs:1045) · [v8 arrival scan](/Users/will/Developer/obelisk-v8/rust/crates/obelisk-core/src/recovery.rs:11) · [Author's canonical-witness obligation](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md:32)

**Total resource semantics need an implementation.** Fundamental uses packed `u64` profile coordinates and reports count by `1u64 << rank`. The parser/checker input permits 64 ports and v8's constructor supports 64 rows. A legal full-rank 64×64 alternating matrix made of 32 disjoint edge blocks has 2⁶⁴ profiles, one more than the largest `u64`. The report expression cannot represent the exact count. Also, coordinate inputs use `i64` and line squares use unchecked `i128` multiplication even when serializing ordinary line values. Lines through `(4294967296,0)` and `(0,4294967296)` give a mathematical square of 2¹²⁸. These are representation limits visible in source, without a run. Specify bounded arithmetic and typed errors or implement a wide exact representation. Treat search and memory budgets as explicit source-level resource limits. [Matrix checking](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/checker.rs:310) · [Count expression](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/engine.rs:3635) · [Coordinate square](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/dictionary.rs:704) · [Square in value serialization](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/engine.rs:3413)

**Execution law and choice.** Fundamental's double run compares value and hyperedge maps. The active-line map is built from declared line values. Judgments, a transition trace and an autonomous selector are outside that replay comparison. Its receipt serialization includes occurrence counts and completed judgments, and `certify` additionally embeds a certificate path. A trace contract should bind a semantic event sequence and keep machine-specific paths in diagnostic metadata. The authored mission includes trace and decision equality across runs and machines. Author design-v2 calls for a relational semantics covering A1 ordering and A2 selection, with functionality or confluence and cross-environment agreement. The conformance directory is still a specification placeholder. [Candidate replay comparison](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/engine.rs:3649) · [Receipt fields](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/lib.rs:33) · [Certificate receipt](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/main.rs:235) · [Mission](/Users/will/ArkenOS/qntm-oblsk/obelisk/project/MISSION.md:3) · [Design and test boundary](/Users/will/ArkenOS/qntm-oblsk/obelisk/docs/design-v2.md:29)

**Authority and enacted histories.** A generated profile is a denotation. An admitted actor is an occurrence with permission. The Palomar admission study supplies two concrete laws that agree on all original-actor calls and differ on admission of the generated child. A positive pair-locality theorem derives child admission only if the law is the same function of the internal comparison table and a positive pair has already been admitted. Its separate restricted compiler implements the child's effect with fixed original actors and total `produce` primitives. This is an inhabited useful execution model, including an explicit 19-port controller and concurrent batches. The reported trace-language proof quantifies over legal traces and leaves selection open. This supplies a candidate semantics/simulation lemma for a named interface. [Palomar admission and rival laws](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/admission-path/README.md:9) · [Controller contract](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/admission-path/README.md:98) · [Generator boundary](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/admission-path/engine.py:1)

**Two different quotient questions are implemented.** Refining a fixed observation by its legal futures yields the greatest stable equivalence contained in that observation's kernel. Searching for a greatest *proper* congruence places no observation in the objective and can return no solution. In v8 the former is `quotient::futures` and the latter is `quotient::coarsest`. The general custom CLI calls only the latter. Fundamental's `compile` follows the fixed-observation question. Its permission-aware fork adds refusal to the initial observation. An identical-state quotient also differs from a selector cover when legal action sets overlap, as the source-backed three-case example shows. [v8 quotient functions](/Users/will/Developer/obelisk-v8/rust/crates/obelisk-core/src/quotient.rs:55) · [v8 CLI branch](/Users/will/Developer/obelisk-v8/rust/crates/obelisk-cli/src/main.rs:40) · [Selection quantifiers and checked examples](/Users/will/Developer/obelisk-v6-wt/concord-29159/README.md:5)

## 4. Certificate and backend discrepancies

| Gap | Source evidence | Required closure |
|---|---|---|
| Line witness labels an algebraic zero as incidence | With A=B the inner commutator vanishes and the implementation sets the shared-port flag for every C. Choose C through (1,1) and (1,−1), with A through (1,0) and (0,1). C has no common endpoint with A. The actual attachment theorem requires a nonzero nilpotent inner commutator, and the emitter checks a square equality. [Runtime witness](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/dictionary.rs:731) · [Lean bridge](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/UnifiedDots.lean:160) · [Archived audit](/Users/will/Developer/obelisk-v6-wt/observatory-20261219/reports/compiler.md:7) | Either expose the algebraic value alone or check unique shared junction premises before certifying incidence. Include explicit degenerate controls. |
| Negative `encode` export erases width and budget | Failed synthesis sends every negative through `EncodeRefutedOneOne`, whose payload drops both source parameters. The generated Lean theorem concerns width one and budget one. The archived Orientation program at width one and budget zero passed runtime and was rejected by Lean after translation. [Runtime payload](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/engine.rs:2771) · [Emitter](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/lean_cert.rs:812) · [Concrete archived failure](/Users/will/Developer/obelisk-v6-wt/concord-29159/README.md:80) | Bind domain, widths, budgets, assumptions and claim ID in a typed certificate. Distinguish unsupported export from a verified negative. |
| Generated certificate count has limited coverage | Verifier launches Lean with warnings as errors, accepts a nonempty axiom-report set and allows propext, Classical.choice and Quot.sound. This verifies statements actually emitted under that environment. Several symbolic exports are selective and evaluated tables occur in certificates. The vendored path also has a StandardComplexity dependency outside its candidate Lean closure. [Verifier](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/lean_cert.rs:1765) · [Kernel import boundary](/Users/will/ArkenOS/qntm-oblsk/obelisk/lab/candidates/fundamental-9d56c052-runtime/README.md:9) | Make source elaboration and each checked proposition match explicitly. Record certificate statuses per obligation. Choose and pin the trusted import closure. |
| Quotient metadata appears where a transition backend is expected | Basic total and Bennett quotient branches write QASM annotations. PRS writes a comment and receipt LUT metadata. Circuit simulations cover the supported word and product DAG blocks. The operational-memory example has quotient metadata without an emitted quotient transition. [Quantum emitter](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/codegen.rs:251) · [Lattice emitter](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/codegen.rs:1271) · [Archived artifact comparison](/Users/will/Developer/obelisk-v6-wt/observatory-20261219/reports/compiler.md:25) | Produce checked transitions with initialization, permission, phase where relevant, forward evolution, backward information or cleanup, and equality against the source contract. Mark unimplemented operations as unsupported. |
| Compilation of partial actions is fork-dependent | Original compiler took total actions for quotienting. Fork refines initial observations by a permission vector, gives null refused successors, and limits partial quotients to the evaluator/certifier path. [Gamma fork report](/Users/will/Developer/obelisk-v6-wt/gamma-compose-01a2913b/Report.md:91) | Include enabledness and stopping in the observation. `reuse` owes equal permissions and equal next records on enabled actions. A reversible quotient owes a separate backward law. |

The five saved example receipts report 18, 14, 12, 16 and 21 checked declarations. A read-only hash comparison matches each source and generated certificate to those five receipts and each example source to its two backend receipts. Example 04's surviving QASM contains the line-qubit declaration and quotient comments, and its PRS contains comments. The rechecked bytes support artifact consistency. The certificate numbers and backend output do not establish a verified translation of the full source language. [Example 04 QASM](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/certs/04_operational_memory_and_permissions.qasm:1) · [Example 04 PRS](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/certs/04_operational_memory_and_permissions.prs:1) · [Saved example 04 receipt](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/certs/04_operational_memory_and_permissions.receipt.json)

## 5. Design implications for the blueprint

1. **Keep three identities in the IR.** A source occurrence with an evaluation order, an extensional semantic value, and an enacted interaction with authority and pre/post state answer different questions. Keep a frozen mapping from source IDs and model inputs to each actual event or justified erasure. Canonicalizing XOR trees may erase only what the selected trace contract permits.
2. **Prove one finite reference dialect end to end.** Implement author expressions and `recover` over a named, ordered probe bank. Include legality/permission in a transition interface, a bounded selector measured in semantic steps, and exact measurement as a declared distribution or replayable observation input. Define zero/one capability explicitly. Admit richer candidate ops via checked interfaces or elaboration.
3. **Use semantic and proof objects at different layers.** A reference evaluation returns a canonical result or resource error. A proof obligation returns a checked decoder, checked counterexample or `unknown`, with model, hypotheses, quantifiers and checker scope. Reserve `infeasible` for the empty fibre, `free` for both Boolean outcomes on a nonempty fibre, and `unknown` for insufficient proof or incomplete work. A backend adapter returns the subset of obligations actually lowered. Emit one canonical semantic record, with path- and platform-dependent diagnostics elsewhere.
4. **Give A1 an inhabited model and A2 a declared, legal choice before claiming agent determinism.** Choose an event order for competing enabled actions or prove the authorized concurrent block has equivalent required observations, decisions and canonical traces. Terminality, refused attempts and sampled observations must be explicit. Validate functionality and preservation on raw and quotient states. The Palomar controller, gamma partial quotient and v8 JSON solvers are useful finite conformance fixtures with distinct model restrictions.
5. **Run conformance against another implementation and platform.** Compare whole canonical traces, not receipt-hash strings across serializers. Include the opposing collision orders, degenerate geometric line incidence, exact-width encode refutations, full-rank/large-coordinate boundaries, same-value different-order signed outcomes, all-refused and terminal continuations, and physically unsupported lowerings. Repeated execution of one evaluator is a smoke test. [Design-v2 conformance plan](/Users/will/ArkenOS/qntm-oblsk/obelisk/docs/design-v2.md:48) · [v8 certificate contract](/Users/will/Developer/obelisk-v8/SPEC.md:32)

Scope of inspection covers the author register and design documents, the separate Lean/Rust/Swift/Python entry points, the Fundamental parser/evaluator/certificate/backends, a direct source comparison with ArkenOS and gamma-compose, and selected Palomar and other study adapters. The remaining experiment worktrees and their archived proof executions were screened by source discovery where indicated. Their individual results do not receive fresh verification credit in this appendix.


# Search coverage and verification

[Blueprint](Blueprint.md) · [Thread locators](../obl-implementation-edition/thread.tsv) · [Ranges](../obl-implementation-edition/ranges.tsv) · [Verification log](../obl-implementation-edition/register.log) · [Checksums](../obl-implementation-edition/SHA256SUMS)

## Scope of the complete edition

The opening guide integrates all twelve parts of the subsequent foundational explanation, including the 29 numbered concepts and 18 invariants. It adds a source example for each of the 32 compatibility words and a new adder calculation. The historical reader, database and 50-file manifest remain intact in the sibling implementation edition. Its previous search cutoff and verification scope are preserved below. The companion adder graph records new evidence separately. The search history is unchanged.

The 32 token spellings were compared to the Rust parser and the snippets to their saved example lines. The adder is the only new native program run for this edition. The [Lean log](lean.log) covers the two statements about arithmetic and the XOR lower bound. The graph and test script record the other checks. No production deployment or authority change occurred.

## Main thread and cutoff in the earlier edition

The matching [main thread](codex://threads/01a294a0-bbcb-7770-878c-b70ac3780903) is identified by the original wording and screenshot, the report’s dimensions, the linked folders, the subsequent challenges and the final delivery. This edition follows it through 6,049 physical rows, 7 user requests, 7 final answers and 94 public progress messages. The extra context item contains workspace instructions. The final exchange requested an iPhone reader. The research answer immediately before it is the substantive endpoint for the architecture. [Source fingerprint](../obl-implementation-edition/thread.json).

The source log has response messages and completion events. The [locator list](../obl-implementation-edition/thread.tsv) uses response-message rows and text digests. The previous graph’s 11 main-turn markers used adjacent event rows and stopped at 4520. Both sets remain identifiable. The report accounts for every user request and public answer through this cut. The check does not interpret every tool payload or repeat every prior experiment.

## Fresh checks in the implementation edition

| Material | Verification performed | Remaining limitation |
|---|---|---|
| Direct register | Rehashed the 29 current ArkenOS texts against both saved columns and located [all 33 question labels](../obl-implementation-edition/dispositions.tsv). | The dispositions are recommendations. |
| Four editions | Rehashed all 51 + 169 + 336 + 209 manifest entries. All 765 matched. | Integrity against the saved manifests. No independent redating or source recovery. |
| Broader source sample | Recomputed all 169 physical prefix hashes for 150 histories and 1,146,943 rows, including compressed segments. [Result](../obl-implementation-edition/ranges.log) | Same earlier cut, not a fresh reading of every provider. |
| Historical program bridge | Rejoined 224 byte digests and receipts, all 3,936 ordered checks, their statements, goals, projections, bank locations, recorded axiom dependencies and witnesses. The 407 interpretations retain their own scope. | Source and earlier proof-record check. No replay of old native fixtures. |
| Later finite projections | Verified 367 program entries and 5,211 command lines, projection values, source hashes and matching logged declarations. [Machine totals](../obl-implementation-edition/snapshot.json) | This compares existing evidence. A proof of the whole compiler is still open. |
| General proofs | Checked Uniform, Release, Repairs, Boundary, Rigidity, First and Conservation directly with Lean 4.36.0, one worker, warnings as errors. [Dependencies](../obl-implementation-edition/proofs.log) | The premises, formal statement and real-world interpretation remain separate. |
| New acquisition work | Searched 73 shortest orders, cross-checked 146 branch optima by an independent frame representation and calculated 64 fresh transitions. Tested every seven-letter schedule for common raw reply positions on 85. | Exhaustive under this menu and protocol only. Search lower bounds are computational. |
| New program | Ran only the new TwoTap circuit with the pinned Rust binary. Independently matched all 241 named values and 25 commands. Lean accepted 279 closed transition and bit-plane checks. | The independent source reader and construction of finite witnesses are host code. |
| Transfer | [Clean successor test](../obl-implementation-edition/handoff.log) across 32 inputs. The pure step agrees at 4,096 table and action pairs. Faults expose the cost of a mislabeled or corrupted record. | Fixed decoder, simulated grant, no live external service or intact-record guarantee. |
| Current graph | 67,623 objects and 144,236 slots, integrity and foreign-key checks plus change-impact tests. [Queries](../obl-implementation-edition/queries.sql) | A rebuildable private projection. No production policy engine or ongoing background capture. |

## Earlier provider investigations and proof scope

The following is the scope record carried forward from the last research report. References to a pass or a new study in this historical record refer to that report. The newly repeated checks are listed above. This is the distinction between locating data, screening it, reading it for meaning, checking the translation and proving a result.

## What the successive passes covered

The [thread locator](../obl-final-20261220/thread.json) binds the six user interventions at physical lines 14, 1364, 2868, 2897, 4450 and 4520 and the preceding five answers. The screenshots guided the research roster and deliverables. Statements inside imported material are evidence with speakers, contexts and dates. They are not current instructions. The [first blueprint](../obl-blueprint-20261220/Blueprint.md), [second settlement](../obl-settlement-20261220/Settlement.md), [third reconciliation](../obl-reconciliation-20261220/Blueprint.md) and [A1/A2 amendment](../obl-a1-a2-derivation/Findings.md) are preserved. A later synthesis quoting this conversation gives no independent vote for its recommendations.

**Did every last Claude, Cursor or Grok conversation receive a complete reading? No.** Full live-account coverage, deleted content, unmounted material, sealed images, all attachments and all role attributions are outside the evidence. These are the largest identifiable limits, with separate measures for files, messages, content versions, candidates and interpretations.

| Source | Evidence used | Verification boundary |
|---|---|---|
| Codex | The earlier [broad index](../obl-reconciliation-20261220/joined/inventory.tsv) screened 1,824 Codex files. [Screenshot roster](../obl-reconciliation-20261220/joined/roster.json) covers the 56 original threads plus six, including both v8 investigations. | This pass recomputed all 169 physical prefix hashes across 150 histories including 88 compressed segments, 1,146,943 lines. [Ranges](../obl-final-20261220/ranges.tsv) · [Capture](../obl-final-20261220/coverage.json). |
| Latest synthesis | The [Grand150 cutoff](../Grand150/Evidence.md) at 21:14:41.352 UTC includes 24,152 local positions and 3,613 inherited appearances. There were 2,197 masked appearances. | Checked all 150 derived reader-body hashes and indexed 157 secondary notes by subject outside six scoped exclusions. Later note L280 changed during this pass. Both hashes are retained in the ledger. Individual [reading limits](../Grand150/Ledger.md) govern. No claim of complete verbatim review. |
| Claude | Earlier work examined 4,747 Code file occurrences, 3,855 distinct versions and 1,701,942 physical records including 2,888 matched recovery digests. [Desktop and export accounting](../obl-reconciliation-20261220/claude/COVERAGE.md) covers other sources. | Newly rescanned [1,641 live Code occurrences](../obl-final-20261220/code-sessions.tsv). Every path and file hash matched. The earlier external recovery volume was unavailable at its recorded location. Among the earlier 311 CLI identities, 82 had only metadata and three only indirect references. |
| Cursor and Grok | Repeated the local ordinary-text screen of 463 Cursor composer IDs, 432 project transcripts, 448 Grok databases, 86 project logs, 14 Bot replicas and 12 rescue files. [Totals](../obl-final-20261220/providers.json) · [Anchors](../obl-final-20261220/discovery.tsv). | Provider, anchor and overlap tables matched the earlier bytes. Of the 94 focused Cursor rows, 78 have at least one exact trimmed role/text match with Grok. [2,044 row-level overlaps](../obl-final-20261220/mirrors.tsv) include aliases. Some stores lack a supported text projection. |
| Hermes, ArkenOS and Letta | Earlier [inventory](../obl-reconciliation-20261220/Coverage.md) covered 39,049 Hermes messages across 18 stores and 1,041 ArkenOS JSONL files. Grand150 selected four Hermes and nine Letta histories. | 738 Hermes and 2,572 Letta positions in the narrower reading. Letta’s broader 3,400-file search gave 428 candidates. All 29 current [register texts](../obl-final-20261220/register.json) matched the earlier digests. |
| Antigravity, Gemini, downloads and archives | Earlier 363 conversation stores contained 114,482 steps, plus two overlapping 20,430-step snapshots. Gemini exports and chronological excerpts supplemented this. [Exports](../obl-reconciliation-20261220/joined/sizes.json) include 3,518 Downloads files and 43,664 text members in 160 ZIPs and five DOCX containers, plus 715 pages of 13 PDFs in the broader review. | Selected text and supported fields, including prior archival and worktree reviews. One malformed October fragment, media-only content and inaccessible versions cannot establish any ruling. [Full scope](../obl-reconciliation-20261220/Coverage.md). |

The [prior three manifests](../obl-final-20261220/coverage.json) contained 336, 169 and 51 entries. All 556 matched in this pass. That establishes integrity relative to those manifests. It does not repeat all old mathematical proofs or reconstruct every remote conversation. All new study outputs are confined to this directory. The current synthesis used the earlier parallel reviews as prior research. This final integration and its new tests were performed in the main session.

## New results and their trust boundaries

| Result | What ran | What that establishes |
|---|---|---|
| A1 | [Rigidity.lean](../obl-final-20261220/Rigidity.lean) and [axioms](../obl-final-20261220/Rigidity.log) | Both directions of the actor-only classification, including the invisible case. No locality ansatz. General formal theorem with stated space and symmetry assumptions. |
| A2 | [First.lean](../obl-final-20261220/First.lean) and [axioms](../obl-final-20261220/First.log) | An equivalence for finite binary public decision trees, legal deterministic state changes and unresolved binary target. The proof uses propext. |
| Reversible custody | [Conservation.lean](../obl-final-20261220/Conservation.lean), [axioms](../obl-final-20261220/Conservation.log), [class calculation](../obl-final-20261220/custody.py) and [two solver results](../obl-final-20261220/frontier_check.log) | The reconstruction, conservation and impossibility declarations depend on no axioms. Two finite searches agreed at four capacities on the 71 solvable menus. This is a model of behavioral state, with no provider-identity claim. |
| Locality | [Chains](../obl-final-20261220/locality.py) and [trees](../obl-final-20261220/trees.py) | A written proof for all finite trees plus 29,692 chain queries through size ten and 742,288 nonedge tests across 52,112 oriented, labeled-by-edge-value tree instances through size seven. These finite checks overlap. |
| Disclosure | [Original public search](../obl-final-20261220/public.py), [minimum leaves](../obl-final-20261220/exposure.py) and [independent column search](../obl-final-20261220/independent.py) | All 96 frontiers agree. Replay at the level of formal vectors checked 568 paths and all restoration steps. The minimality proof is mathematical and the two implementations are finite checks. |
| Native language | [Policies](../obl-final-20261220/Policies.json), [choice](../obl-final-20261220/Selector.json), [examples](../obl-final-20261220/FuturesCheck.json), [postconditions](../obl-final-20261220/Postcondition.json) and [resumption](../obl-final-20261220/Handoff.json) | 77 fresh programs with 289 requested judgments in the pinned Rust evaluator and Lean projections. Results include expected refutations. Six selector checks compare output columns over 96 menus. Sixteen postcondition checks verify strict releases, readiness and restoration in task 85. [Frame search](../obl-final-20261220/continuation.py) and [independent comparison-table search](../obl-final-20261220/post.py) check the lower bounds. The [private acquisition and decoding example](../obl-final-20261220/handoff.py) adds 30 checks. The browser independently calculates all 32 continuations and compares them to the finite decoder. |
| Later examples | [Cases](../obl-final-20261220/CasesCheck.json), [loss](../obl-final-20261220/ReturnCheck.json), [compiled storage](../obl-final-20261220/CompiledCheck.json), [groupings](../obl-final-20261220/GroupsCheck.json), [encounter and signed example](../obl-final-20261220/Additional.json) | 290 prior programs with 4,922 newly checked finite Lean projections. No replay of archived executable fixtures. The old receipts are historical metadata. |
| Timelines | [163 tables](../obl-final-20261220/timeline.json) and [checker](../obl-final-20261220/remaining.py) | 1,304 table judgments across 31,075 rows checked by direct grouping and the static reader. No Lean claim for these timelines. In 35 tables, the current text key fails to determine the next text. An ordinal’s success as a lookup key is retrospective. |
| Loss | [Solver](../obl-final-20261220/loss.py), [audit](../obl-final-20261220/audit.py), [thresholds](../obl-final-20261220/radius.json) and [counts](../obl-final-20261220/audit.log) | Exhaustive finite search over internal partitions with monotone rejection and group partitions, checked again for witness validity by direct comparison at each erasure radius. Group and private minima are separate. |
| Bound research unit | [Task 85](../obl-final-20261220/Task85.json) and [test output](../obl-final-20261220/package.log) | Canonical UTF-8 JSON in its ASCII subset with sorted keys, compact separators, integers and one trailing LF. Thirty ordered declarations resolve to the ledger. Five altered records were rejected by pinned comparison. |
| Ledger | [Builder](../obl-final-20261220/graph.py) and [tests](../obl-final-20261220/ledger.json) | SQLite consistency, foreign keys, proof names, cited command text and propagation examples. An edition-local private projection. Production rights enforcement remains separate. |

The later 290 programs plus 163 timeline programs cover the [453-study list](../Grand150/Evidence.md). The counts include reused and nested claims. In total **5,211 finite Lean judgments** were checked here in addition to the three general developments. Repeated judgments are counted by occurrence. [Kernel](../obl-final-20261220/Kernel.lean) proves the bit-plane coverage and force criteria. [Restricted translator](../obl-final-20261220/reader.py) and [local specializations](../obl-final-20261220/Local.lean) retain hand-checked finite cases for star, reuse and compilation. The translator separates source names from its internal domain marker and distinguishes identical content at different numbered occurrences. [Seam projection](../obl-final-20261220/SeamProjection.txt) is a two-bit input to the finite proof after [external calculation](../obl-final-20261220/extra.py) on all 64 basis inputs. Lean checks what follows from those bits. It does not prove the external word interpreter. The Rust parser, historical mappings, Python programs, optimality arguments and hardware remain outside the trusted kernel.

The native binary digest is `70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f`. The checker is Lean 4.36.0, direct invocation with warnings treated as errors. The recorded general results use propositional extensionality and, for equality of functions, quotient soundness. The final proof logs contain no admitted placeholder. The [new decision circuit](../obl-final-20261220/choice.py) checks possible worlds under each hypothetical action with the chosen row set supplied. It does not know which world occurred. The 71 policy circuits separately simulate known-world rows for validation. Their routing codes were compared to full branch traces, including inverse operations. External acquisition, elapsed time and physical confidentiality are outside that test.

## Reproducibility of the earlier implementation edition

The following commands and file names describe the sibling implementation edition. See the complete edition README for this guide, the new adder and the revised PDF.

Preserve this folder and the sibling source editions for full path resolution. The HTML embeds its reading text, lookup tables, command explorer and local simulation. The PDF contains the report, decision register, implementation audit, coverage, the 99 review dispositions and a tappable handoff demonstration. The historical readers remain available as evidence of earlier recommendations. Treat all files here as private. Neither the HTML nor the database is an audience-filtered export.

1. Verify the delivered manifest with `shasum -a 256 -c SHA256SUMS` from this directory. Use a separate scratch copy for regeneration. Compare logical SQLite rows if SQLite page layout changes.
2. `trace.py` indexes the specified main log. `ranges.py` checks the prior prefix set and requires zstd for compressed histories. The main log can grow. Use the recorded row cut for a historical comparison.
3. `custody.py` computes the minimax trees. `frames.py` challenges the resulting depths and writes the menu-order decoder tables. `twotap.py` creates the separate raw-reply encoding and runs only the new source after checking the binary digest. `check_taps.py` validates this packet and emits the closed Lean tests. `handoff.py` tests the new packet and successor. `proofs.sh` invokes direct Lean checks. No project build is needed.
4. `register.py` validates the four prior manifests, reconstructs the SQLite projection from the preserved ledger and emits the browser data tables. `compose.py` integrates the source chapters, decisions and original audit with the current findings. `render.mjs` builds the offline reader. `qa.mjs` tests it and prints the intermediate PDF. `phone.py` adds persistent navigation and verifies every destination. The paths in these scripts reflect the local workspace.
5. The [earliest reader](../obl-blueprint-20261220/index.html), [settlement](../obl-settlement-20261220/index.html), [reconciliation](../obl-reconciliation-20261220/index.html), [boundary note](../obl-a1-a2-derivation/Findings.md) and [final research reader](../obl-final-20261220/index.html) preserve the original arguments and interactive studies. Use the decision register of this edition when defaults differ.

**Limits.** A prior archive may now be disconnected. A sealed or metadata-only conversation supplies no missing text. No independent custodian, external deployment, new physical measurement or public dissemination was attempted. The original role and attribution limits continue to apply. Unknown private context can require a new formulation, never an invented source.
