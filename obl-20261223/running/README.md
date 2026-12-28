# Something that runs

Agent-written, 2026-12-25. The programs in `obl/` are about lines, records and acts. Here is something that runs.

**What it is.** `runner.py` is one launch: one process, one private folder. Its whole state is an .obl program, `memory.obl`. What it does next is read from that program by the .obl compiler, and by nothing else. It holds some ports. A port is a place where things are put: a question, an answer that is forced here, or that the question is free here. No name is put, and nothing says who else holds the port.

**Real AI sessions are in `sessions/`.** The rest of this page is about the smaller thing.

**What it is not.** It is not an expression in Billy's sense. An expression is an AI session. This is the smallest thing that has a private state, acts by itself, and stays one. Its questions are given at launch.

**Where it comes from.** The form of `memory.obl` is from the room of Dec 20 (`house-29203/network/sovereign`), where each owner's state is an executable .obl program. In that room an operator asked for each step, through a host. Here there is no operator and no host.

Run it: `python3 -I obl-20261223/running/live.py COMPILER`. `obl/check.py` prints where the compiler is. The last output is in `live.log`.

## What was seen

| | |
|---|---|
| Who acts, and where next | Read from its own state each time. No one picks, and there is no clock between them. Every group has many different orders |
| Its inside | A is told that p2 and p3 differ, and not what they are. Someone who reads everything at the port can not find more than was asked |
| A question no one has whole | It hears that the whole is free, and asks for the parts the question still turns on. It does not ask for the others |
| Out of reach | If no one who has the answer shares a port with it, or with someone who asks on, its question stays free. Nothing false is put in its place |
| Stopped midway | Launched again with `memory.obl` alone, it ends the same. All it needs to go on is in the present state |
| Two that do not fit | Each keeps what it has. A third takes the answer that comes first. There the order does matter |

## They stopped too soon (found Dec 26)

`stop.py` compares each end with what the group could settle if all were told. The groups hold how things compare, and ask for single things. In 240 groups made at random there are 728 runners, and 414 questions that could be settled together (`stop.log`, ten seeds).

| Way | Ended open, of 414 | Told things kept in memory | Most kept by one |
|---|---|---|---|
| `all`: asks its question, its parts, and what is asked of it | 286 | 214 | 3 |
| `turn`: also asks each question turned by what it saw | 0 | 1193 | 3 |
| `pass`: turns, passes on, and keeps only the answer to its own question | 0 | 386 | 1 |

`pass` settles all that `turn` does, and keeps far less. It follows `../obl/36-PassOn.obl`. It also has all three things of `../obl/25-Three.obl` in that very case: twelve orders and one end, the outer one has its answer, and the middle one does not keep what it did not need. One was stopped midway and launched again with `memory.obl` alone, and the end was the same. What no one keeps is at the ports, and stays there.

So the order never mattered, and that was true. But "the same end in every order" is not "all that could be had". The first test did not ask that.

Two more things came out of this. The test itself stopped them by a clock, 0.8 seconds with nothing new. It now waits for quiet, as `Growth.lean` has it. All of `live.py` was run again that way, and holds. And one line of the new way still kept to "take no more than you need". That alone made it miss in 25 of 40 runs of one group. With "take all that you asked for" it missed in 0 of 40. This is `25-Three` again.

## What running it taught, that the programs did not say

`obl/15-Any` says: in any order, the same end. That is true **if all that can be told is told.** Three things broke that condition here, and each was found by running.

1. **A question must stay open at the port.** A runner said "free" once, and learned the answer later. It has to tell it then. Otherwise the end depends on the order.
2. **What is at a port stays there.** An answer can be there before the question is asked. Whoever asks has to look first.
3. **To ask only for yourself is a choice, and it has a price.** This one is not a mistake, and it can not be mended.

| | Asks for itself only | Also asks on what is asked of it |
|---|---|---|
| What it learns | No more than its own question turns on | What others ask, too |
| The end | Its own question comes out the same in each order. Someone who depends on it to hear of something can be left without, in some orders | The same in every order, down to all that was learned |

**Later (Dec 26): this holds for one that keeps all that it takes. The way `pass` above does not, and has all three.**

**Any two, and not all three:** tell what you can; take no more than you need; end the same in every order. `obl/25-Three.obl` has the proof, from case 8 of `live.py`:

- A's question can be settled in two ways: by one answer that has it whole, or by two parts.
- If the parts come first, A must take both, and then it can tell D one of them. If the whole comes first, A needs no more, and has nothing for D.
- So D's end is the order. To mend it, A must take what it does not need, or keep back what it could tell.

I did not find this in the record.
