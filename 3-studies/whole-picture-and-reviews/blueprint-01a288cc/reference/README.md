# Executable finite contract

This is working Python 3 code using the standard library. It accepts a table describing a deterministic device, computes the smallest exact record for its declared interface, and checks the supplied evidence. It exercises the finite step semantics in the [source chapter](../semantics/README.md). It does not parse the proposed surface language.

## Run it

From the reference directory, generate a certificate, verify a saved one, and run the fresh exhaustive tests.

~~~sh
python3 -B finite.py use.json
python3 -B finite.py use.json use.cert.json
python3 -B tests.py
~~~

The second command prints ACCEPT on success. Invalid inputs or evidence yield REJECT and nonzero exit status. The tests require normal Python assertion behavior. The optional test flag --emit writes the eight example JSON files in the current directory.

[Compiler and checker](finite.py) · [Oracle and tests](tests.py) · [Recorded output](tests.log)

## Input format

~~~json
{"format":"finite-view/1","actions":["advance"],"labels":["quiet","quiet","alert","alert"],"steps":[[2],[0],[2],[2]]}
~~~

Exactly four fields. All states can be initial. State IDs run from zero in label order. There are 1–32 labels and 0–16 unique action names. Labels may repeat. Both kinds of string use 1–64 printable ASCII characters. Each source state has one row with one destination per action. An integer is an enabled destination in range. Null marks refusal, leaves state unchanged and clears that permission. The entire mask and the current label are observable. Every finite word over attempted requests, including the empty word, is admitted.

Use UTF-8 JSON up to 1 MiB per file. Duplicate keys, unknown fields, floats and Boolean substitutes for integer indices fail. Canonical hashing uses SHA-256 of the source object serialized with Python json.dumps, sorted keys, ASCII escaping, compact comma and colon separators and no final newline. The hash binds the semantic input to a certificate even if file formatting differs.

## Certificate format

The certificate has exactly eight fields. The format is finite-certificate/1. The source field contains the lowercase digest. The other six are shown here for the example.

| Field | Value | Meaning |
|---|---|---|
| classes | [0,1,2,2] | Each source state maps to a class. Assign IDs contiguously by first occurrence. |
| outputs | [quiet,quiet,alert] | Label decoded from each class. |
| allowed | [[true],[true],[true]] | Permission mask decoded from each class. |
| steps | [[2],[0],[2]] | Successor class by action after totalizing refusal. |
| distinguish | [[0],[],[]] | Action indices for each class pair in lexicographic order with smaller ID first. The empty word observes now. |
| reversible | false | Every totalized action must permute the quotient for this flag to be true. |

Class 0 and class 1 have the same label and permissions. Action zero sends them to 2 and 0. The decoded labels are now alert and quiet. Either quiet class is already distinct from class 2. This explains every word in the certificate. Classes 0 and 2 both advance to 2, which witnesses failure of injectivity.

The checker validates the shapes and source digest, then checks every original state. View decoding must be exact. Mapping a successor to its class must agree with stepping that class. By induction these checks preserve all future observations. Each class pair must have a word shorter than the class count ending in different views. Thus every class is needed. The compiler searches for shortest words. The checker only verifies separation and the length bound. It also tests the permutation flag. With no actions the flag is vacuously true.

## Four fresh contracts

| Contract | Source and evidence | Classes | Fixed-width bits | Reversible |
|---|---|---:|---:|---|
| Current labels alone | [Input](current.json) · [Certificate](current.cert.json) | 2 | 1 | Yes, empty action set |
| Add advance | [Input](use.json) · [Certificate](use.cert.json) | 3 | 2 | No |
| Add visible inspection permission | [Input](authority.json) · [Certificate](authority.cert.json) | 4 | 2 | No |
| Replace advance by a cycle, omit inspection | [Input](cycle.json) · [Certificate](cycle.cert.json) | 4 | 2 | Yes |

The transition from three to four classes costs no extra fixed-width bit. A four-state device can still be irreversible. These are separate questions. The cycle control changes the transition law. It is not an extension of the inspection contract.

## What the tests establish

For three labelled states, two commands and two possible labels, each of six cells has four options including refusal. That gives 4⁶ × 2³ = 32,768 tables. The test enumerates all five partitions independently of the optimizer and checks each candidate for view agreement and update compatibility. It compares the smallest such partition and the existence of a permutation quotient to the compiler output. All cases passed, with 4,574 reversible. Thirteen negative tests exercise altered evidence, a changed source and malformed inputs. The separate [640-case counting argument](../proofs/README.md) has a different sample space.

The checker never invokes the optimizer. They share parsing, hashing and helper code, so this remains a small reference implementation. There is no machine-checked proof of this Python implementation. The test does not cover continuous states, probabilistic transitions, hidden permissions, nondeterministic selection, unbounded proof search or physical reversibility.

## Can the current state survive an upgrade?

Run [migrate.py](migrate.py) with Python 3 from this folder. It checks all 16 ordered changes among these contracts. It assumes a shared physical state index across versions. Same-sized arrays alone would not justify that assumption in another application.

[Eleven conversions succeed and five fail](migration.log). For example, mapping the advance contract down to current reports uses [0,0,1]. The reverse change fails on states 0 and 1 after advance. The upgrade from advance to visible inspection fails on 2 and 3 immediately, because the permission masks differ. An empty distinguishing word is a real counterexample. A successful map converts the stored state for use under the new rules. It does not claim that the two sets of rules are equivalent.
