# Is there a shared count in the core? Own code, standard library only.
import random
random.seed(58)
X, Y = ('x',), ('y',)
def m(t): return {'x': (1, 0), 'y': (0, 1)}[t[0]] if len(t) == 1 else tuple(a ^ b for a, b in zip(m(t[0]), m(t[1])))
def depth(t): return 0 if len(t) == 1 else 1 + max(depth(t[0]), depth(t[1]))
def size(t): return 0 if len(t) == 1 else 1 + size(t[0]) + size(t[1])
def past(t): return {t} if len(t) == 1 else {t} | past(t[0]) | past(t[1])
# the step law: at once, every act of two things there that are other
W = {X, Y}; levels = [len(W)]
for n in range(3):
    W = W | {(u, v) for u in W for v in W if m(u) != m(v)}; levels.append(len(W))
things = sorted(W, key=lambda t: (depth(t), str(t)))
print(f'1. the step law: things after 0..3 steps {levels} (Turok Common_13: 2, 4, 12, 92) | after n steps exactly the things of depth <= n: '
      f'{all(depth(t) <= 3 for t in W) and len(W) == 92}')
keeps = all(f(t) > f(t[0]) and f(t) > f(t[1]) for f in (depth, size) for t in things if len(t) == 2)
W4 = {(u, v) for u in W for v in W if m(u) != m(v) and max(depth(u), depth(v)) == 3}
pairs = [(s, t) for s in things for t in things if s not in past(t) and t not in past(s)]
opp3 = sum(1 for s, t in pairs if depth(s) < depth(t) and size(t) < size(s))
opp4 = sum(1 for s in things for t in W4 if depth(s) < depth(t) and size(t) < size(s) and s not in past(t))
print(f'2. depth and size both keep the making: {keeps} | depth <= size for all: {all(depth(t) <= size(t) for t in things)} | '
      f'pairs not in each other\'s past that the two counts put the other way round: up to depth 3, {opp3} of {len(pairs)}; '
      f'a thing of depth <= 3 against one of the {len(W4)} of depth 4: {opp4}')
# one act at a time, in a random lawful order: how many things are there when a thing is made? not shared
d3 = [t for t in things if depth(t) == 3]
seen = {t: set() for t in d3}
for _ in range(300):
    made = {X, Y}; todo = [t for t in things if len(t) == 2]; n = 2
    while todo:
        ready = [t for t in todo if t[0] in made and t[1] in made]; a = random.choice(ready); todo.remove(a); made.add(a); n += 1
        if a in seen: seen[a].add(n)
spread = [len(v) for v in seen.values()]
print(f'3. one act at a time, 300 random lawful orders: for the {len(d3)} things of depth 3, the number of things there when each is made takes '
      f'{min(spread)} to {max(spread)} different values; under the step law it is one value for all of one depth ({levels[2]} before depth 3)')
