"""Value-semantic containers, boundary coercion, bitmap token sets, and COW snapshots.

Distills four value-semantics mechanisms into zero-dependency Python + NumPy primitives:

1. Boundary coercion (`isair/JSONHelper` `<--` + `valsem` + Canon Measurement section 5.2):
   `coerce_field` validates untrusted inputs once at the edge. Missing or null fields return
   explicit `Validity` (`Valid`, `Underspecified`, `Absent`) or preserve a typed non-optional
   default rather than silently coercing `None`/`NaN` into `0.0`.

2. Bitmap token sets (`PersistentSet` + `UDTopia` anti-stringly-typed handles):
   `TokenBitset` represents any subset of `OntologyIndices` as an immutable arbitrary-precision
   Python `int` bitmask with O(1) copy, equality, union, intersection, and popcount.

3. Canonical content-hashed Copy-on-Write snapshots (`immer` + `valsem`):
   `OntologySnapshot` freezes NumPy backing arrays (`writeable = False`) and computes a
   canonical `blake2b` content digest. Equal states share one interned instance (`s1 is s2`),
   and branching lookahead trees share unchanged prototype buffers in O(1).

4. Pure unidirectional observation transitions (`lager` reducer model):
   `step_snapshot(snapshot, port, phase, zeta, y)` is a pure function returning
   `(next_snapshot, receipt)` without mutating prior history, giving free time-travel/replay.
"""
from __future__ import annotations

from dataclasses import dataclass
import hashlib
import math
import threading
from typing import Callable, Dict, Generic, Iterable, Iterator, List, Mapping, Optional, Tuple, TypeVar
import weakref

import numpy as np

from engine.coherent_bridge.finite_mixture import gaussian_logpdf, logsumexp
from engine.coherent_bridge.obelisk_system import from_quadratures, real_rep, to_quadratures
from engine.coherent_bridge.quantum_ontology import (
    LowRankCoherentMixture,
    OntologyDictionary,
    OntologyIndices,
    entropy_chain_decomposition,
    low_rank_tap_factor,
)
from engine.coherent_bridge.referential_continuation import measured_coupling, physical_homodyne

V = TypeVar("V")
VALIDITIES = ("Valid", "Underspecified", "Absent")


@dataclass(frozen=True)
class CoercedValue(Generic[V]):
    """Immutable boundary-coerced value carrying Canon reading validity."""

    validity: str
    value: Optional[V]
    used_default: bool = False
    reason: str = ""

    def __post_init__(self) -> None:
        if self.validity not in VALIDITIES:
            raise ValueError(f"validity must be one of {VALIDITIES}, got {self.validity!r}")


def _is_nullish(raw: object) -> bool:
    if raw is None:
        return True
    if isinstance(raw, float) and not math.isfinite(raw):
        return True
    if isinstance(raw, str) and not raw.strip():
        return True
    return False


def coerce_field(
    record: Optional[Mapping[str, object]],
    key: str,
    converter: Callable[[object], V],
    *,
    axiom_present: bool = True,
    default: Optional[V] = None,
) -> CoercedValue[V]:
    """Coerce `record[key]` once at the boundary (`JSONHelper` `<--` + Canon validity).

    - If `axiom_present` is False -> `Absent` (no space without reference A).
    - If `record` is None, `key` is missing/null/NaN, or `converter` rejects the input:
      returns `Valid` with `used_default=True` when a non-None `default` was supplied,
      or `Underspecified` with `value=None` when optional (`default=None`).
    - Rejects mutable containers (`list`, `dict`, `set`) unless `converter` explicitly freezes them.
    """
    if not axiom_present:
        return CoercedValue("Absent", None, used_default=False, reason="missing operative reference A")
    if record is None or key not in record or _is_nullish(record[key]):
        if default is not None:
            return CoercedValue("Valid", default, used_default=True, reason=f"missing {key!r}; kept default")
        return CoercedValue("Underspecified", None, used_default=False, reason=f"missing or null {key!r}")
    raw = record[key]
    try:
        converted = converter(raw)
    except (TypeError, ValueError) as exc:
        if default is not None:
            return CoercedValue("Valid", default, used_default=True, reason=f"invalid {key!r} ({exc}); kept default")
        return CoercedValue("Underspecified", None, used_default=False, reason=f"invalid {key!r}: {exc}")
    if isinstance(converted, (list, dict, set)):
        raise TypeError(
            f"coerce_field converter for {key!r} returned mutable {type(converted).__name__}; "
            "convert to an immutable tuple or OntologyDictionary at the boundary"
        )
    if isinstance(converted, float) and not math.isfinite(converted):
        if default is not None:
            return CoercedValue("Valid", default, used_default=True, reason=f"non-finite {key!r}; kept default")
        return CoercedValue("Underspecified", None, used_default=False, reason=f"non-finite {key!r}")
    return CoercedValue("Valid", converted, used_default=False, reason="")


@dataclass(frozen=True)
class TokenBitset:
    """Persistent immutable bitmap set over `OntologyIndices` tokens (`O(1)` copy & bitwise ops)."""

    indices: OntologyIndices
    mask: int

    def __post_init__(self) -> None:
        max_mask = (1 << len(self.indices)) - 1
        if self.mask < 0 or self.mask > max_mask:
            raise ValueError("TokenBitset mask exceeds OntologyIndices capacity")

    @classmethod
    def empty(cls, indices: OntologyIndices) -> "TokenBitset":
        return cls(indices, 0)

    @classmethod
    def all_tokens(cls, indices: OntologyIndices) -> "TokenBitset":
        return cls(indices, (1 << len(indices)) - 1)

    @classmethod
    def from_keys(cls, indices: OntologyIndices, keys: Iterable[str]) -> "TokenBitset":
        m = 0
        for k in keys:
            m |= 1 << indices.require_token(k)
        return cls(indices, m)

    @classmethod
    def from_threshold(cls, dictionary: OntologyDictionary, min_value: float) -> "TokenBitset":
        arr = np.asarray(dictionary.values_array, dtype=float)
        m = 0
        for tok in np.flatnonzero(arr >= float(min_value)):
            m |= 1 << int(tok)
        return cls(dictionary.indices, m)

    def _check_same(self, other: "TokenBitset") -> None:
        if self.indices is not other.indices:
            raise KeyError("TokenBitset operations require shared OntologyIndices")

    def __len__(self) -> int:
        return self.mask.bit_count()

    def __contains__(self, key_or_tok: int | str) -> bool:
        tok = self.indices.require_token(key_or_tok) if isinstance(key_or_tok, str) else int(key_or_tok)
        if tok < 0 or tok >= len(self.indices):
            return False
        return bool((self.mask >> tok) & 1)

    def __or__(self, other: "TokenBitset") -> "TokenBitset":
        self._check_same(other)
        return TokenBitset(self.indices, self.mask | other.mask)

    def __and__(self, other: "TokenBitset") -> "TokenBitset":
        self._check_same(other)
        return TokenBitset(self.indices, self.mask & other.mask)

    def __sub__(self, other: "TokenBitset") -> "TokenBitset":
        self._check_same(other)
        return TokenBitset(self.indices, self.mask & ~other.mask)

    def insert_token(self, token: int) -> "TokenBitset":
        tok = int(token)
        if tok < 0 or tok >= len(self.indices):
            raise IndexError(f"token {tok} out of range")
        return TokenBitset(self.indices, self.mask | (1 << tok))

    def tokens(self) -> Tuple[int, ...]:
        out: List[int] = []
        m = self.mask
        while m:
            lsb = m & -m
            out.append(lsb.bit_length() - 1)
            m ^= lsb
        return tuple(out)

    def keys(self) -> Iterator[str]:
        for t in self.tokens():
            yield self.indices.token_key(t)


def _freeze_array(arr: np.ndarray, *, copy_if_writeable: bool = True) -> np.ndarray:
    a = np.asarray(arr)
    if not a.flags.writeable:
        return a
    out = a.copy() if copy_if_writeable else a
    out.setflags(write=False)
    return out


def _quantized_bytes(arr: np.ndarray, decimals: int = 12) -> bytes:
    rounded = np.round(arr, decimals=decimals)
    # Normalize -0.0 to +0.0 so mathematically equal arrays hash identically (`valsem` rule).
    if np.iscomplexobj(rounded):
        re = np.where(rounded.real == 0.0, 0.0, rounded.real)
        im = np.where(rounded.imag == 0.0, 0.0, rounded.imag)
        normed = re + 1j * im
    else:
        normed = np.where(rounded == 0.0, 0.0, rounded)
    return np.ascontiguousarray(normed).tobytes()


_INTERN_POOL: "weakref.WeakValueDictionary[str, OntologySnapshot]" = weakref.WeakValueDictionary()


class OntologySnapshot:
    """Immutable, content-hashed, Copy-on-Write value state for `LowRankCoherentMixture`."""

    __slots__ = ("indices", "frame", "mu", "weights", "p_cl", "digest", "__weakref__")

    def __init__(
        self,
        indices: OntologyIndices,
        frame: np.ndarray,
        mu: Tuple[np.ndarray, ...],
        weights: np.ndarray,
        p_cl: Tuple[np.ndarray, ...],
        *,
        _precomputed_digest: Optional[str] = None,
    ) -> None:
        self.indices = indices
        self.frame = _freeze_array(frame)
        self.mu = mu if (isinstance(mu, tuple) and all(not m.flags.writeable for m in mu)) else tuple(_freeze_array(m) for m in mu)
        self.weights = _freeze_array(weights)
        self.p_cl = p_cl if (isinstance(p_cl, tuple) and all(not p.flags.writeable for p in p_cl)) else tuple(_freeze_array(p) for p in p_cl)
        if _precomputed_digest is not None:
            self.digest = _precomputed_digest
        else:
            h = hashlib.blake2b(digest_size=20)
            for k in indices:
                p = indices.parent_of(k) or ""
                h.update(f"{k}/{p};".encode("utf-8"))
            h.update(_quantized_bytes(self.frame))
            h.update(_quantized_bytes(self.weights))
            for m_k, p_k in zip(self.mu, self.p_cl):
                h.update(_quantized_bytes(m_k))
                h.update(_quantized_bytes(p_k))
            self.digest = h.hexdigest()

    @classmethod
    def from_mixture(cls, mixture: LowRankCoherentMixture, *, intern: bool = True) -> "OntologySnapshot":
        snap = cls(
            indices=mixture.indices,
            frame=mixture.frame,
            mu=tuple(mixture.mu),
            weights=mixture.weights,
            p_cl=tuple(mixture.p_cl),
        )
        return intern_snapshot(snap) if intern else snap

    def to_mutable_mixture(self) -> LowRankCoherentMixture:
        return LowRankCoherentMixture(
            indices=self.indices,
            frame=self.frame.copy(),
            mu=[m.copy() for m in self.mu],
            weights_dict=OntologyDictionary(self.indices, self.weights.copy()),
            p_cl=[p.copy() for p in self.p_cl],
        )

    def weights_dictionary(self) -> OntologyDictionary:
        return OntologyDictionary(self.indices, self.weights)

    def active_bitset(self, min_weight: float = 0.04) -> TokenBitset:
        m = 0
        for tok in np.flatnonzero(self.weights >= float(min_weight)):
            m |= 1 << int(tok)
        return TokenBitset(self.indices, m)

    @property
    def rank(self) -> int:
        return int(self.frame.shape[1])

    def __hash__(self) -> int:
        return hash(self.digest)

    def __eq__(self, other: object) -> bool:
        if self is other:
            return True
        if not isinstance(other, OntologySnapshot):
            return False
        return self.digest == other.digest

    def with_weights(self, new_weights: np.ndarray, *, intern: bool = True) -> "OntologySnapshot":
        """Copy-on-Write weight update: `frame`, `mu`, and `p_cl` buffers are shared with zero copy!"""
        w = np.asarray(new_weights, dtype=float)
        w = w / np.sum(w)
        if np.allclose(w, self.weights, atol=1e-13, rtol=0.0):
            return self
        snap = OntologySnapshot(
            indices=self.indices,
            frame=self.frame,   # already frozen -> zero-copy shared reference!
            mu=self.mu,         # already frozen -> zero-copy shared tuple!
            weights=w,
            p_cl=self.p_cl,     # already frozen -> zero-copy shared tuple!
        )
        return intern_snapshot(snap) if intern else snap


def intern_snapshot(snapshot: OntologySnapshot) -> OntologySnapshot:
    """Collapse mathematically equal snapshots to one canonical instance (`a is b`)."""
    existing = _INTERN_POOL.get(snapshot.digest)
    if existing is not None:
        return existing
    _INTERN_POOL[snapshot.digest] = snapshot
    return snapshot


@dataclass(frozen=True)
class TransitionReceipt:
    """Immutable audit record emitted by the pure `step_snapshot` reducer."""

    prior_digest: str
    next_digest: str
    log_density: float
    coupling_strength: float
    rank: int
    leaf_entropy: float
    parent_entropy: float
    within_parent_entropy: float


def step_snapshot(
    snapshot: OntologySnapshot,
    port: np.ndarray,
    phase: float,
    zeta: float,
    y: float,
    *,
    obs_var: float = 0.0,
    intern: bool = True,
) -> Tuple[OntologySnapshot, TransitionReceipt]:
    """Pure unidirectional transition `(Snapshot, Action, Sample) -> (Snapshot', Receipt)`.

    - If `zeta == 1.0` (idle/pass action), returns the exact same `snapshot` (`next is snapshot`) in O(1).
    - When `p_cl` is zero (coherent components), shares the exact zero `p_cl` array across all K slots!
    """
    if float(zeta) >= 1.0 - 1e-15:
        ch = entropy_chain_decomposition(snapshot.indices, snapshot.weights)
        return snapshot, TransitionReceipt(
            prior_digest=snapshot.digest,
            next_digest=snapshot.digest,
            log_density=0.0,
            coupling_strength=0.0,
            rank=snapshot.rank,
            leaf_entropy=ch["leaf_entropy"],
            parent_entropy=ch["parent_entropy"],
            within_parent_entropy=ch["within_parent_entropy"],
        )

    b = np.asarray(port, dtype=complex)
    b = b / np.linalg.norm(b)
    c = measured_coupling(snapshot.frame, b)
    K = len(snapshot.mu)
    means = np.zeros(K, dtype=float)
    variances = np.zeros(K, dtype=float)
    for k in range(K):
        means[k], variances[k] = physical_homodyne(c, snapshot.mu[k], snapshot.p_cl[k], zeta, phase, obs_var)

    w = snapshot.weights
    active = w > 0.0
    terms = [
        math.log(float(w[k])) + gaussian_logpdf(float(y), float(means[k]), float(variances[k]))
        for k in np.flatnonzero(active)
    ]
    log_py = logsumexp(terms)
    log_joint = np.full(K, -np.inf, dtype=float)
    for k in np.flatnonzero(active):
        log_joint[k] = math.log(float(w[k])) + gaussian_logpdf(float(y), float(means[k]), float(variances[k]))
    post = np.where(active, np.exp(log_joint - logsumexp(log_joint[active])), 0.0)

    g = np.exp(1j * float(phase)) * c
    h = math.sqrt(1.0 - float(zeta)) * np.concatenate([g.real, g.imag])
    noise = 0.5 + float(obs_var)
    moved = low_rank_tap_factor(snapshot.frame, b, zeta)
    q_next = _freeze_array(np.asarray(moved["Q"], dtype=complex), copy_if_writeable=False)
    r_tap = np.asarray(moved["R"], dtype=complex)
    r_real = real_rep(r_tap)
    dim_r = 2 * int(q_next.shape[1])
    shared_zero_p = _freeze_array(np.zeros((dim_r, dim_r), dtype=float), copy_if_writeable=False)

    next_mu: List[np.ndarray] = []
    next_p: List[np.ndarray] = []
    for k in range(K):
        p_cl = snapshot.p_cl[k]
        if not np.any(p_cl):
            # Exact structural sharing: vacuum covariance stays vacuum under Kalman + passive tap!
            mu_k = _freeze_array(r_tap @ snapshot.mu[k], copy_if_writeable=False)
            next_mu.append(mu_k)
            next_p.append(shared_zero_p)
        else:
            xi = to_quadratures(snapshot.mu[k])
            y_pred = float(h @ xi)
            s = float(h @ p_cl @ h) + noise
            gain = (p_cl @ h) / s
            xi_post = xi + gain * (float(y) - y_pred)
            eye = np.eye(2 * snapshot.rank) - np.outer(gain, h)
            p_post = eye @ p_cl @ eye.T + noise * np.outer(gain, gain)
            next_mu.append(_freeze_array(r_tap @ from_quadratures(xi_post), copy_if_writeable=False))
            next_p.append(_freeze_array(r_real @ p_post @ r_real.T, copy_if_writeable=False))

    next_snap = OntologySnapshot(
        indices=snapshot.indices,
        frame=q_next,
        mu=tuple(next_mu),
        weights=post,
        p_cl=tuple(next_p),
    )
    if intern:
        next_snap = intern_snapshot(next_snap)
    ch = entropy_chain_decomposition(next_snap.indices, next_snap.weights)
    return next_snap, TransitionReceipt(
        prior_digest=snapshot.digest,
        next_digest=next_snap.digest,
        log_density=log_py,
        coupling_strength=float(np.linalg.norm(c)),
        rank=int(moved["rank"]),
        leaf_entropy=ch["leaf_entropy"],
        parent_entropy=ch["parent_entropy"],
        within_parent_entropy=ch["within_parent_entropy"],
    )


class OntologyAtom:
    """Thread-safe compare-and-swap cell holding an immutable `OntologySnapshot` (`immer::atom`).

    Readers call `load()` with zero copying (`OntologySnapshot` is deeply frozen); writers
    apply pure functions via `update(fn)` using optimistic compare-and-swap so concurrent
    agents never corrupt shared state.
    """

    def __init__(self, initial: OntologySnapshot) -> None:
        if not isinstance(initial, OntologySnapshot):
            raise TypeError("OntologyAtom requires an OntologySnapshot")
        self._lock = threading.Lock()
        self._current = initial
        self._history: List[str] = [initial.digest]

    def load(self) -> OntologySnapshot:
        return self._current

    @property
    def history_digests(self) -> Tuple[str, ...]:
        return tuple(self._history)

    def store(self, snapshot: OntologySnapshot) -> OntologySnapshot:
        if not isinstance(snapshot, OntologySnapshot):
            raise TypeError("OntologyAtom requires an OntologySnapshot")
        with self._lock:
            self._current = snapshot
            self._history.append(snapshot.digest)
            return snapshot

    def update(self, fn: Callable[[OntologySnapshot], OntologySnapshot]) -> OntologySnapshot:
        """Apply pure `fn(current) -> next` outside lock, retrying if another agent swapped first."""
        while True:
            base = self._current
            candidate = fn(base)
            if not isinstance(candidate, OntologySnapshot):
                raise TypeError("OntologyAtom.update function must return an OntologySnapshot")
            with self._lock:
                if self._current is base or self._current.digest == base.digest:
                    self._current = candidate
                    if candidate.digest != base.digest:
                        self._history.append(candidate.digest)
                    return candidate

