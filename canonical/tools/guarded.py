"""Replay delayed J8 writes against a compiled native continuation quotient."""
from dataclasses import dataclass, replace
from itertools import product
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import replay
from receivers import cube_pair, cube_turn


@dataclass(frozen=True)
class Offer:
    receiver: int
    slot: int
    before: int
    hit: int
    paid: int | None
    after: int
    value: int


class Receiver:
    """Serial, trusted, single outstanding offer. Failure leaves state alone."""

    def __init__(self, name, initial, values):
        self.name, self.grade, self.values = name, initial, values
        self.slot = self.reads = 0
        self.pending = None
        self.writes = []

    def offer(self):
        if self.pending is not None:
            raise ValueError('awaiting delivery')
        x = self.grade
        hit = self.values['hit'][x]
        paid = self.values['paid'][x] if hit else None
        self.reads += 1 + hit
        y = cube_turn(1, x)
        q = self.values['receipt']
        replay.require(q['transitions'][0][q['class_of'][x]] == q['class_of'][y], 'transition')
        value = hit ^ paid if hit else 0
        replay.require(value == self.values['write'][x] == hit * cube_pair(2, y), 'write')
        self.pending = Offer(self.name, self.slot, x, hit, paid, y, value)
        self.grade = y
        return self.pending

    def deliver(self, evidence):
        if self.pending is None or evidence != self.pending or self.grade != evidence.after:
            return False
        if evidence.hit:
            self.writes.append((self.slot, self.grade, evidence.value))
        self.pending = None
        self.slot += 1
        return True


def check_delivery_counts(values):
    """Test the side register against actual turns and against a substitute path."""
    # A single authorized turn and any positive odd repetition have the same endpoint.
    # For a cold probe even the parity of the turn count is unavailable.
    hot = [x for x in range(8) if values['hit'][x]]
    replay.require(len(hot) == 4, 'hot set')
    for x in hot:
        local = Receiver(0, x, values)
        offer = local.offer()
        states = [x]
        for _ in range(33):
            states.append(cube_turn(1, states[-1]))
        replay.require(states[1] == states[3] == offer.after, 'tripled raw turn')
        # Recompute each period by incrementing it once per event.
        for slack in range(33):
            passing = []
            for period in range(1, 34):
                meter = 0
                counts = []
                for count in range(1, slack + 2):
                    meter = (meter + 1) % period
                    if states[count] == offer.after and meter == 1 % period:
                        counts.append(count)
                if counts == [1]:
                    passing.append(period)
            expected = ((slack // 2 + 1) // 2) * 2 + 1
            replay.require(min(passing) == expected, 'minimum side register')
        # With slack two a three-cycle separates three from one on the live arm.
        # A meter attached to the single controller grant sees one in both worlds.
        def view(actual, observed):
            return (states[actual], observed % 3, offer)
        replay.require(view(1, 1) != view(3, 3), 'live arm')
        replay.require(view(1, 1) == view(3, 1), 'diagnostic substitution')
        replay.require(local.deliver(replace(offer)), 'identical current copy')
    print('PASS delivery counts on four hot starts, slack 0..32 and substituted diagnostics')


def check():
    path = replay.BASE / 'fixture/guarded.obl'
    data = replay.result(path)
    values = data['values']
    evidence = [r['evidence'] for r in data['judgments']]
    replay.require([evidence[i]['collision'] for i in (0, 1)] == [[2, 3], [0, 2]], 'twins')
    replay.require(evidence[4]['tree_change_cost'] == 1, 'derivation')
    replay.require(evidence[5]['colliding_states'] == [0, 3], 'diverging successors')
    q = values['receipt']
    replay.require(q['num_classes'] == 3 and q['is_reversible'], 'quotient')
    for x in range(8):
        y = cube_turn(1, x)
        replay.require((values['hit'][x], values['paid'][x], values['post'][x]) ==
                       (cube_pair(1, x), cube_pair(2, x), cube_pair(2, y)), 'J8 incidence')
    for x, z in product(range(8), repeat=2):
        a, b = (values['write'][k] for k in (x, z))
        c, d = (values['write'][cube_turn(1, k)] for k in (x, z))
        replay.require((a == b and c == d) == (q['class_of'][x] == q['class_of'][z]), 'closure')

    # Two turns return to x. A first-slot record has the right bits in slot 2.
    for x in range(8):
        r = Receiver(0, x, values)
        first = r.offer()
        expected = []
        for slot in range(3):
            offer = first if slot == 0 else r.offer()
            try:
                r.offer()
            except ValueError:
                pass
            else:
                raise AssertionError('overlapping offer')
            before = (r.slot, r.grade, r.reads, list(r.writes), r.pending)
            for field in ('receiver', 'slot', 'before', 'hit', 'paid', 'after', 'value'):
                old = getattr(offer, field)
                altered = replace(offer, **{field: 0 if old is None else old ^ 1})
                replay.require(not r.deliver(altered), field)
            if slot == 2:
                replay.require(replace(first, slot=slot) == offer, 'expected identical payload')
                replay.require(not r.deliver(first), 'stale record')
            replay.require(before == (r.slot, r.grade, r.reads, r.writes, r.pending), 'side effect')
            replay.require(r.deliver(offer) and not r.deliver(offer), 'single consumption')
            if first.hit:
                after = cube_turn(1, x) if slot % 2 == 0 else x
                expected.append((slot, after, cube_pair(2, after)))
        replay.require(r.reads == 3 * (1 + first.hit) and r.writes == expected, 'receiver trace')
    check_delivery_counts(values)
    replay.require(replay.invert(path, data) == 8, 'reversal count')
    print('PASS guarded delivery on 8 starts, 64 closure pairs, 24 slots and 8 reversals')


if __name__ == '__main__':
    check()
