"""Deterministic end-to-end controls and a separate small-state policy oracle."""

from collections import Counter
from itertools import product
import json

from exchange import Exchange, Grant, Node, canonical, seal


class Lab:
    def __init__(self, keys=2):
        self.engine = Exchange("demo", keys, {
            "a": ["east", "west"], "b": ["east", "west"],
            "c": ["east", "west"], "d": ["east", "west"], "e": ["east"],
        })
        self.actors = {}
        self.index = 0

    def launch(self, who, known, ports=("p", "q"), budget=2, name="create"):
        self.index += 1
        receipt = self.engine.dispatch(who, "east", {
            "op": "birth", "id": name, "ports": sorted(ports), "known": known, "budget": budget,
        })
        assert receipt["status"] == "ok", receipt
        self.actors[who] = receipt["actor"]
        return receipt["actor"]

    def station(self, who):
        return self.engine.nodes[self.actors[who]].station

    def view(self, who):
        return self.engine.view(who, self.station(who), self.actors[who])

    def command(self, who, op, receipt="ok", name=None, station=None, **fields):
        self.index += 1
        command = {
            "op": op, "id": name or f"r{self.index}", "actor": self.actors[who],
            "expect": self.view(who)["revision"], **fields,
        }
        output = self.engine.dispatch(who, station or self.station(who), command)
        assert output["status"] == receipt, (output, command)
        return command, output

    def connect(self, source, target, key=0, price=1, port="p", name=None):
        self.command(target, "listen", peer=self.actors[source], port=port, key=key, max_price=price)
        self.command(source, "grant", peer=self.actors[target], port=port, key=key, price=price, name=name)


def deliveries(engine, trigger):
    return [t for cut in engine.events if cut["trigger"] == trigger for t in cut["transfers"]]


def rejected_restore(raw, anchor, message):
    try:
        Exchange.restore(raw, anchor)
    except ValueError as error:
        assert message in str(error), str(error)
    else:
        raise AssertionError("invalid snapshot restored")


def relay():
    lab = Lab()
    alpha = lab.launch("a", [1, None])
    beta = lab.launch("b", [None, 0])
    gamma = lab.launch("c", [None, None])
    lab.connect("a", "b", name="offer")
    lab.connect("b", "c", name="relay")
    lab.command("c", "activate")
    assert lab.view("c")["decision"]["status"] == "no-offer"
    lab.command("b", "activate")
    eid = len(lab.engine.journal)
    cuts = [event for event in lab.engine.events if event["trigger"] == eid]
    assert [[(t["source"], t["target"]) for t in cut["transfers"]] for cut in cuts] == [
        [(alpha, beta)], [(beta, gamma)], []
    ]
    heard, relayed = deliveries(lab.engine, eid)
    assert heard["next"] == relayed["parents"][0]
    assert [heard["answer"], relayed["answer"]] == [1, 1]
    assert [heard["support_sizes"], relayed["support_sizes"]] == [[2, 1], [4, 2]]
    assert lab.view("b")["budget"] == lab.view("c")["budget"] == 1
    assert lab.view("c")["support"] == [1, 3]

    # Old A-to-B offer is still ready, but it is now informationally irrelevant.
    assert lab.view("b")["decision"]["status"] == "no-progress"
    assert lab.view("b")["offers"][0]["split"] == [0, 1]
    before = lab.view("b")
    observed, obs_receipt = lab.command("b", "observe", key=0, bit=1, name="new-witness")
    after = lab.view("b")
    assert after["support"] == before["support"] and after["revision"] == before["revision"] + 1
    assert after["budget"] == before["budget"] and after["deliveries"] == before["deliveries"]
    assert deliveries(lab.engine, len(lab.engine.journal)) == []
    unchanged = lab.engine.snapshot()
    assert lab.engine.dispatch("b", "east", observed) == obs_receipt
    assert lab.engine.dispatch("b", "east", {**observed, "bit": 0}) == {"status": "request-conflict"}
    assert lab.engine.snapshot() == unchanged

    # Equal mathematical states still belong to distinct birth occurrences.
    lab.launch("d", [1, 0])
    assert lab.view("d")["support"] == lab.view("b")["support"] == [1]
    assert lab.actors["d"] != beta
    lab.command("b", "observe", key=0, bit=0, receipt="contradiction")
    assert lab.view("b")["support"] == [1]

    lab.command("b", "migrate", to="west")
    assert lab.actors["b"] == beta and lab.view("b")["support"] == [1]
    assert lab.engine.dispatch("b", "east", observed) == {"status": "denied"}
    assert lab.engine.view("b", "east", beta) == {"status": "denied"}
    assert lab.engine.dispatch("b", "west", observed) == obs_receipt
    lab.command("b", "observe", key=1, bit=0, expect=0, receipt="stale")

    lab.command("a", "revoke", grant="offer")
    lab.command("b", "revoke", grant="relay")
    raw = lab.engine.snapshot()
    anchor = seal(raw)
    restored = Exchange.restore(raw, anchor)
    assert restored.snapshot() == raw
    assert restored.view("b", "west", beta) == lab.view("b")
    assert restored.view("c", "east", gamma)["offers"] == []
    assert restored.dispatch("b", "west", observed) == obs_receipt
    assert restored.snapshot() == raw
    assert restored.dispatch("b", "east", observed) == {"status": "denied"}

    next_cmd = {
        "op": "observe", "id": "after-restore", "actor": beta,
        "expect": lab.view("b")["revision"], "key": 0, "bit": 1,
    }
    assert restored.dispatch("b", "west", next_cmd) == lab.engine.dispatch("b", "west", next_cmd)
    assert restored.snapshot() == lab.engine.snapshot()
    rejected_restore(lab.engine.snapshot(), anchor, "seal mismatch")

    # A deliberately stale materialized state, even with a fresh seal, fails recomputation.
    damaged = json.loads(raw)
    damaged["grants"][lab.engine.identity("b", "relay")]["revoked"] = False
    alternate = canonical(damaged)
    rejected_restore(alternate, anchor, "seal mismatch")
    rejected_restore(alternate, seal(alternate), "diverges from replay")

    # Bounded decoding and canonical normalization are also independently enforced.
    wrong_encoding = raw + b"\n"
    rejected_restore(wrong_encoding, seal(wrong_encoding), "diverges from replay")
    duplicate = b'{"version":"obl-exchange/1",' + raw[1:]
    rejected_restore(duplicate, seal(duplicate), "duplicate key")
    assert Exchange.restore(raw, anchor).snapshot() == raw
    return {
        "stable_identity": beta, "relay": [heard, relayed], "snapshot_seal": anchor,
        "snapshot_bytes": len(raw), "restored_active_grants": 0,
        "continuation_byte_agreement": True, "stale_and_tampered_refused": True,
    }


def tie_and_privacy(first_bit):
    lab = Lab()
    alpha = lab.launch("a", [first_bit, None])
    bravo = lab.launch("b", [None, 0])
    receiver = lab.launch("c", [None, None])
    watcher = lab.launch("e", [None, None])
    lab.connect("a", "c", 0, name="aa")
    lab.connect("b", "c", 1, name="bb")
    lab.command("c", "activate")
    pred = lab.view("c")
    assert pred["decision"]["status"] == "tie"
    assert [x["split"] for x in pred["offers"]] == [[2, 2], [2, 2]]
    assert len(pred["deliveries"]) == 0 and pred["budget"] == 2
    assert all("answer" not in d for d in pred["offers"])

    # Viewer membership and a real sender name supply no authority on the other owner's actor.
    before = lab.engine.snapshot()
    assert lab.engine.view("e", "east", receiver) == {"status": "denied"}
    assert lab.engine.view("e", "east", alpha) == {"status": "denied"}
    for op, extra in [
        ("grant", {"peer": receiver, "port": "p", "key": 0, "price": 0}),
        ("migrate", {"to": "west"}), ("revoke", {"grant": "aa"}),
    ]:
        attack = {"op": op, "id": "foreign", "actor": alpha, "expect": 1, **extra}
        assert lab.engine.dispatch("e", "east", attack) == {"status": "denied"}
    assert lab.engine.snapshot() == before

    # Guessing a known occurrence address cannot install the other owner's grant.
    lab.command("e", "listen", peer=alpha, port="p", key=0, max_price=64)
    lab.command("e", "activate")
    assert lab.view("e")["offers"] == [] and lab.view("e")["deliveries"] == []
    assert watcher == lab.actors["e"]

    # One owner's revocation changes availability before the pending tie can resolve.
    lab.command("a", "revoke", grant="aa")
    active = deliveries(lab.engine, len(lab.engine.journal))
    assert [t["source"] for t in active] == [bravo]
    assert [t["answer"] for t in active] == [0]
    assert lab.view("c")["support"] == [0, 1]
    return pred


def contact_and_scope():
    lab = Lab()
    lab.launch("a", [1, None], ("p", "q"))
    lab.launch("b", [None, None], ("q", "s"))
    lab.command("a", "grant", peer=lab.actors["b"], port="p", key=0, price=1)
    lab.command("b", "listen", peer=lab.actors["a"], port="p", key=0, max_price=1, receipt="no-contact")
    lab.command("b", "activate")
    assert lab.view("b")["offers"] == []
    lab.command("a", "grant", peer=lab.actors["b"], port="q", key=0, price=2)
    lab.command("b", "listen", peer=lab.actors["a"], port="q", key=1, max_price=64)
    assert lab.view("b")["offers"] == []
    lab.command("b", "listen", peer=lab.actors["a"], port="q", key=0, max_price=1)
    assert lab.view("b")["offers"] == []
    lab.command("b", "unlisten", peer=lab.actors["a"], port="q", key=0)
    lab.command("b", "observe", key=1, bit=0)
    assert lab.view("b")["support"] == [0, 1] and lab.view("b")["deliveries"] == []


def migrated_grant():
    lab = Lab()
    alpha = lab.launch("a", [None, None])
    beta = lab.launch("b", [None, None])
    lab.connect("a", "b", name="paired-grant")
    lab.command("b", "activate")
    lab.command("a", "migrate", to="west")
    assert lab.view("b")["offers"] == []
    lab.command("a", "observe", station="east", bit=1, key=0, receipt="denied")
    assert lab.engine.view("a", "east", alpha) == {"status": "denied"}
    before = lab.engine.snapshot()
    lab.engine = Exchange.restore(before, seal(before))
    lab.command("a", "observe", bit=1, key=0)
    actual = deliveries(lab.engine, len(lab.engine.journal))
    assert [(t["source"], t["target"], t["answer"]) for t in actual] == [(alpha, beta, 1)]
    after = lab.engine.snapshot()
    stale_grant = {
        "op": "grant", "id": "obsolete", "actor": alpha, "expect": lab.view("a")["revision"],
        "peer": beta, "port": "p", "key": 1, "price": 0,
    }
    assert lab.engine.dispatch("a", "east", stale_grant) == {"status": "denied"}
    assert lab.engine.snapshot() == after
    return True


def conflict():
    lab = Lab()
    lab.launch("a", [None, None])
    lab.launch("b", [None, 0])
    lab.launch("c", [None, None])
    lab.launch("d", [None, None])
    lab.connect("a", "b", name="bridge")
    lab.connect("a", "c", name="left")
    for who in ("b", "c", "d"):
        lab.command(who, "activate")
    lab.command("a", "observe", bit=1, key=0)
    cut = lab.engine.events[-1]
    assert len(cut["conflicts"]) == 2 and not cut["transfers"]
    assert lab.view("b")["support"] == [0, 1] and lab.view("c")["support"] == [0, 1, 2, 3]
    lab.connect("b", "d", key=1, port="q", name="right")
    cut = lab.engine.events[-1]
    assert len(cut["conflicts"]) == 3 and not cut["transfers"]
    assert all(lab.view(who)["budget"] == 2 for who in "bcd")
    lab.command("a", "revoke", grant="bridge")
    cut = next(x for x in lab.engine.events if x["trigger"] == len(lab.engine.journal))
    assert cut["conflicts"] == []
    assert [t["target"] for t in cut["transfers"]] == [lab.actors["c"], lab.actors["d"]]
    assert [lab.view(who)["budget"] for who in "bcd"] == [2, 1, 1]
    return {
        "conflicts_refuse_entire_resource_group": True,
        "independent_transfers_in_one_pre_cut": len(cut["transfers"]),
        "remaining_supports": {who: lab.view(who)["support"] for who in "bcd"},
    }


def oracle():
    # Independent representation of the two keys by fixed Boolean sets over four worlds.
    universes = ({1, 3}, {2, 3})
    domains = [tuple(x for x in range(4) if word & (1 << x)) for word in range(1, 16)]
    machine = Exchange("check", 2, {"a": ["x"], "b": ["x"], "c": ["x"]})
    before = Counter()
    count = 0
    for alpha, bravo, target, budget in product(domains, domains, domains, range(2)):
        machine.nodes = {
            "a": Node("a", "x", ("p", "q"), alpha, 1),
            "b": Node("b", "x", ("p", "q"), bravo, 1),
            "c": Node("c", "x", ("p", "q"), target, budget, active=True),
        }
        for k0, k1, p0, p1 in product(range(2), repeat=4):
            t = machine.nodes["c"]
            t.listen = {("a", "p", k0): 1, ("b", "p", k1): 1}
            machine.grants = {
                "g0": Grant(k0, p0, "a", "c", "p"),
                "g1": Grant(k1, p1, "b", "c", "p"),
            }
            scores, ready = {}, set()
            for name, s, k, price in [("g0", set(alpha), k0, p0), ("g1", set(bravo), k1, p1)]:
                ones = universes[k]
                source_is_known = s <= ones or not s.intersection(ones)
                if price > t.budget or not source_is_known:
                    continue
                ready.add(name)
                ones_count = len(set(target).intersection(ones))
                if ones_count in (0, len(target)):
                    continue
                # For two-bit prices, this scalar orders the same pairs as the contract.
                scores[name] = 2 * max(ones_count, len(target) - ones_count) + price
            predicted = machine._candidates("c")
            assert set(c["grant"] for c in predicted) == ready
            actual = machine._decide(predicted)
            if scores:
                best = {name for name in scores if scores[name] == min(scores.values())}
                assert set(actual["grants"]) == best
                expected = "selected" if len(best) == 1 else "tie"
                if len(best) == 1:
                    chosen = machine.grants[next(iter(best))]
                    source = machine.nodes[chosen.sender].support
                    bit = len(set(source) & universes[chosen.key]) == len(source)
                    after = set(target) & (universes[chosen.key] if bit else set(range(4)) - universes[chosen.key])
                    assert after and after < set(target)
            else:
                expected = "no-progress" if ready else "no-offer"
            assert actual["status"] == expected
            before[expected] += 1
            count += 1
    return {"cases": count, "outcomes": dict(before)}


def main():
    assert tie_and_privacy(0) == tie_and_privacy(1)
    contact_and_scope()
    report = {
        "oracle": oracle(), "relay_restore": relay(), "resource_conflict": conflict(),
        "withheld_reply_changes_neither_offer_score_nor_tie": True,
        "unauthorized_observation_and_effects_refused": True,
        "contact_key_acceptance_and_price_scope_checked": True,
        "grant_follows_the_same_identity_through_restore_and_migration": migrated_grant(),
    }
    print(canonical(report).decode("ascii"))


if __name__ == "__main__":
    main()
