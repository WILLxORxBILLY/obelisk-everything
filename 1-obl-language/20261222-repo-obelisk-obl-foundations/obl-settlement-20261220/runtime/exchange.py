"""A finite exchange witness. All ingress principals are authenticated model inputs."""

from copy import deepcopy
from dataclasses import dataclass, field
from hashlib import sha256
import json
import re


VERSION = "obl-exchange/1"
MAX_HISTORY = 128
MAX_NODES = 12
MAX_SNAPSHOT = 32 * 1024 * 1024
ATOM = re.compile(r"[A-Za-z0-9][A-Za-z0-9_.-]{0,31}\Z")
ALL_FIELDS = {
    "birth": {"op", "id", "ports", "known", "budget"},
    "listen": {"op", "id", "actor", "expect", "peer", "port", "key", "max_price"},
    "grant": {"op", "id", "actor", "expect", "peer", "port", "key", "price"},
    "unlisten": {"op", "id", "actor", "expect", "peer", "port", "key"},
    "activate": {"op", "id", "actor", "expect"},
    "observe": {"op", "id", "actor", "expect", "key", "bit"},
    "revoke": {"op", "id", "actor", "expect", "grant"},
    "migrate": {"op", "id", "actor", "expect", "to"},
}


def canonical(obj):
    return json.dumps(obj, ensure_ascii=True, allow_nan=False, separators=(",", ":"), sort_keys=True).encode("ascii")


def need(test, message):
    if not test:
        raise ValueError(message)


def atom(x):
    return type(x) is str and ATOM.fullmatch(x) is not None


def integer(x, lower, upper):
    return type(x) is int and lower <= x <= upper


def seal(raw):
    # The caller must hold this independently of the snapshot being restored.
    return sha256(VERSION.encode("ascii") + b"\x00" + raw).hexdigest()


def unique_object(pairs):
    obj = {}
    for key, value in pairs:
        need(key not in obj, "duplicate key")
        obj[key] = value
    return obj


def unexpected_constant(value):
    raise ValueError("invalid JSON numeric constant")


@dataclass
class Node:
    owner: str
    station: str
    ports: tuple[str, ...]
    support: tuple[int, ...]
    budget: int
    revision: int = 0
    active: bool = False
    listen: dict = field(default_factory=dict)


@dataclass
class Grant:
    key: int
    price: int
    sender: str
    receiver: str
    port: str
    revoked: bool = False


class Exchange:
    """One ordered ingress lane with bounded, synchronous autonomous waves."""

    def __init__(self, namespace, keys, stations):
        need(atom(namespace) and integer(keys, 1, 4), "invalid world")
        need(type(stations) is dict and 1 <= len(stations) <= MAX_NODES, "invalid roster")
        for owner, places in stations.items():
            need(atom(owner) and type(places) is list and 1 <= len(places) <= 4, "invalid owner/stations")
            need(all(atom(x) for x in places) and len(set(places)) == len(places), "invalid station")
        self.genesis = {
            "namespace": namespace, "keys": keys,
            "stations": {owner: sorted(places) for owner, places in stations.items()},
        }
        self.nodes: dict[str, Node] = {}
        self.grants: dict[str, Grant] = {}
        self.journal: list[dict] = []
        self.accepted: dict = {}
        self.events: list[dict] = []

    def identity(self, owner, request_id):
        # Atoms exclude '/', so this is an injective encoding of the birth tuple.
        return f"{self.genesis['namespace']}/{owner}/{request_id}"

    def _is_address(self, address):
        if type(address) is not str or len(address) > 98:
            return False
        parts = address.split("/")
        return len(parts) == 3 and parts[0] == self.genesis["namespace"] and all(atom(p) for p in parts)

    def _station_authorized(self, principal, station):
        return (
            atom(principal) and atom(station)
            and station in self.genesis["stations"].get(principal, [])
        )

    def _owns_here(self, principal, station, actor):
        node = self.nodes.get(actor) if type(actor) is str else None
        return node is not None and (node.owner, node.station) == (principal, station)

    def dispatch(self, principal, station, command):
        """Accept one authenticated external event, then complete all triggered waves."""
        if not self._station_authorized(principal, station):
            return {"status": "denied"}
        if type(command) is not dict or type(command.get("op")) is not str:
            return {"status": "invalid"}
        op = command["op"]
        if op not in ALL_FIELDS or set(command) != ALL_FIELDS[op] or not atom(command.get("id")):
            return {"status": "invalid"}
        if op != "birth" and not self._owns_here(principal, station, command["actor"]):
            return {"status": "denied"}
        if not self._valid(op, command):
            return {"status": "invalid"}
        slot = (principal, command["id"])
        signature = canonical(command)
        if slot in self.accepted:
            was, receipt = self.accepted[slot]
            return deepcopy(receipt) if was == signature else {"status": "request-conflict"}
        if len(self.journal) >= MAX_HISTORY:
            return {"status": "exhausted"}
        # A single ordered caller may observe either whole published state, never a half-wave.
        trial = deepcopy(self)
        receipt = trial._external(principal, station, deepcopy(command))
        trial.accepted[slot] = (signature, deepcopy(receipt))
        self.__dict__ = trial.__dict__
        return receipt

    def _valid(self, op, c):
        keys = self.genesis["keys"]
        if op == "birth":
            ports, known = c["ports"], c["known"]
            return (
                type(ports) is list and 2 <= len(ports) <= 8
                and all(atom(p) for p in ports) and ports == sorted(set(ports))
                and type(known) is list and len(known) == keys
                and all(b is None or integer(b, 0, 1) for b in known)
                and integer(c["budget"], 0, 64)
            )
        if not integer(c["expect"], 0, MAX_HISTORY * MAX_NODES * 16):
            return False
        if op in {"listen", "unlisten", "grant"}:
            has_price = op != "unlisten"
            costfield = "max_price" if op == "listen" else "price"
            return (
                self._is_address(c["peer"]) and c["peer"] != c["actor"] and atom(c["port"])
                and integer(c["key"], 0, keys - 1)
                and (not has_price or integer(c[costfield], 0, 64))
            )
        if op == "observe":
            return integer(c["key"], 0, keys - 1) and integer(c["bit"], 0, 1)
        if op == "migrate":
            return atom(c["to"])
        if op == "revoke":
            return atom(c["grant"])
        return True

    def _external(self, owner, station, c):
        step = len(self.journal) + 1
        actor = self.identity(owner, c["id"]) if c["op"] == "birth" else c["actor"]
        receipt = self._update(owner, station, actor, c)
        record = {"parent": step - 1, "ingress": [owner, station], "command": c, "receipt": receipt}
        self.journal.append(record)
        if receipt["status"] == "ok":
            self._settle(step)
        return deepcopy(receipt)

    def _update(self, owner, station, actor, c):
        op = c["op"]
        if op == "birth":
            if len(self.nodes) == MAX_NODES:
                return {"status": "exhausted"}
            known = c["known"]
            worlds = tuple(
                w for w in range(1 << self.genesis["keys"])
                if all(b is None or ((w >> k) & 1) == b for k, b in enumerate(known))
            )
            self.nodes[actor] = Node(owner, station, tuple(c["ports"]), worlds, c["budget"])
            return {"status": "ok", "actor": actor, "revision": 0}
        local = self.nodes[actor]
        if local.revision != c["expect"]:
            return {"status": "stale"}
        if op in {"listen", "unlisten", "grant"}:
            if c["port"] not in local.ports:
                return {"status": "no-contact"}
            scope = (c["peer"], c["port"], c["key"])
            if op == "listen":
                local.listen[scope] = c["max_price"]
            elif op == "unlisten":
                if scope not in local.listen:
                    return {"status": "denied"}
                del local.listen[scope]
            else:
                grant = Grant(c["key"], c["price"], actor, c["peer"], c["port"])
                self.grants[self.identity(owner, c["id"])] = grant
        elif op == "activate":
            if local.active:
                return {"status": "already-active"}
            local.active = True
        elif op == "observe":
            observed = self._restrict(local.support, c["key"], c["bit"])
            if not observed:
                return {"status": "contradiction"}
            local.support = observed
        elif op == "revoke":
            name = self.identity(owner, c["grant"])
            grant = self.grants.get(name)
            if grant is None or grant.sender != actor or grant.revoked:
                return {"status": "denied"}
            grant.revoked = True
        elif op == "migrate":
            if c["to"] not in self.genesis["stations"][owner] or c["to"] == station:
                return {"status": "denied"}
            local.station = c["to"]
        local.revision += 1
        return {"status": "ok", "actor": actor, "revision": local.revision}

    @staticmethod
    def _restrict(worlds, key, bit):
        return tuple(w for w in worlds if ((w >> key) & 1) == bit)

    def _candidates(self, receiver):
        target = self.nodes[receiver]
        if not target.active:
            return []
        candidates = []
        for name, g in sorted(self.grants.items()):
            if g.revoked or g.receiver != receiver:
                continue
            source = self.nodes[g.sender]
            scope = (g.sender, g.port, g.key)
            if g.port not in source.ports or g.port not in target.ports:
                continue
            if g.price > min(target.budget, target.listen.get(scope, -1)):
                continue
            # A1 discloses readiness after both sides authorize this exact scope.
            possible = {((w >> g.key) & 1) for w in source.support}
            if len(possible) != 1:
                continue
            # A2 ranks the possible replies on the receiver's record before seeing the answer.
            sizes = tuple(len(self._restrict(target.support, g.key, b)) for b in (0, 1))
            candidates.append({
                "grant": name, "source": g.sender, "port": g.port, "key": g.key,
                "price": g.price, "split": list(sizes),
            })
        return candidates

    @staticmethod
    def _decide(candidates):
        improving = [item for item in candidates if all(item["split"])]
        if not improving:
            return {
                "status": "no-progress" if candidates else "no-offer",
                "ready": [item["grant"] for item in candidates],
            }
        rank = lambda c: (max(c["split"]), c["price"])
        score = min(map(rank, improving))
        best = [item["grant"] for item in improving if rank(item) == score]
        return {
            "status": "selected" if len(best) == 1 else "tie",
            "grants": best,
            "rank": list(score),
        }

    def _settle(self, parent):
        # The potential counts removable worlds, summed across all independently owned nodes.
        initial = sum(len(n.support) - 1 for n in self.nodes.values())
        for wave in range(1, initial + 2):
            cut = {
                "trigger": parent, "wave": wave, "forecast": [], "transfers": [],
            }
            selected = {}
            uses = {}
            for actor in sorted(self.nodes):
                candidates = self._candidates(actor)
                decision = self._decide(candidates)
                if self.nodes[actor].active:
                    cut["forecast"].append([actor, candidates, decision])
                if decision["status"] == "selected":
                    name = decision["grants"][0]
                    grant = self.grants[name]
                    selected[name] = grant
                    for resource in (("actor", actor), ("actor", grant.sender), ("port", grant.port)):
                        uses.setdefault(resource, []).append(name)
            conflicts = {name for ids in uses.values() if len(ids) > 1 for name in ids}
            cut["conflicts"] = sorted(conflicts)
            changes = []
            for name, grant in sorted(selected.items()):
                if name in conflicts:
                    continue
                source, target = self.nodes[grant.sender], self.nodes[grant.receiver]
                # The only reply read in A2's wake is the chosen one on the common pre-cut.
                bit = (source.support[0] >> grant.key) & 1
                remaining = self._restrict(target.support, grant.key, bit)
                assert 0 < len(remaining) < len(target.support)
                cut["transfers"].append({
                    "grant": name, "source": grant.sender, "target": grant.receiver,
                    "key": grant.key, "answer": bit, "charged": grant.price,
                    "parents": [source.revision, target.revision],
                    "next": target.revision + 1,
                    "support_sizes": [len(target.support), len(remaining)],
                })
                changes.append((target, remaining, grant.price))
            self.events.append(cut)
            if not changes:
                return
            for node, remaining, price in changes:
                node.support = remaining
                node.budget -= price
                node.revision += 1
        raise AssertionError("finite-progress bound violated")

    def view(self, principal, station, actor):
        if not (self._station_authorized(principal, station) and self._owns_here(principal, station, actor)):
            return {"status": "denied"}
        local = self.nodes[actor]
        candidates = self._candidates(actor)
        return {
            "status": "ok", "actor": actor, "revision": local.revision,
            "support": list(local.support), "budget": local.budget, "active": local.active,
            "offers": candidates, "decision": self._decide(candidates),
            "deliveries": [
                {k: t[k] for k in ("grant", "source", "target", "key", "answer", "charged")}
                for cut in self.events for t in cut["transfers"]
                if actor in (t["source"], t["target"])
            ],
        }

    def snapshot(self):
        # Host-only. Contains trusted ingress and private values. An actor view is separate.
        data = {
            "version": VERSION, "genesis": self.genesis, "journal": self.journal,
            "events": self.events,
            "nodes": {
                name: {
                    "owner": n.owner, "station": n.station, "ports": list(n.ports),
                    "support": list(n.support), "budget": n.budget, "revision": n.revision,
                    "active": n.active, "listen": [[*scope, price] for scope, price in sorted(n.listen.items())],
                }
                for name, n in self.nodes.items()
            },
            "grants": {name: dict(vars(g)) for name, g in self.grants.items()},
        }
        return canonical(data)

    @classmethod
    def restore(cls, raw, trusted_seal):
        need(type(raw) is bytes and len(raw) <= MAX_SNAPSHOT, "invalid snapshot size")
        need(type(trusted_seal) is str and trusted_seal == seal(raw), "seal mismatch")
        try:
            doc = json.loads(raw, object_pairs_hook=unique_object, parse_constant=unexpected_constant)
            need(type(doc) is dict and doc.get("version") == VERSION, "snapshot version")
            genesis = doc["genesis"]
            machine = cls(genesis["namespace"], genesis["keys"], genesis["stations"])
            journal = doc["journal"]
            need(type(journal) is list and len(journal) <= MAX_HISTORY, "invalid journal")
            for entry in journal:
                machine.dispatch(*entry["ingress"], entry["command"])
            need(machine.snapshot() == raw, "snapshot diverges from replay")
        except (KeyError, TypeError, IndexError, OverflowError, RecursionError) as e:
            raise ValueError("malformed snapshot") from e
        return machine
