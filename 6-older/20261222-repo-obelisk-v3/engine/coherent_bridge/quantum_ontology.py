"""Quantum ontology dictionary on ObeliskSystem: Indices, r-mode moving frames, and byte-span routing.

Unifies three layers without conflating what each contributes:

1. Index-value separation (Dictionaries.jl pattern):
   `OntologyIndices` owns the ordered distinction keys and their O(1) integer slot tokens.
   `OntologyDictionary` stores values on an `OntologyIndices` instance. Assignment (`d[k] = v`)
   mutates an existing slot and raises `KeyError` on an undeclared key; only explicit `insert`
   or `delete` creates a new `OntologyIndices`. Containers that share `d1.indices is d2.indices`
   co-iterate directly on contiguous backing arrays with zero hashing.

2. Exact r-mode coherent-mixture realization on `ObeliskSystem(reference=ApexReference(...))`:
   Generalizes `referential_continuation.py` from 2 modes to r <= K bosonic modes inside the
   full d-dimensional apex-enabled field (d = n_cells + n_interior). For any passive homodyne
   port b (in-span or off-span):
     - pre-tap coupling c = Q^H b keeps its physical overlap norm ||c|| <= 1,
     - predictive variance retains the 1/2 output vacuum floor,
     - conditioning runs in Q, then T_b Q = Q' R_tap updates the moving r-mode frame Q' = orth(T_b Q)
       with rank(T_b Q) <= r.
   `test_r_mode_moving_frame_matches_full_field_across_three_rounds_and_off_span_ports` checks
   this update against `FiniteCoherentMixture` on two priors and three passive rounds, including
   an off-span port.

3. Precision byte-span indexing (`menu`, `route`, `order`, `blast_radius`):
   Documents are indexed once by `(doc_id, byte_offset, byte_length)` plus a token-aligned
   `OntologyDictionary` signature. Adaptive homodyne routing steers from coarse parent ports
   into live child or cross-domain seam ports, then `order` retrieves only byte-sliced spans
   within a declared budget.

Theory: theory/dynamics/quantum-ontology-dictionary.md
"""
from __future__ import annotations

from dataclasses import dataclass
import math
from typing import Callable, Dict, Generic, Iterable, Iterator, List, Mapping, Optional, Sequence, Tuple, TypeVar

import numpy as np

from engine.coherent_bridge.finite_mixture import (
    FiniteCoherentMixture,
    gaussian_logpdf,
    logsumexp,
)
from engine.coherent_bridge.obelisk_system import (
    ObeliskSystem,
    from_quadratures,
    real_rep,
    to_quadratures,
)
from engine.coherent_bridge.referential_continuation import (
    measured_coupling,
    physical_homodyne,
)
from engine.coherent_bridge.smooth_profiles import SmoothCell

T = TypeVar("T")


_INDICES_INTERN_POOL: Dict[Tuple[Tuple[str, ...], Tuple[Tuple[str, Optional[str]], ...]], "OntologyIndices"] = {}


class OntologyIndices:
    """Ordered set of ontological distinctions with O(1) integer slot tokens.

    Mirrors the `AbstractIndices` + `valsem` contract: `indices.keys() is indices`,
    `indices[k] == k`, token slots are immutable, and identical `(items, parents)`
    definitions resolve to the canonical `OntologyIndices` instance (`i1 is i2`).
    """

    def __new__(
        cls,
        items: Iterable[str],
        parents: Optional[Mapping[str, Optional[str]]] = None,
    ) -> "OntologyIndices":
        ordered: List[str] = []
        slot_of: Dict[str, int] = {}
        for raw in items:
            key = str(raw)
            if key in slot_of:
                raise ValueError(f"duplicate ontology key {key!r}; indices must be distinct")
            slot_of[key] = len(ordered)
            ordered.append(key)
        if not ordered:
            raise ValueError("OntologyIndices requires at least one distinction")
        items_t = tuple(ordered)
        parent_pairs = tuple(
            (k, None if (parents is None or parents.get(k) is None) else str(parents.get(k)))
            for k in items_t
        )
        cache_key = (items_t, parent_pairs)
        existing = _INDICES_INTERN_POOL.get(cache_key)
        if existing is not None:
            return existing
        inst = super().__new__(cls)
        inst._items = items_t
        inst._slot_of = slot_of
        inst._parents = dict(parent_pairs)
        parent_order: List[str] = []
        for _, p in parent_pairs:
            if p is not None and p not in parent_order:
                parent_order.append(p)
        inst._parent_names = tuple(parent_order)
        _INDICES_INTERN_POOL[cache_key] = inst
        return inst

    def __init__(
        self,
        items: Iterable[str],
        parents: Optional[Mapping[str, Optional[str]]] = None,
    ) -> None:
        # Initialization is completed once on the canonical instance in `__new__`.
        del items, parents

    def keys(self) -> "OntologyIndices":
        return self

    @property
    def parent_names(self) -> Tuple[str, ...]:
        return self._parent_names

    def parent_of(self, key: str) -> Optional[str]:
        if key not in self._slot_of:
            raise KeyError(f"OntologyIndices does not contain key {key!r}")
        return self._parents[key]

    def children_of(self, parent: str) -> "OntologyIndices":
        keep = [k for k in self._items if self._parents[k] == parent]
        if not keep:
            raise KeyError(f"no children registered under parent {parent!r}")
        return OntologyIndices(keep, parents={k: self._parents[k] for k in keep})

    def parent_tokens_map(self) -> Dict[str, np.ndarray]:
        out: Dict[str, List[int]] = {p: [] for p in self._parent_names}
        for tok, key in enumerate(self._items):
            p = self._parents[key]
            if p is not None:
                out[p].append(tok)
        return {p: np.asarray(ix, dtype=int) for p, ix in out.items()}

    def __len__(self) -> int:
        return len(self._items)

    def __iter__(self) -> Iterator[str]:
        return iter(self._items)

    def __contains__(self, key: object) -> bool:
        return isinstance(key, str) and key in self._slot_of

    def __getitem__(self, key: str) -> str:
        if key not in self._slot_of:
            raise KeyError(f"OntologyIndices does not contain key {key!r}")
        return key

    def get_token(self, key: str) -> Tuple[bool, int]:
        tok = self._slot_of.get(key, -1)
        return (tok >= 0, tok)

    def require_token(self, key: str) -> int:
        tok = self._slot_of.get(key, -1)
        if tok < 0:
            raise KeyError(f"OntologyIndices does not contain key {key!r}")
        return tok

    def token_key(self, token: int) -> str:
        return self._items[int(token)]

    def iter_tokens(self) -> range:
        return range(len(self._items))

    def insert(self, key: str, parent: Optional[str] = None) -> "OntologyIndices":
        k = str(key)
        if k in self._slot_of:
            raise KeyError(f"cannot insert existing ontology key {k!r}; use assignment to update values")
        merged_parents = dict(self._parents)
        merged_parents[k] = None if parent is None else str(parent)
        return OntologyIndices((*self._items, k), parents=merged_parents)

    def delete(self, key: str) -> "OntologyIndices":
        k = str(key)
        if k not in self._slot_of:
            raise KeyError(f"cannot delete missing ontology key {k!r}")
        kept = [item for item in self._items if item != k]
        return OntologyIndices(kept, parents={item: self._parents[item] for item in kept})

    def union(self, other: "OntologyIndices") -> "OntologyIndices":
        merged_parents = dict(self._parents)
        items = list(self._items)
        for item in other:
            if item not in self._slot_of:
                items.append(item)
                merged_parents[item] = other.parent_of(item)
        return OntologyIndices(items, parents=merged_parents)

    def intersect(self, other: "OntologyIndices") -> "OntologyIndices":
        kept = [item for item in self._items if item in other]
        return OntologyIndices(kept, parents={item: self._parents[item] for item in kept})

    def setdiff(self, other: "OntologyIndices") -> "OntologyIndices":
        kept = [item for item in self._items if item not in other]
        return OntologyIndices(kept, parents={item: self._parents[item] for item in kept})

    def filter_keys(self, predicate: Callable[[str], bool]) -> "OntologyIndices":
        kept = [item for item in self._items if predicate(item)]
        return OntologyIndices(kept, parents={item: self._parents[item] for item in kept})

    def as_tuple(self) -> Tuple[str, ...]:
        return self._items


class OntologyDictionary(Generic[T]):
    """Token-indexed container sharing an `OntologyIndices` layout.

    `d[key] = value` mutates the existing slot in O(1) and never creates or rearranges keys.
    Operations between two `OntologyDictionary` objects with `d1.indices is d2.indices`
    bypass key lookup completely and operate directly on their contiguous value buffers.
    """

    def __init__(self, indices: OntologyIndices, values: Sequence[T] | np.ndarray) -> None:
        if not isinstance(indices, OntologyIndices):
            raise TypeError("indices must be an OntologyIndices")
        arr = np.asarray(values)
        if arr.shape[0] != len(indices):
            raise ValueError(f"expected {len(indices)} values, got {arr.shape[0]}")
        self._indices = indices
        self._values = arr.copy()

    @classmethod
    def zeros(cls, indices: OntologyIndices, dtype: object = float) -> "OntologyDictionary":
        return cls(indices, np.zeros(len(indices), dtype=dtype))

    @classmethod
    def fill(cls, indices: OntologyIndices, value: T, dtype: object = None) -> "OntologyDictionary":
        arr = np.full(len(indices), value, dtype=dtype)
        return cls(indices, arr)

    @property
    def indices(self) -> OntologyIndices:
        return self._indices

    def keys(self) -> OntologyIndices:
        return self._indices

    @property
    def values_array(self) -> np.ndarray:
        return self._values

    def copy(self) -> "OntologyDictionary[T]":
        return OntologyDictionary(self._indices, self._values.copy())

    def shares_tokens_with(self, other: "OntologyDictionary") -> bool:
        return self._indices is other._indices

    def __len__(self) -> int:
        return len(self._indices)

    def __iter__(self) -> Iterator[T]:
        # Like Dictionaries.jl, iterating a dictionary yields values in token order.
        for tok in self._indices.iter_tokens():
            yield self._values[tok]

    def pairs(self) -> Iterator[Tuple[str, T]]:
        for tok in self._indices.iter_tokens():
            yield (self._indices.token_key(tok), self._values[tok])

    def __getitem__(self, key: str) -> T:
        tok = self._indices.require_token(key)
        return self._values[tok]

    def __setitem__(self, key: str, value: T) -> None:
        # Strict Dictionaries.jl semantics: never create a new index via setitem!
        tok = self._indices.require_token(key)
        self._values[tok] = value

    def get_token_value(self, token: int) -> T:
        return self._values[int(token)]

    def set_token_value(self, token: int, value: T) -> None:
        self._values[int(token)] = value

    def insert(self, key: str, value: T, parent: Optional[str] = None) -> "OntologyDictionary[T]":
        new_indices = self._indices.insert(key, parent=parent)
        appended = np.concatenate([self._values, np.asarray([value], dtype=self._values.dtype)], axis=0)
        return OntologyDictionary(new_indices, appended)

    def delete(self, key: str) -> "OntologyDictionary[T]":
        tok = self._indices.require_token(key)
        new_indices = self._indices.delete(key)
        kept = np.delete(self._values, tok, axis=0)
        return OntologyDictionary(new_indices, kept)

    def map_values(self, fn: Callable[[np.ndarray], np.ndarray]) -> "OntologyDictionary":
        return OntologyDictionary(self._indices, fn(self._values))

    def zip_with(
        self,
        other: "OntologyDictionary",
        fn: Callable[[np.ndarray, np.ndarray], np.ndarray],
    ) -> "OntologyDictionary":
        if self._indices is other._indices:
            return OntologyDictionary(self._indices, fn(self._values, other._values))
        if self._indices.as_tuple() != other._indices.as_tuple():
            raise KeyError("OntologyDictionary keys do not match")
        aligned = np.asarray([other[k] for k in self._indices])
        return OntologyDictionary(self._indices, fn(self._values, aligned))

    def dot(self, other: "OntologyDictionary") -> float:
        if self._indices is other._indices:
            return float(np.dot(self._values, other._values))
        aligned = np.asarray([other[k] for k in self._indices], dtype=float)
        return float(np.dot(np.asarray(self._values, dtype=float), aligned))

    def get_indices(self, sub_indices: OntologyIndices) -> "OntologyDictionary[T]":
        tokens = [self._indices.require_token(k) for k in sub_indices]
        return OntologyDictionary(sub_indices, self._values[tokens])

    def findall(self, predicate: Callable[[T], bool]) -> OntologyIndices:
        kept = [
            self._indices.token_key(tok)
            for tok in self._indices.iter_tokens()
            if predicate(self._values[tok])
        ]
        parents = {k: self._indices.parent_of(k) for k in kept}
        return OntologyIndices(kept, parents=parents)

    def parent_totals(self) -> Dict[str, float]:
        totals: Dict[str, float] = {}
        for parent, toks in self._indices.parent_tokens_map().items():
            totals[parent] = float(np.sum(self._values[toks]))
        return totals

    def to_dict(self) -> Dict[str, float]:
        return {self._indices.token_key(t): float(self._values[t]) for t in self._indices.iter_tokens()}


def low_rank_tap_factor(frame: np.ndarray, port: np.ndarray, zeta: float) -> Dict[str, object]:
    """Moving r-mode frame Q' = orth(T_b Q) and factor R_tap satisfying T_b Q = Q' R_tap.

    `frame` has shape (d, r) with orthonormal columns. Because T_b = I + (sqrt(zeta) - 1) b b^H
    maps `frame` to a d x r matrix, rank(T_b Q) <= r for every passive port b, whether b lies
    inside or outside span(Q).
    """
    q = np.asarray(frame, dtype=complex)
    b = np.asarray(port, dtype=complex)
    b = b / np.linalg.norm(b)
    scale = math.sqrt(float(zeta)) - 1.0
    image = q + scale * np.outer(b, np.conjugate(b) @ q)
    q_new, r_tap = np.linalg.qr(image, mode="reduced")
    singular = np.linalg.svd(image, compute_uv=False)
    rank = int(np.sum(singular > 1e-10 * max(1.0, float(singular[0]))))
    return {
        "Q": q_new,
        "R": r_tap,
        "image": image,
        "singular_values": singular,
        "rank": rank,
    }


def _shannon_entropy(weights: np.ndarray) -> float:
    w = np.asarray(weights, dtype=float)
    pos = w[w > 0.0]
    return float(-np.sum(pos * np.log(pos)))


def entropy_chain_decomposition(indices: OntologyIndices, weights: np.ndarray) -> Dict[str, float]:
    """Exact chain-rule split H(leaf) = H(parent) + H(leaf | parent)."""
    w = np.asarray(weights, dtype=float)
    h_leaf = _shannon_entropy(w)
    parent_map = indices.parent_tokens_map()
    if not parent_map:
        return {"leaf_entropy": h_leaf, "parent_entropy": 0.0, "within_parent_entropy": h_leaf}
    p_masses = np.array([float(np.sum(w[toks])) for toks in parent_map.values()], dtype=float)
    h_parent = _shannon_entropy(p_masses)
    h_within = max(0.0, h_leaf - h_parent)
    return {
        "leaf_entropy": h_leaf,
        "parent_entropy": h_parent,
        "within_parent_entropy": h_within,
    }


def expected_homodyne_entropy(
    weights: np.ndarray,
    means: np.ndarray,
    variances: np.ndarray,
    group_tokens: Optional[List[np.ndarray]] = None,
    half_width: float = 7.0,
    points: int = 241,
) -> float:
    """Expected posterior Shannon entropy (leaf or parent-grouped) over the mixture predictive law."""
    w = np.asarray(weights, dtype=float)
    m = np.asarray(means, dtype=float)
    v = np.asarray(variances, dtype=float)
    active = w > 1e-15
    if int(np.sum(active)) <= 1:
        return 0.0
    w_a = w[active] / np.sum(w[active])
    m_a = m[active]
    v_a = v[active]
    scale = float(np.sqrt(np.max(v_a)))
    ys = np.linspace(float(np.min(m_a) - half_width * scale), float(np.max(m_a) + half_width * scale), int(points))
    log_norm = -0.5 * (
        math.log(2.0 * math.pi)
        + np.log(v_a)[:, None]
        + (ys[None, :] - m_a[:, None]) ** 2 / v_a[:, None]
    )
    log_joint = np.log(w_a)[:, None] + log_norm
    top = np.max(log_joint, axis=0)
    shifted = np.exp(log_joint - top)
    density = np.exp(top) * np.sum(shifted, axis=0)
    post_active = shifted / np.sum(shifted, axis=0)
    if group_tokens is None:
        ent = -np.sum(
            np.where(post_active > 0.0, post_active * np.log(np.clip(post_active, 1e-300, None)), 0.0),
            axis=0,
        )
    else:
        full_post = np.zeros((len(w), ys.size), dtype=float)
        full_post[active, :] = post_active
        grouped = np.vstack([np.sum(full_post[toks, :], axis=0) for toks in group_tokens])
        ent = -np.sum(
            np.where(grouped > 0.0, grouped * np.log(np.clip(grouped, 1e-300, None)), 0.0),
            axis=0,
        )
    mass = float(np.trapezoid(density, ys))
    if mass <= 0.0:
        return _shannon_entropy(w_a)
    return float(np.trapezoid(density * ent, ys) / mass)


@dataclass
class LowRankCoherentMixture:
    """K coherent-Gaussian components in an r-mode moving frame Q (d x r) over `OntologyIndices`."""

    indices: OntologyIndices
    frame: np.ndarray                   # (d, r), Q^H Q = I_r
    mu: List[np.ndarray]                # length K, each shape (r,) complex
    weights_dict: OntologyDictionary    # float weights over `indices`
    p_cl: List[np.ndarray]              # length K, each shape (2r, 2r) real

    @classmethod
    def from_propagated_means(
        cls,
        indices: OntologyIndices,
        propagated_means: Sequence[np.ndarray],
        weights: Sequence[float] | OntologyDictionary,
        rank_tol: float = 1e-12,
    ) -> "LowRankCoherentMixture":
        if len(propagated_means) != len(indices):
            raise ValueError("number of propagated means must match len(indices)")
        mat = np.column_stack([np.asarray(m, dtype=complex) for m in propagated_means])
        u, s, vh = np.linalg.svd(mat, full_matrices=False)
        cutoff = float(rank_tol) * max(1.0, float(s[0]) if s.size else 1.0)
        r = max(1, int(np.sum(s > cutoff)))
        q = u[:, :r]
        coords = (s[:r, None] * vh[:r, :])  # (r, K)
        if isinstance(weights, OntologyDictionary):
            if weights.indices is not indices:
                raise ValueError("weights OntologyDictionary must share the exact OntologyIndices instance")
            w_arr = np.asarray(weights.values_array, dtype=float)
        else:
            w_arr = np.asarray(weights, dtype=float)
        w_arr = w_arr / np.sum(w_arr)
        w_dict = OntologyDictionary(indices, w_arr)
        zero = np.zeros((2 * r, 2 * r), dtype=float)
        return cls(
            indices=indices,
            frame=q,
            mu=[coords[:, k].copy() for k in range(len(indices))],
            weights_dict=w_dict,
            p_cl=[zero.copy() for _ in range(len(indices))],
        )

    @property
    def rank(self) -> int:
        return int(self.frame.shape[1])

    @property
    def weights(self) -> np.ndarray:
        return self.weights_dict.values_array

    def copy(self) -> "LowRankCoherentMixture":
        return LowRankCoherentMixture(
            indices=self.indices,
            frame=self.frame.copy(),
            mu=[m.copy() for m in self.mu],
            weights_dict=self.weights_dict.copy(),
            p_cl=[p.copy() for p in self.p_cl],
        )

    def embedded_means(self) -> List[np.ndarray]:
        return [self.frame @ m for m in self.mu]

    def expected_signal_energy(self) -> float:
        energies = np.array([float(np.real(np.vdot(m, m))) for m in self.mu], dtype=float)
        return float(np.dot(self.weights, energies))

    def predict_port(
        self,
        port: np.ndarray,
        phase: float,
        zeta: float,
        obs_var: float = 0.0,
    ) -> Dict[str, object]:
        b = np.asarray(port, dtype=complex)
        b = b / np.linalg.norm(b)
        coupling = measured_coupling(self.frame, b)
        means = np.zeros(len(self.mu), dtype=float)
        variances = np.zeros(len(self.mu), dtype=float)
        for k, (mu_k, p_k) in enumerate(zip(self.mu, self.p_cl)):
            means[k], variances[k] = physical_homodyne(coupling, mu_k, p_k, zeta, phase, obs_var)
        return {
            "coupling": coupling,
            "coupling_strength": float(np.linalg.norm(coupling)),
            "mean": means,
            "var": variances,
            "weights": self.weights.copy(),
        }

    def log_density(self, prediction: Dict[str, object], y: float) -> float:
        means = np.asarray(prediction["mean"], dtype=float)
        variances = np.asarray(prediction["var"], dtype=float)
        w = self.weights
        terms = [
            math.log(float(w[k])) + gaussian_logpdf(float(y), float(means[k]), float(variances[k]))
            for k in range(len(self.mu))
            if w[k] > 0.0
        ]
        return logsumexp(terms)

    def condition_and_retain(
        self,
        port: np.ndarray,
        y: float,
        phase: float,
        zeta: float,
        obs_var: float = 0.0,
    ) -> Dict[str, object]:
        """Score pre-tap likelihood in Q, Kalman-update in Q, then transport into Q' = orth(T_b Q)."""
        b = np.asarray(port, dtype=complex)
        b = b / np.linalg.norm(b)
        prediction = self.predict_port(b, phase, zeta, obs_var=obs_var)
        log_py = self.log_density(prediction, y)
        means = np.asarray(prediction["mean"], dtype=float)
        variances = np.asarray(prediction["var"], dtype=float)
        w = self.weights
        active = w > 0.0
        log_joint = np.full(len(w), -np.inf, dtype=float)
        for k in np.flatnonzero(active):
            log_joint[k] = math.log(float(w[k])) + gaussian_logpdf(float(y), float(means[k]), float(variances[k]))
        post = np.where(active, np.exp(log_joint - logsumexp(log_joint[active])), 0.0)

        c = np.asarray(prediction["coupling"], dtype=complex)
        g = np.exp(1j * float(phase)) * c
        h = math.sqrt(1.0 - float(zeta)) * np.concatenate([g.real, g.imag])
        noise = 0.5 + float(obs_var)
        moved = low_rank_tap_factor(self.frame, b, zeta)
        linear = np.asarray(moved["R"], dtype=complex)
        linear_r = real_rep(linear)
        dim_r = 2 * self.rank
        for k in range(len(self.mu)):
            xi = to_quadratures(self.mu[k])
            p_cl = self.p_cl[k]
            y_pred = float(h @ xi)
            s = float(h @ p_cl @ h) + noise
            gain = (p_cl @ h) / s
            xi_post = xi + gain * (float(y) - y_pred)
            eye = np.eye(dim_r) - np.outer(gain, h)
            p_post = eye @ p_cl @ eye.T + noise * np.outer(gain, gain)
            self.mu[k] = linear @ from_quadratures(xi_post)
            self.p_cl[k] = linear_r @ p_post @ linear_r.T
        self.frame = np.asarray(moved["Q"], dtype=complex)
        # Mutate values in place on the existing OntologyIndices (no key reallocation).
        for tok in self.indices.iter_tokens():
            self.weights_dict.set_token_value(tok, float(post[tok]))
        return {
            "log_density": log_py,
            "coupling_strength": float(prediction["coupling_strength"]),
            "rank": int(moved["rank"]),
            "chain": entropy_chain_decomposition(self.indices, self.weights),
        }

    def hard_collapse_to_top_parent(self) -> str:
        """HDLTex-style irreversible Level-1 fold: zero all leaves outside argmax P(parent)."""
        totals = self.weights_dict.parent_totals()
        if not totals:
            raise ValueError("OntologyIndices has no parent hierarchy")
        top_parent = max(totals, key=lambda p: (totals[p], p))
        keep_tokens = set(int(t) for t in self.indices.parent_tokens_map()[top_parent])
        raw = np.array(
            [self.weights[t] if t in keep_tokens else 0.0 for t in self.indices.iter_tokens()],
            dtype=float,
        )
        norm = float(np.sum(raw))
        if norm <= 0.0:
            for t in keep_tokens:
                raw[t] = 1.0 / len(keep_tokens)
        else:
            raw = raw / norm
        for tok in self.indices.iter_tokens():
            self.weights_dict.set_token_value(tok, float(raw[tok]))
        return top_parent


def choose_next_port(
    mixture: LowRankCoherentMixture,
    port_menu: Mapping[str, Mapping[str, object]],
    zeta: float,
    extraction_penalty: float = 0.0,
    objective: str = "leaf",
    points: int = 181,
) -> str:
    """Choose the next menu entry using only the current posterior and retained frame.

    No true record/document label and no future sample enters.
    """
    group_tokens: Optional[List[np.ndarray]] = None
    if objective == "parent":
        pmap = mixture.indices.parent_tokens_map()
        group_tokens = list(pmap.values()) if pmap else None
    elif objective != "leaf":
        raise ValueError("objective must be 'leaf' or 'parent'")

    scores: Dict[str, float] = {}
    w = mixture.weights
    base_ent = expected_homodyne_entropy(
        w, np.zeros(len(w)), np.ones(len(w)), group_tokens=group_tokens, points=11
    )
    for name, item in port_menu.items():
        z_item = float(item.get("zeta", zeta))
        if z_item >= 1.0 - 1e-15:
            scores[name] = base_ent
            continue
        port = np.asarray(item["vector"], dtype=complex)
        phase = float(item["phase"])
        pred = mixture.predict_port(port, phase, z_item)
        ent = expected_homodyne_entropy(
            w, pred["mean"], pred["var"], group_tokens=group_tokens, points=points
        )
        if extraction_penalty != 0.0:
            c = np.asarray(pred["coupling"], dtype=complex)
            ext_k = np.array([(1.0 - z_item) * float(abs(np.vdot(c, m)) ** 2) for m in mixture.mu])
            ent = ent + float(extraction_penalty) * float(np.dot(w, ext_k))
        scores[name] = ent
    return min(scores, key=lambda k: (scores[k], k))


def observable_leakage(
    folded_frame: np.ndarray,
    reference_frame: np.ndarray,
    port: np.ndarray,
) -> Dict[str, float]:
    """Check whether a new question `port` is answered inside `folded_frame` or leaks into `reference_frame`.

    Implements the observable-family test from GPT section 5: a folded representation Q_fold
    suffices for a question b iff the occupied component Q_ref Q_ref^H b lies in span(Q_fold).
    """
    q_fold = np.asarray(folded_frame, dtype=complex)
    q_ref = np.asarray(reference_frame, dtype=complex)
    b = np.asarray(port, dtype=complex)
    b = b / np.linalg.norm(b)
    proj_ref = q_ref @ (q_ref.conj().T @ b)
    proj_fold = q_fold @ (q_fold.conj().T @ b)
    occupied_leak = float(np.linalg.norm(proj_ref - proj_fold))
    total_leak = float(np.linalg.norm(b - proj_fold))
    return {
        "occupied_leakage": occupied_leak,
        "total_leakage": total_leak,
        "captured_norm": float(np.linalg.norm(proj_fold)),
    }


def refine_frame_for_port(
    folded_frame: np.ndarray,
    reference_frame: np.ndarray,
    port: np.ndarray,
    tol: float = 1e-8,
) -> Tuple[np.ndarray, bool]:
    """Adjoin the missing occupied mode when `port` leaks outside `folded_frame`."""
    q_fold = np.asarray(folded_frame, dtype=complex)
    q_ref = np.asarray(reference_frame, dtype=complex)
    b = np.asarray(port, dtype=complex)
    b = b / np.linalg.norm(b)
    proj_ref = q_ref @ (q_ref.conj().T @ b)
    residual = proj_ref - q_fold @ (q_fold.conj().T @ proj_ref)
    norm_res = float(np.linalg.norm(residual))
    if norm_res <= float(tol):
        return q_fold.copy(), False
    new_col = (residual / norm_res)[:, None]
    q_aug, _ = np.linalg.qr(np.hstack([q_fold, new_col]), mode="reduced")
    return q_aug, True


def insert_ontology_distinction(
    system: ObeliskSystem,
    indices: OntologyIndices,
    new_key: str,
    new_cell: SmoothCell,
    parent: Optional[str] = None,
) -> Tuple[ObeliskSystem, OntologyIndices, Dict[str, float]]:
    """Explicit structural insertion (`insert!`): refine `OntologyIndices` and transfer `ObeliskSystem`."""
    refined_indices = indices.insert(new_key, parent=parent)
    new_cells = [*system.cells, new_cell]
    refined_system, report = system.refine_cells(new_cells)
    return refined_system, refined_indices, report


@dataclass(frozen=True)
class ByteSpanRecord:
    """Byte-addressed document span (`jCodeMunch` pattern: index once, slice exact bytes on demand)."""

    doc_id: str
    byte_offset: int
    byte_length: int
    token_estimate: int
    headline_offset: int
    headline_length: int


class ByteSpanCorpusIndex:
    """Precision retrieval layer over `OntologyIndices`: `menu`, `route`, `order`, `blast_radius`."""

    def __init__(
        self,
        indices: OntologyIndices,
        corpus_bytes: bytes,
        spans: Sequence[ByteSpanRecord],
        signatures: Sequence[OntologyDictionary],
        coupling_matrix: np.ndarray,
        sites_ab_theta: Optional[np.ndarray] = None,
    ) -> None:
        if len(spans) != len(signatures):
            raise ValueError("spans and signatures must have equal length")
        for sig in signatures:
            if sig.indices is not indices:
                raise ValueError("every document signature must share the exact OntologyIndices instance")
        cmat = np.asarray(coupling_matrix, dtype=float)
        if cmat.shape != (len(indices), len(indices)):
            raise ValueError("coupling_matrix must have shape (K, K)")
        self.indices = indices
        self._corpus_bytes = bytes(corpus_bytes)
        self.spans: Tuple[ByteSpanRecord, ...] = tuple(spans)
        # Contiguous (N_docs, K) matrix aligned by shared OntologyIndices tokens: zero hash lookup at query time.
        self._sig_matrix = np.vstack([np.asarray(sig.values_array, dtype=float) for sig in signatures])
        self.coupling_matrix = cmat
        self.sites_ab_theta = None if sites_ab_theta is None else np.asarray(sites_ab_theta, dtype=float)

    @classmethod
    def from_documents(
        cls,
        indices: OntologyIndices,
        documents: Sequence[Tuple[str, str, np.ndarray]],
        coupling_matrix: np.ndarray,
        sites_ab_theta: Optional[np.ndarray] = None,
    ) -> "ByteSpanCorpusIndex":
        chunks: List[bytes] = []
        spans: List[ByteSpanRecord] = []
        signatures: List[OntologyDictionary] = []
        cursor = 0
        for doc_id, text, vec in documents:
            clean = text.strip()
            raw = clean.encode("utf-8")
            # Headline span: first sentence (up to '. ') or first 220 bytes, UTF-8 safe.
            dot = clean.find(". ")
            head_str = clean[: dot + 1] if 20 <= dot <= 240 else clean[: min(len(clean), 220)]
            head_bytes = head_str.encode("utf-8")
            tok_est = max(1, int(round(len(clean.split()) * 1.3)))
            spans.append(
                ByteSpanRecord(
                    doc_id=str(doc_id),
                    byte_offset=cursor,
                    byte_length=len(raw),
                    token_estimate=tok_est,
                    headline_offset=cursor,
                    headline_length=len(head_bytes),
                )
            )
            signatures.append(OntologyDictionary(indices, np.asarray(vec, dtype=float)))
            chunks.append(raw)
            chunks.append(b"\n")
            cursor += len(raw) + 1
        return cls(
            indices=indices,
            corpus_bytes=b"".join(chunks),
            spans=spans,
            signatures=signatures,
            coupling_matrix=coupling_matrix,
            sites_ab_theta=sites_ab_theta,
        )

    @property
    def total_corpus_tokens(self) -> int:
        return int(sum(sp.token_estimate for sp in self.spans))

    def read_span(self, record: ByteSpanRecord, headline_only: bool = False) -> str:
        if headline_only:
            sl = self._corpus_bytes[record.headline_offset : record.headline_offset + record.headline_length]
        else:
            sl = self._corpus_bytes[record.byte_offset : record.byte_offset + record.byte_length]
        return sl.decode("utf-8", errors="replace")

    def menu(self) -> Dict[str, object]:
        """Compact front-door ontology outline."""
        entries = []
        for tok in self.indices.iter_tokens():
            key = self.indices.token_key(tok)
            row: Dict[str, object] = {
                "token": tok,
                "key": key,
                "parent": self.indices.parent_of(key),
            }
            if self.sites_ab_theta is not None and tok < len(self.sites_ab_theta):
                a, b, th = self.sites_ab_theta[tok]
                row["site"] = {"a": round(float(a), 4), "b": round(float(b), 4), "theta": round(float(th), 4)}
            entries.append(row)
        text_repr = "\n".join(f"{e['token']}:{e['parent']}/{e['key']}" for e in entries)
        return {
            "n_distinctions": len(self.indices),
            "parents": list(self.indices.parent_names),
            "entries": entries,
            "menu_tokens": max(1, int(round(len(text_repr.split()) * 1.3))),
        }

    def order(
        self,
        posterior: OntologyDictionary,
        top_k: int = 3,
        max_tokens: int = 240,
        headline_first: bool = True,
    ) -> Dict[str, object]:
        """Rank indexed spans by shared-token co-iteration and serve byte slices within `max_tokens`."""
        if not posterior.shares_tokens_with(OntologyDictionary(self.indices, np.zeros(len(self.indices)))):
            raise KeyError("posterior must share the index's OntologyIndices instance")
        scores = self._sig_matrix @ np.asarray(posterior.values_array, dtype=float)
        order_ix = np.argsort(-scores, kind="stable")
        served = []
        tokens_used = 0
        bytes_used = 0
        for idx in order_ix:
            if len(served) >= int(top_k):
                break
            rec = self.spans[int(idx)]
            snippet = self.read_span(rec, headline_only=headline_first)
            est = max(1, int(round(len(snippet.split()) * 1.3)))
            if served and tokens_used + est > int(max_tokens):
                continue
            tokens_used += est
            bytes_used += len(snippet.encode("utf-8"))
            served.append({
                "doc_id": rec.doc_id,
                "score": float(scores[int(idx)]),
                "byte_offset": rec.byte_offset if not headline_first else rec.headline_offset,
                "byte_length": len(snippet.encode("utf-8")),
                "tokens": est,
                "text": snippet,
            })
        return {
            "served": served,
            "tokens_served": tokens_used,
            "bytes_served": bytes_used,
            "total_corpus_tokens": self.total_corpus_tokens,
        }

    def routed_order(
        self,
        posterior: OntologyDictionary,
        doc_primary_tokens: np.ndarray,
        lexical_scores: np.ndarray,
        min_slot_mass: float = 0.04,
        top_k: int = 3,
        max_tokens: int = 240,
        headline_first: bool = True,
    ) -> Dict[str, object]:
        """Slice corpus to active `OntologyIndices` tokens (`findall`), rank spans, and serve byte slices."""
        if posterior.indices is not self.indices:
            raise KeyError("posterior must share the index's OntologyIndices instance")
        w = np.asarray(posterior.values_array, dtype=float)
        active_slots = np.flatnonzero(w >= float(min_slot_mass))
        if active_slots.size == 0:
            active_slots = np.array([int(np.argmax(w))], dtype=int)
        doc_toks = np.asarray(doc_primary_tokens, dtype=int)
        candidate_mask = np.isin(doc_toks, active_slots)
        cand_ix = np.flatnonzero(candidate_mask)
        if cand_ix.size == 0:
            cand_ix = np.arange(len(self.spans), dtype=int)
        onto_prior = self._sig_matrix[cand_ix] @ w
        lex = np.asarray(lexical_scores, dtype=float)[cand_ix]
        lex_scale = max(1.0, float(np.max(lex)) if lex.size else 1.0)
        combined = onto_prior * (0.25 + (lex / lex_scale))
        ranked_cand = cand_ix[np.argsort(-combined, kind="stable")]

        served = []
        tokens_used = 0
        bytes_used = 0
        for idx in ranked_cand:
            if len(served) >= int(top_k):
                break
            rec = self.spans[int(idx)]
            snippet = self.read_span(rec, headline_only=headline_first)
            est = max(1, int(round(len(snippet.split()) * 1.3)))
            if served and tokens_used + est > int(max_tokens):
                continue
            tokens_used += est
            raw_len = len(snippet.encode("utf-8"))
            bytes_used += raw_len
            served.append({
                "doc_id": rec.doc_id,
                "byte_offset": rec.headline_offset if headline_first else rec.byte_offset,
                "byte_length": raw_len,
                "tokens": est,
                "text": snippet,
            })
        return {
            "served": served,
            "active_tokens": [int(t) for t in active_slots],
            "candidates_scanned": int(cand_ix.size),
            "candidates_skipped_pct": float(100.0 * (1.0 - cand_ix.size / max(1, len(self.spans)))),
            "tokens_served": tokens_used,
            "bytes_served": bytes_used,
            "total_corpus_tokens": self.total_corpus_tokens,
        }

    def blast_radius(self, key: str, threshold: float = 0.15) -> Dict[str, object]:
        """Return intra-parent and cross-parent distinctions coupled above `threshold` in the cone field."""
        tok = self.indices.require_token(key)
        src_parent = self.indices.parent_of(key)
        couplings = self.coupling_matrix[tok]
        same_parent = []
        cross_parent = []
        for other_tok in self.indices.iter_tokens():
            if other_tok == tok:
                continue
            strength = float(couplings[other_tok])
            if strength < float(threshold):
                continue
            other_key = self.indices.token_key(other_tok)
            other_parent = self.indices.parent_of(other_key)
            item = {"key": other_key, "parent": other_parent, "coupling": strength}
            if other_parent == src_parent:
                same_parent.append(item)
            else:
                cross_parent.append(item)
        same_parent.sort(key=lambda r: -r["coupling"])
        cross_parent.sort(key=lambda r: -r["coupling"])
        return {
            "source": key,
            "source_parent": src_parent,
            "same_parent_coupled": same_parent,
            "cross_parent_bridges": cross_parent,
        }


def _grid_posteriors(
    weights: np.ndarray,
    means: np.ndarray,
    variances: np.ndarray,
    half_width: float,
    points: int,
) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    w = np.asarray(weights, dtype=float)
    m = np.asarray(means, dtype=float)
    v = np.asarray(variances, dtype=float)
    scale = float(np.sqrt(np.max(v)))
    ys = np.linspace(float(np.min(m) - half_width * scale), float(np.max(m) + half_width * scale), int(points))
    log_norm = -0.5 * (
        math.log(2.0 * math.pi)
        + np.log(v)[:, None]
        + (ys[None, :] - m[:, None]) ** 2 / v[:, None]
    )
    log_joint = np.log(np.clip(w, 1e-300, None))[:, None] + log_norm
    top = np.max(log_joint, axis=0)
    shifted = np.exp(log_joint - top)
    density = np.exp(top) * np.sum(shifted, axis=0)
    posterior = shifted / np.sum(shifted, axis=0)
    return ys, density, posterior


def _conditional_leaf_and_parent_entropy(
    posterior: np.ndarray,
    means: np.ndarray,
    variances: np.ndarray,
    parent_groups: List[np.ndarray],
    half_width: float,
    points: int,
) -> Tuple[np.ndarray, np.ndarray]:
    scale = float(np.sqrt(np.max(variances)))
    y2 = np.linspace(
        float(np.min(means) - half_width * scale),
        float(np.max(means) + half_width * scale),
        int(points),
    )
    log_norm = -0.5 * (
        math.log(2.0 * math.pi)
        + np.log(variances)[:, None]
        + (y2[None, :] - means[:, None]) ** 2 / variances[:, None]
    )
    log_post = np.log(np.clip(posterior, 1e-300, None))
    log_joint = log_post[:, :, None] + log_norm[:, None, :]
    top = np.max(log_joint, axis=0)
    shifted = np.exp(log_joint - top)
    density = np.exp(top) * np.sum(shifted, axis=0)
    updated = shifted / np.sum(shifted, axis=0)
    leaf_ent = -np.sum(
        np.where(updated > 0.0, updated * np.log(np.clip(updated, 1e-300, None)), 0.0),
        axis=0,
    )
    if parent_groups:
        p_upd = np.stack([np.sum(updated[toks, :, :], axis=0) for toks in parent_groups], axis=0)
        parent_ent = -np.sum(
            np.where(p_upd > 0.0, p_upd * np.log(np.clip(p_upd, 1e-300, None)), 0.0),
            axis=0,
        )
    else:
        parent_ent = np.zeros_like(leaf_ent)
    mass = np.trapezoid(density, y2, axis=1)
    leaf_exp = np.trapezoid(density * leaf_ent, y2, axis=1) / mass
    parent_exp = np.trapezoid(density * parent_ent, y2, axis=1) / mass
    return leaf_exp, parent_exp


def compare_two_round_ontology_policies(
    mixture: LowRankCoherentMixture,
    port_menu: Mapping[str, Mapping[str, object]],
    zeta: float,
    points: int = 141,
    coarse_points: int = 71,
    half_width: float = 7.0,
) -> Dict[str, object]:
    """Quantify best fixed schedule vs adaptive policy (unconstrained and at matched extraction)."""
    from scipy.optimize import linprog

    w = mixture.weights.copy()
    names = list(port_menu.keys())
    parent_groups = list(mixture.indices.parent_tokens_map().values())
    vacuum = np.zeros((2 * mixture.rank, 2 * mixture.rank), dtype=float)
    signal_before = mixture.expected_signal_energy()

    tables: Dict[str, Dict[str, object]] = {}
    for first in names:
        z1 = float(port_menu[first].get("zeta", zeta))
        p1 = np.asarray(port_menu[first]["vector"], dtype=complex)
        p1 = p1 / np.linalg.norm(p1)
        phi1 = float(port_menu[first]["phase"])
        c1 = measured_coupling(mixture.frame, p1)
        m1 = np.array([physical_homodyne(c1, mu, vacuum, z1, phi1)[0] for mu in mixture.mu])
        v1 = np.array([physical_homodyne(c1, mu, vacuum, z1, phi1)[1] for mu in mixture.mu])
        moved1 = low_rank_tap_factor(mixture.frame, p1, z1)
        ret1 = [moved1["R"] @ mu for mu in mixture.mu]
        ext1 = np.array([float(np.real(np.vdot(mu, mu) - np.vdot(mr, mr))) for mu, mr in zip(mixture.mu, ret1)])
        sec: Dict[str, Dict[str, object]] = {}
        ext_tot: Dict[str, np.ndarray] = {}
        rem_tot: Dict[str, np.ndarray] = {}
        for second in names:
            z2 = float(port_menu[second].get("zeta", zeta))
            p2 = np.asarray(port_menu[second]["vector"], dtype=complex)
            p2 = p2 / np.linalg.norm(p2)
            phi2 = float(port_menu[second]["phase"])
            c2 = measured_coupling(moved1["Q"], p2)
            m2 = np.array([physical_homodyne(c2, mr, vacuum, z2, phi2)[0] for mr in ret1])
            v2 = np.array([physical_homodyne(c2, mr, vacuum, z2, phi2)[1] for mr in ret1])
            moved2 = low_rank_tap_factor(moved1["Q"], p2, z2)
            ret2 = [moved2["R"] @ mr for mr in ret1]
            ext2 = np.array([float(np.real(np.vdot(mr, mr) - np.vdot(m2r, m2r))) for mr, m2r in zip(ret1, ret2)])
            sec[second] = {"means": m2, "vars": v2, "idle": z2 >= 1.0 - 1e-15}
            ext_tot[second] = ext1 + ext2
            rem_tot[second] = np.array([
                float(np.real(np.vdot(mu, mu))) - float(ext1[k] + ext2[k])
                for k, mu in enumerate(mixture.mu)
            ])
        tables[first] = {
            "means": m1,
            "vars": v1,
            "idle": z1 >= 1.0 - 1e-15,
            "second": sec,
            "ext": ext_tot,
            "rem": rem_tot,
        }

    lambdas = np.concatenate([np.array([0.0]), np.logspace(-5, 2, 32)])

    def _avg(ys: np.ndarray, dens: np.ndarray, val: np.ndarray) -> float:
        return float(np.trapezoid(dens * val, ys) / np.trapezoid(dens, ys))

    def _lp_best(rows: List[Dict[str, object]], cap: float) -> Dict[str, float]:
        ent = np.array([float(r["leaf_entropy"]) for r in rows])
        ext = np.array([float(r["extracted"]) for r in rows])
        res = linprog(
            ent,
            A_ub=ext.reshape(1, -1),
            b_ub=np.array([float(cap) + 1e-12]),
            A_eq=np.ones((1, len(rows))),
            b_eq=np.array([1.0]),
            bounds=(0.0, 1.0),
            method="highs",
        )
        if not res.success:
            raise RuntimeError(res.message)
        wt = np.asarray(res.x, dtype=float)
        return {
            key: float(sum(wt[i] * float(rows[i][key]) for i in range(len(rows))))
            for key in ("leaf_entropy", "parent_entropy", "within_parent_entropy", "extracted", "remaining")
        }

    def _eval(grid: int) -> Dict[str, object]:
        fixed_rows: List[Dict[str, object]] = []
        adaptive_unconstrained: List[Dict[str, object]] = []
        adaptive_penalized: List[Dict[str, object]] = []
        alpha = {name: idx for idx, name in enumerate(sorted(names))}
        rank_vec = np.array([alpha[n] for n in names])[:, None]
        for first in names:
            tb = tables[first]
            ys, dens, post = _grid_posteriors(w, tb["means"], tb["vars"], half_width, grid)
            leaf_list, par_list, ext_list, rem_list = [], [], [], []
            for second in names:
                lf, pr = _conditional_leaf_and_parent_entropy(
                    post, tb["second"][second]["means"], tb["second"][second]["vars"],
                    parent_groups, half_width, grid,
                )
                ex = post.T @ tb["ext"][second]
                rm = post.T @ tb["rem"][second]
                leaf_list.append(lf)
                par_list.append(pr)
                ext_list.append(ex)
                rem_list.append(rm)
                lf_avg = _avg(ys, dens, lf)
                pr_avg = _avg(ys, dens, pr)
                fixed_rows.append({
                    "first": first,
                    "second": second,
                    "leaf_entropy": lf_avg,
                    "parent_entropy": pr_avg,
                    "within_parent_entropy": lf_avg - pr_avg,
                    "extracted": _avg(ys, dens, ex),
                    "remaining": _avg(ys, dens, rm),
                })
            lf_mat = np.vstack(leaf_list)
            pr_mat = np.vstack(par_list)
            ex_mat = np.vstack(ext_list)
            rm_mat = np.vstack(rem_list)
            cols = np.arange(ys.size)
            for pen in lambdas:
                score = lf_mat + float(pen) * ex_mat
                best = np.min(score, axis=0)
                rk = np.where(np.isclose(score, best), rank_vec, len(names))
                ch = np.argmin(rk, axis=0)
                lf_avg = _avg(ys, dens, lf_mat[ch, cols])
                pr_avg = _avg(ys, dens, pr_mat[ch, cols])
                row = {
                    "first": first,
                    "penalty": float(pen),
                    "leaf_entropy": lf_avg,
                    "parent_entropy": pr_avg,
                    "within_parent_entropy": lf_avg - pr_avg,
                    "extracted": _avg(ys, dens, ex_mat[ch, cols]),
                    "remaining": _avg(ys, dens, rm_mat[ch, cols]),
                }
                adaptive_penalized.append(row)
                if pen == 0.0:
                    picked = np.array(names)[ch]
                    row_u = dict(row)
                    row_u["second_mass"] = {
                        sec_n: float(np.trapezoid(dens * (picked == sec_n), ys) / np.trapezoid(dens, ys))
                        for sec_n in names
                    }
                    adaptive_unconstrained.append(row_u)

        best_fixed = min(fixed_rows, key=lambda r: (r["leaf_entropy"], r["first"], r["second"]))
        best_adapt = min(adaptive_unconstrained, key=lambda r: (r["leaf_entropy"], r["first"]))
        cap = float(best_fixed["extracted"])
        fixed_cap = _lp_best(fixed_rows, cap)
        adapt_cap = _lp_best(adaptive_penalized, cap)
        return {
            "best_fixed": best_fixed,
            "best_adaptive": best_adapt,
            "cap": cap,
            "fixed_capped": fixed_cap,
            "adaptive_capped": adapt_cap,
        }

    fine = _eval(points)
    coarse = _eval(coarse_points)
    unc_gain = float(fine["best_fixed"]["leaf_entropy"] - fine["best_adaptive"]["leaf_entropy"])
    unc_ref = abs(
        unc_gain - float(coarse["best_fixed"]["leaf_entropy"] - coarse["best_adaptive"]["leaf_entropy"])
    )
    cap_gain = float(fine["fixed_capped"]["leaf_entropy"] - fine["adaptive_capped"]["leaf_entropy"])
    cap_ref = abs(
        cap_gain - float(coarse["fixed_capped"]["leaf_entropy"] - coarse["adaptive_capped"]["leaf_entropy"])
    )
    return {
        "signal_energy_before_reads": signal_before,
        "best_fixed": fine["best_fixed"],
        "best_adaptive": fine["best_adaptive"],
        "unconstrained_gain": unc_gain,
        "unconstrained_refinement": unc_ref,
        "extraction_cap": fine["cap"],
        "fixed_at_cap": fine["fixed_capped"],
        "adaptive_at_cap": fine["adaptive_capped"],
        "capped_gain": cap_gain,
        "capped_refinement": cap_ref,
        "capped_benefit_resolved": bool(cap_gain > max(1e-6, 3.0 * cap_ref)),
    }

