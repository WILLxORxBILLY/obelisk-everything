"""One continuing target, with a fixed visible plane and k hidden planes.

Run python -B run_audit.py from any directory. The accompanying JSON records
the finite search and an attainable word checked directly on profile masks.

Upper bound. Give the observer extra information by reporting which production
first missed, if any. A miss sets every bit to zero, so all targets first
missing together stay identical under every adaptive continuation. All targets
without a miss share their first-plane state, hence their actual probe history
and next choice. Turns in that plane change none of their hidden bits and
cannot split them. It suffices to follow the single surviving branch through
hidden actions, counting at most one tape per nonempty first-miss group and
one tape for the survivors if any. The empty continuation is always allowed.

The finite graph below tracks the current set of surviving hidden signatures
and the number of nonempty first-miss groups so far. A turn is a permutation.
A production is the same permutation on its hits. Thus survivor identities
stay distinct and only the current set matters for further splits. Each new
group strictly reduces its size. Revisiting a graph vertex cannot improve its
future options, so closing this graph covers words of unbounded finite length.
No first-miss reporting is used to attain the bound.

For arbitrary k there is also a direct bound. On the surviving branch, all
updates are linear turns and every production adds a linear condition equal
to 1 on the original 2k hidden bits. The survivors therefore form an affine
space. Every genuine split drops its dimension by one, so at most 2k groups
can split off, plus one final group. Repeating the block F(c), T(d), F(c)
with each successive hidden pair tests y and then x for x*c + y*d on that
branch. Each of the 2k tests splits the survivors. With visible state b fixed,
a miss becomes immediately visible. This attains 2k+1 in a single fixed word.
"""
from collections import Counter, deque
from pathlib import Path
import json

NAMES = 'abcdefgh'


def signature_search(k):
    # Bit i is B(actor_i, target). The companion of i is i XOR 1.
    # First-plane coordinates have been removed in this upper bound.
    bits = range(2 * k)
    agenda = [('produce', i) for i in bits if i % 2 == 0]
    agenda.extend(('turn', i) for i in bits)
    start = (frozenset(range(1 << (2 * k))), 0)
    queue = deque([start])
    words = {start: ()}
    max_seen = 0
    histogram = Counter()
    edges = 0
    while queue:
        node = queue.popleft()
        survivors, lost = node
        score = lost + int(bool(survivors))
        histogram[score] += 1
        if score > max_seen:
            max_seen = score
            shortest = words[node]
        # No available observation can separate a completely erased group.
        if not survivors:
            continue
        for mode, actor in agenda:
            following = set()
            miss = False
            for value in survivors:
                if value & (1 << actor):
                    following.add(value ^ (1 << (actor ^ 1)))
                elif mode == 'turn':
                    following.add(value)
                else:
                    miss = True
            if (len(following) < len(survivors)) != miss:
                raise AssertionError('Survivors failed to remain distinct')
            nxt = (frozenset(following), lost + int(miss))
            edges += 1
            if nxt not in words:
                words[nxt] = words[node] + ((mode, actor + 2),)
                queue.append(nxt)
    return max_seen, shortest, dict(vertices=len(words), outgoing_edges=edges,
                                    score_histogram=dict(sorted(histogram.items())))


def execute(k, initial, word):
    # Independent lower-bound simulation on coefficients of a,b,c,d,...
    # The visible component initially equals b, probe a. Every turn and
    # production uses the entire target, including all visible coordinates.
    current = 2 | (initial << 2)
    def pairing(actor, target):
        u = 1 << actor
        bit = 0
        for plane in range(k + 1):
            left, right = 2 * plane, 2 * plane + 1
            bit ^= ((u >> left) & (target >> right)) & 1
            bit ^= ((u >> right) & (target >> left)) & 1
        return bit
    tape = [pairing(0, current)]
    for mode, actor in word:
        if pairing(actor, current):
            current ^= 1 << actor
        elif mode == 'produce':
            current = 0
        tape.append(pairing(0, current))
    return ''.join(map(str, tape))


def show(word):
    return [f'{mode}({NAMES[i]})' for mode, i in word]


def study(k):
    size = 4 ** k
    upper, example, graph = signature_search(k)
    tapes = {}
    for origin in range(size):
        tape = execute(k, origin, example)
        profile = ''.join(name for i, name in enumerate(NAMES[2:2+2*k]) if origin >> i & 1)
        tapes.setdefault(tape, []).append(profile or '0')
    if len(tapes) != upper:
        raise AssertionError('The direct, probe-only witness fell short of the bound')
    block_word = tuple(action for i in range(2, 2 * k + 2, 2)
                       for action in (('produce', i), ('turn', i+1), ('produce', i)))
    counts = Counter(execute(k, origin, block_word) for origin in range(size))
    if len(counts) != upper or upper != 2*k + 1:
        raise AssertionError('The general block witness disagrees with search')
    # Separate tests on fresh copies establish F22 distinction on these inputs.
    # On each plane the two final readings give y and x XOR y for x*c + y*d.
    tests = []
    for i in range(2, 2 * k + 2, 2):
        tests.extend([(('produce', i),), (('turn', i+1), ('produce', i))])
    answers = {tuple(execute(k, origin, word)[-1] for word in tests)
               for origin in range(size)}
    if len(answers) != size:
        raise AssertionError('The fresh-copy probes did not separate every input')
    return dict(hidden_planes=k, offered_turns=list(NAMES[:2+2*k]),
                offered_productions=list(NAMES[2:2+2*k:2]), inputs=size,
                fresh_copy_tests=[show(w) for w in tests], distinct_F22_classes_on_inputs=len(answers),
                search=graph, single_copy_upper_bound=upper, shortest_witness=show(example),
                witness_length=len(example), observed_tape_count=len(tapes),
                per_plane_word=show(block_word), per_plane_tape_counts=dict(sorted(counts.items())),
                tape_to_hidden_profiles=dict(sorted(tapes.items())))


if __name__ == '__main__':
    results = [study(k) for k in (1, 2, 3)]
    report = dict(status='PASS', planes='ab, cd, ef, gh in order, truncated per example',
                  initial_visible_profile='b', probe='a',
                  tapes='Present reading followed by one probe reading after each action. Concatenated names denote XOR of the indicated hidden basis vectors.',
                  upper_bound='Exhaustive closure of survivor sets and nonempty first-miss counts, granting immediate detection of every first miss.',
                  lower_bound='One fixed word evaluated on all inputs with the ordinary probe alone.',
                  examples=results)
    out = Path(__file__).resolve().parent / 'evidence' / 'run_audit.json'
    out.parent.mkdir(exist_ok=True)
    out.write_text(json.dumps(report, indent=2) + '\n')
    for row in results:
        print('PASS', row['hidden_planes'], 'hidden planes,', row['inputs'], 'F22 classes,',
              row['observed_tape_count'], 'tapes,', row['search']['vertices'], 'vertices,',
              ' '.join(row['shortest_witness']))
