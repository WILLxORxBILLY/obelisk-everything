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
