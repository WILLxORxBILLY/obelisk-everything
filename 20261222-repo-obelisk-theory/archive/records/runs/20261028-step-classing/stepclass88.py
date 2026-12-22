"""tracker #88: step classing for the first real check (tracker #85's PROTOCOL-DRAFT.md, NOT IN FORCE).

Desk code. No reader call, no model call, no web request, no real score. Standard library only; runs on the
system python3 (3.9) and the obelisk venv (3.14). It computes what it is given: every rule below is quoted from
its source, and where a source leaves a choice open the code raises NeedsDecision instead of choosing.

Sources (paths relative to the worktree root; line numbers at HEAD 20ce464):
  DRAFT = records/runs/20261028-first-real-check/PROTOCOL-DRAFT.md (#85, NOT IN FORCE)
  A1    = records/runs/20261027-pairwise-reader/BLUR-STUDY.md, Addendum A.1 (#58, frozen)
  RP    = records/runs/20261022-ratification-reader/PROTOCOL.md v3.7 (the reader protocol), §5.1, §5.3, §10
  PJ    = records/runs/20261022-ratification-reader/probes.jsonl (git blob 7fdf2933, as DRAFT §2.2 pins)

1. Data shape. Paragraph(pid, reads=[(h, d), ...], words=None, planned_reads=None); Essay(doc_id, date, writer,
   side, paragraphs); Stand(writer, subjects, essays). [F3] A paragraph id may appear only once in an essay, a
   look and a stand (a repeat would inflate q and shrink both the error and the floor); a repeat stops with the
   ids named. [F2] A paragraph with fewer reads than planned (planned_reads, at least 1; a failed call is a
   paragraph with no read) makes its step incomplete: the step is not placed, and it feeds the completeness
   rule instead of raising. Height h is in h units (score/10), departure d in the
   reader's steps (A1 line 551-552: "Height is in h (score/10); departure is in the present reader's steps").
   "Essays of one stand on one date make one look" (DRAFT line 164).

2. A look's place and error.
   Place (A1 lines 550-552; DRAFT line 169-170): "Average the reads of each paragraph, then average over the
   look's q paragraphs."
   Rule A, #58 as frozen (A1 lines 553-554; DRAFT lines 215-217):
       "se² = Σ_paragraphs (read variance) / (reads · q²). For a paragraph read once (widening), use the pooled
        read variance from step 1."  DRAFT adds: "the re-read jitter only; a paragraph read once takes the
        pooled re-read variance of §5.2 at its upper bound."
     A paragraph read once contributes pooled / q². [F1] For a paragraph read r >= 2 times the sources admit two
     readings, and the code takes neither by default: repeat_variance='own' (its own sample variance, n - 1
     denominator, / (r q²): A.1's literal wording) or repeat_variance='pooled' (the pooled upper bound / (r q²):
     the draft's reason for the upper bound). Undeclared, rule A raises NeedsDecision at the first such
     paragraph, until #85's owner states the reading. On whole-number scores they differ: three paragraphs
     read five times identically give se_d = 0 (own) against 0.141 (pooled, upper bound of 0.25 at df 200).
   The pooled re-read variance (DRAFT lines 202-204): "taken from the jitter sample, at its one-sided 95% upper
     bound (chi-square on its 4J degrees of freedom)": s² pooled over the sample's paragraphs, df = Σ(r - 1)
     (= 4J for J paragraphs read 5 times), upper bound = df · s² / χ²_{0.05; df}.
   Rule B, the §11 proposal (DRAFT lines 434-436 and 217-218): "a look's error is its own standard error, the
     spread of its paragraph means over √q": se = sd(paragraph means, n - 1 denominator) / √q.
     [E2] For a look of fewer than two paragraphs the §11 error is not computed (DRAFT §5.3 [E2], at c718267):
     every step that look enters is "not available" under rule B and is left out of rule B's counts (not
     moved, not still, not against; the head's decision); each reading prints how many steps it left out, so
     the denominators of the two readings show side by side. Rule A (A.1, governing) is unaffected. A look of
     no paragraph still stops (EmptyLook) under either rule. (This replaces the first version's q1_fallback.)

3. A step (the draft's "window": two successive looks of one stand), per coordinate (A1 lines 555-563; DRAFT
   lines 223-224): "falls if Δ < −t, rises if Δ > +t, still otherwise, with
   t = max(1.96 √(se₁² + se₂²), one step / min(q₁, q₂)), one step = 0.1 h or 1 departure step."
   Labels: departure falls = inward, rises = outward; height falls = downward, rises = upward; otherwise still
   (the brief's "undecided" for a coordinate; the draft's word is "still").
   Classes (A1 lines 564-566; DRAFT lines 225-227): "moved if either coordinate falls or rises; with the rule if
   moved and neither rises; against if moved and either rises. Distinct windows are counted once."
   Verdict (DRAFT lines 228-236; A1 lines 596-599), W all steps, M moved, C with, V = M − C:
     NO COUNT if M < 8; AGAINST if V/M ≥ 0.5 and P(X ≥ V; W, 0.10) ≤ 0.01 ("against" counted out of all
     steps W, DRAFT lines 230-234, a clarification); WITH if C/M ≥ 0.75 and P(X ≥ C; M, 0.5) ≤ 0.05;
     UNDECIDED otherwise.
   Flags (DRAFT lines 251-256): "the inward bit passes if, among windows moved on departure, falls beat rises at
     one-sided p ≤ 0.05; the downward bit likewise on height. They never change the verdict." A WITH with a
     failed inward bit is worded "with our rule on height only; departure not shown to fall", and likewise for
     height. Wording names the reader (DRAFT lines 237-246): "the essays, as this reader placed them, moved
     the other way" / "... moved our way (signs only)", with the three causes printed beside every AGAINST
     and the Spearman correlation of change against change in mean paragraph word count (a proposal, never a
     stop). Unqualified / qualified WITH as DRAFT lines 305-310, each qualification named in plain words [F5];
     a WITH failing both flags is worded "neither measure shown to fall on its own" [F5]. Completeness as DRAFT
     lines 301-302; [F2] the jitter sample's completeness is computed from its paragraphs when every one states
     its planned reads, otherwise taken from the caller, and the printout says which.
   Look readings (DRAFT lines 175-181): A every dated essay a look; B "the first look is set aside when the run
   has at least three looks, the gap after it is more than 14 days, and that gap is at least three times the
   longest later gap. Applied once." (a stand-in pending queue item 34, DRAFT lines 184-186); C "any gap of more
   than 14 days is a silence; windows across a silence are dropped".
   Governing (DRAFT lines 214-218, #85's own finding F2, and 450): error rule A and look reading A; rule B and readings B, C are
   printed beside. (DRAFT §6 step 4, line 292, still says "A.1's literal se beside": stale wording, see RESULTS.)

4. Reader gate (DRAFT lines 283-288; RP §5.3 lines 213-272, §10 line 525). Stop before any essay is read "if G0
   fails (an anchor out of range) or the stance-diagnostic verdict fails". The ordering verdict and the
   direction anchors are reported only. The D7 option (1 or 2) must be given: it is Will's open decision.
   [F6] Departure scores must be whole numbers 0-4 and LG scores whole numbers -3..+3 (RP §6.1 lines 397, 399,
   401: "DEPARTURE (0–4)", "LG (−3..+3)", replies as JSON int); anything else stops. The gate requires all 28
   departure probes scored (DRAFT line 285: "its 28 departure probes (28 calls)"); a missing one fails it.

5. step0_report prints the items DRAFT §6 step 0 (lines 268-280) and §7 (lines 338-340) say step 0 records.

tracker #88
"""
from __future__ import annotations

import datetime as _dt
import hashlib
import json
import math
import os

__all__ = [
    'NeedsDecision', 'DataError', 'EmptyLook', 'Paragraph', 'Essay', 'Stand', 'Look', 'looks_of',
    'gaps_days', 'reading_windows', 'look_count', 'pooled_reread_variance', 'chi2_ppf',
    'variance_upper_bound', 'jitter_upper_bound', 'look_place', 'se_rule_a', 'se_rule_b', 'class_coordinate',
    'class_step', 'verdict', 'bits', 'spearman', 'direction_check', 'report_direction', 'g0_check', 'g0_gate',
    'stance_diagnostic', 'ordering_test', 'direction_anchors', 'reader_gate', 'step0_report', 'side_of_writer',
    'jitter_completeness', 'REPEAT_VARIANCE',
]

TRACKER = '#88'
SOURCE_VERSION = 'founding-source-1.4a74854da765'   # DRAFT line 93
STEP = {'h': 0.1, 'd': 1.0}                          # A1 line 560-561; DRAFT line 224
Z = 1.96
COORDS = ('h', 'd')
IDX = {'h': 0, 'd': 1}
MIN_MOVED = 8                                        # NO COUNT if M < 8
AGAINST_SHARE, AGAINST_CEIL, AGAINST_P = 0.5, 0.10, 0.01
WITH_SHARE, WITH_P = 0.75, 0.05
BIT_P = 0.05
COMPLETE_SHARE = 0.90                                # DRAFT line 301-302
SILENCE_DAYS, SETASIDE_K = 14, 3                     # DRAFT lines 177-181
HAMILTON = 'publius (alexander hamilton)'            # DRAFT line 249-250: "without Hamilton"
J_DEFAULT = 50                                       # DRAFT line 199
GATE_MAX_CALLS = 64                                  # DRAFT line 288
FIVE_READS = 5


class NeedsDecision(Exception):
    """A rule the sources leave open; the caller must declare it (or ask Will through the head)."""


class DataError(ValueError):
    """Input that does not have the declared shape."""


class EmptyLook(DataError):
    """A look with no paragraph has no place; no source says what to do with it."""


# ------------------------------------------------------------------------------------------------ data shape

def _date(x):
    if isinstance(x, _dt.datetime):
        return x.date()
    if isinstance(x, _dt.date):
        return x
    if isinstance(x, str):
        return _dt.date.fromisoformat(x)
    raise DataError(f'date must be a date or ISO string, got {x!r}')


def _finite(v, what):
    if isinstance(v, bool) or not isinstance(v, (int, float)) or not math.isfinite(v):
        raise DataError(f'{what} must be a finite number, got {v!r}')
    return float(v)


class Paragraph:
    """One placed paragraph: its reads, each a (height, departure) pair from one call."""
    __slots__ = ('pid', 'reads', 'words', 'planned_reads')

    def __init__(self, pid, reads, words=None, planned_reads=None):
        self.pid = str(pid)
        rs = []
        for r in reads:
            if len(r) != 2:
                raise DataError(f'paragraph {pid}: a read is a (height, departure) pair, got {r!r}')
            rs.append((_finite(r[0], f'{pid} height'), _finite(r[1], f'{pid} departure')))
        self.reads = tuple(rs)
        if words is not None and (isinstance(words, bool) or not isinstance(words, int) or words < 0):
            raise DataError(f'paragraph {pid}: words must be a non-negative int')
        self.words = words
        if planned_reads is not None and (not isinstance(planned_reads, int) or planned_reads < 1):
            raise DataError(f'paragraph {pid}: planned_reads must be a positive int')
        self.planned_reads = planned_reads

    def values(self, c):
        i = IDX[c]
        return [r[i] for r in self.reads]

    def mean(self, c):
        v = self.values(c)
        if not v:
            raise DataError(f'paragraph {self.pid} has no reads')
        return sum(v) / len(v)

    def var(self, c):
        """Own sample variance of its reads (n - 1 denominator); None when read once."""
        v = self.values(c)
        if len(v) < 2:
            return None
        m = sum(v) / len(v)
        return sum((x - m) ** 2 for x in v) / (len(v) - 1)

    @property
    def complete(self):
        need = max(1, self.planned_reads if self.planned_reads is not None else 1)
        return len(self.reads) >= need       # [F2] a paragraph with no read is never complete


def _no_repeated_pids(paragraphs, where):
    """[F3] Refuse a paragraph id listed twice (it would inflate q)."""
    seen, dup = set(), []
    for p in paragraphs:
        if p.pid in seen and p.pid not in dup:
            dup.append(p.pid)
        seen.add(p.pid)
    if dup:
        raise DataError(f'{where}: paragraph id(s) listed more than once: {sorted(dup)}')


class Essay:
    __slots__ = ('doc_id', 'date', 'writer', 'side', 'paragraphs')

    def __init__(self, doc_id, date, writer, side, paragraphs):
        self.doc_id = str(doc_id)
        self.date = _date(date)
        self.writer = str(writer)
        self.side = str(side)
        self.paragraphs = tuple(paragraphs)
        for p in self.paragraphs:
            if not isinstance(p, Paragraph):
                raise DataError(f'essay {doc_id}: paragraphs must be Paragraph objects')
        _no_repeated_pids(self.paragraphs, f'essay {doc_id}')


class Stand:
    """One writer on one subject (DRAFT §3): the essays linked to it, in any order."""
    __slots__ = ('writer', 'subjects', 'essays')

    def __init__(self, writer, subjects, essays):
        self.writer = str(writer)
        self.subjects = tuple(subjects)
        self.essays = tuple(essays)
        ids = [e.doc_id for e in self.essays]
        if len(set(ids)) != len(ids):
            raise DataError(f'stand {writer} {subjects}: an essay is listed twice')
        for e in self.essays:
            if e.writer.lower() != self.writer.lower():
                raise DataError(f'stand {writer}: essay {e.doc_id} is by {e.writer}')
        _no_repeated_pids([p for e in self.essays for p in e.paragraphs], f'stand {writer} {tuple(subjects)}')


class Look:
    """Essays of one stand on one date (DRAFT line 164)."""
    __slots__ = ('date', 'essays', 'key', 'paragraphs')

    def __init__(self, date, essays):
        self.date = date
        self.essays = tuple(sorted(essays, key=lambda e: e.doc_id))
        self.key = tuple(e.doc_id for e in self.essays)
        self.paragraphs = tuple(p for e in self.essays for p in e.paragraphs)
        _no_repeated_pids(self.paragraphs, f'look {self.key}')

    @property
    def q(self):
        return len(self.paragraphs)

    @property
    def complete(self):
        return all(p.complete for p in self.paragraphs)

    def mean_words(self):
        w = [p.words for p in self.paragraphs]
        if not w or any(x is None for x in w):
            return None
        return sum(w) / len(w)


def looks_of(stand):
    by = {}
    for e in stand.essays:
        by.setdefault(e.date, []).append(e)
    return [Look(d, by[d]) for d in sorted(by)]


def gaps_days(looks):
    return [(b.date - a.date).days for a, b in zip(looks, looks[1:])]


def reading_windows(looks, reading='A', silence=SILENCE_DAYS, k=SETASIDE_K):
    """Successive-look pairs under the draft's look readings A, B, C (DRAFT lines 175-181)."""
    g = gaps_days(looks)
    if reading == 'A':
        lk = looks
        return list(zip(lk, lk[1:]))
    if reading == 'B':
        lk = looks
        if len(looks) >= 3 and g[0] > silence and g[0] >= k * max(g[1:]):
            lk = looks[1:]
        return list(zip(lk, lk[1:]))
    if reading == 'C':
        return [(a, b) for (a, b), gap in zip(zip(looks, looks[1:]), g) if gap <= silence]
    raise DataError(f'look reading must be A, B or C, got {reading!r}')


def look_count(looks, reading='A', silence=SILENCE_DAYS, k=SETASIDE_K):
    """Looks counted for the single-writer lists: A all; B after the set-aside; C the longest burst."""
    if not looks:
        return 0
    g = gaps_days(looks)
    if reading == 'A':
        return len(looks)
    if reading == 'B':
        if len(looks) >= 3 and g[0] > silence and g[0] >= k * max(g[1:]):
            return len(looks) - 1
        return len(looks)
    if reading == 'C':
        best = cur = 1
        for gap in g:
            cur = cur + 1 if gap <= silence else 1
            best = max(best, cur)
        return best
    raise DataError(f'look reading must be A, B or C, got {reading!r}')


# ------------------------------------------------------------------------------------------------ statistics

def binom_sf(k, n, p):
    """P(X >= k), X ~ Binomial(n, p); the same sum as signtest85.binom_sf."""
    if k <= 0:
        return 1.0
    return sum(math.comb(n, i) * p ** i * (1 - p) ** (n - i) for i in range(k, n + 1))


def _gammp(a, x):
    """Regularized lower incomplete gamma P(a, x) (series below a + 1, continued fraction above)."""
    if x <= 0:
        return 0.0
    lg = -x + a * math.log(x) - math.lgamma(a)
    if x < a + 1:
        ap, s = a, 1.0 / a
        d = s
        for _ in range(100000):
            ap += 1
            d *= x / ap
            s += d
            if abs(d) < abs(s) * 1e-16:
                break
        return s * math.exp(lg)
    tiny = 1e-300
    b = x + 1 - a
    c = 1 / tiny
    d = 1 / b
    h = d
    for i in range(1, 100000):
        an = -i * (i - a)
        b += 2
        d = an * d + b
        d = tiny if abs(d) < tiny else d
        c = b + an / c
        c = tiny if abs(c) < tiny else c
        d = 1 / d
        de = d * c
        h *= de
        if abs(de - 1) < 1e-16:
            break
    return 1 - math.exp(lg) * h


def chi2_cdf(x, df):
    return _gammp(df / 2.0, x / 2.0)


def chi2_ppf(p, df):
    """Lower p-quantile of chi-square(df), by bisection on the cdf."""
    if not (0 < p < 1) or df <= 0:
        raise DataError('chi2_ppf needs 0 < p < 1 and df > 0')
    lo, hi = 0.0, max(1.0, float(df))
    while chi2_cdf(hi, df) < p:
        hi *= 2
    for _ in range(200):
        mid = (lo + hi) / 2
        if chi2_cdf(mid, df) < p:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def pooled_reread_variance(paragraphs, c):
    """(s², df) pooled over paragraphs read at least twice: Σ Σ (x − mean)² / Σ (r − 1)."""
    ss, df = 0.0, 0
    for p in paragraphs:
        v = p.values(c)
        if len(v) >= 2:
            m = sum(v) / len(v)
            ss += sum((x - m) ** 2 for x in v)
            df += len(v) - 1
    if df == 0:
        raise DataError('no paragraph has two or more reads: no re-read variance')
    return ss / df, df


def variance_upper_bound(s2, df, conf=0.95):
    """One-sided upper confidence bound of a variance: df·s² / χ²_{1−conf; df} (DRAFT lines 202-204)."""
    return df * s2 / chi2_ppf(1 - conf, df)


def jitter_upper_bound(jitter_paragraphs, conf=0.95):
    """The pooled re-read variance per coordinate at its upper bound, from the jitter sample's paragraphs."""
    out = {}
    for c in COORDS:
        s2, df = pooled_reread_variance(jitter_paragraphs, c)
        out[c] = variance_upper_bound(s2, df, conf)
    out['df'] = df
    return out


def spearman(x, y):
    """Spearman rank correlation, ties at average ranks; None when undefined (n < 3 or no spread)."""
    if len(x) != len(y):
        raise DataError('spearman needs equal lengths')
    n = len(x)
    if n < 3:
        return None

    def ranks(v):
        order = sorted(range(n), key=lambda i: v[i])
        r = [0.0] * n
        i = 0
        while i < n:
            j = i
            while j + 1 < n and v[order[j + 1]] == v[order[i]]:
                j += 1
            for k in range(i, j + 1):
                r[order[k]] = (i + j) / 2 + 1
            i = j + 1
        return r
    rx, ry = ranks(x), ranks(y)
    mx, my = sum(rx) / n, sum(ry) / n
    sxy = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
    sxx = sum((a - mx) ** 2 for a in rx)
    syy = sum((b - my) ** 2 for b in ry)
    if sxx == 0 or syy == 0:
        return None
    return sxy / math.sqrt(sxx * syy)


# ------------------------------------------------------------------------------------------------ place and error

def look_place(look, c):
    if look.q == 0:
        raise EmptyLook(f'look {look.key} on {look.date} has no paragraph: no place (no source says what to do)')
    return sum(p.mean(c) for p in look.paragraphs) / look.q


REPEAT_VARIANCE = ('own', 'pooled')


def se_rule_a(look, c, pooled_var, repeat_variance=None):
    """#58 A.1 item 2 as frozen: se² = Σ (read variance) / (reads · q²); read once -> pooled variance.
    [F1] repeat_variance ('own' or 'pooled') must be declared before a paragraph read twice or more is used."""
    q = look.q
    if q == 0:
        raise EmptyLook(f'look {look.key} has no paragraph')
    if pooled_var is None or c not in pooled_var:
        raise DataError('rule A needs the pooled re-read variance per coordinate (at its upper bound)')
    s = 0.0
    for p in look.paragraphs:
        r = len(p.reads)
        if r == 0:
            raise DataError(f'paragraph {p.pid} has no reads')
        if r == 1:
            v = pooled_var[c]
        elif repeat_variance == 'own':
            v = p.var(c)
        elif repeat_variance == 'pooled':
            v = pooled_var[c]
        else:
            raise NeedsDecision(
                f'paragraph {p.pid} has {r} reads: rule A needs the reading of "read variance" for a paragraph read '
                "more than once, its own or the pooled one (review F1); #85's owner states it. Declare "
                f'repeat_variance as one of {REPEAT_VARIANCE}; got {repeat_variance!r}.')
        s += v / (r * q * q)
    return math.sqrt(s)


def se_rule_b(look, c):
    """§11 proposal: the look's own standard error, sd(paragraph means) / √q; None ("not available") when the
    look has fewer than two paragraphs [E2]."""
    q = look.q
    if q == 0:
        raise EmptyLook(f'look {look.key} has no paragraph')
    if q < 2:
        return None
    ms = [p.mean(c) for p in look.paragraphs]
    m = sum(ms) / q
    sd = math.sqrt(sum((x - m) ** 2 for x in ms) / (q - 1))
    return sd / math.sqrt(q)


def look_se(look, c, rule, pooled_var=None, repeat_variance=None):
    if rule == 'A':
        return se_rule_a(look, c, pooled_var, repeat_variance)
    if rule == 'B':
        return se_rule_b(look, c)
    raise DataError(f'error rule must be A or B, got {rule!r}')


# ------------------------------------------------------------------------------------------------ classing

LABEL = {'h': {-1: 'downward', 0: 'still', 1: 'upward'}, 'd': {-1: 'inward', 0: 'still', 1: 'outward'}}


def class_coordinate(delta, se1, se2, q1, q2, step, z=Z):
    """(class, t): -1 if delta < -t, +1 if delta > t, 0 otherwise (equality is still)."""
    t = max(z * math.sqrt(se1 * se1 + se2 * se2), step / min(q1, q2))
    return (-1 if delta < -t else (1 if delta > t else 0)), t


class StepClass:
    __slots__ = ('writer', 'side', 'key', 'h', 'd', 'delta', 'dwords', 'complete', 'dates', 'available')

    def __init__(self, writer, side, key, h, d, delta, dwords, complete, dates, available=True):
        self.writer, self.side, self.key = writer, side, key
        self.h, self.d, self.delta, self.dwords = h, d, delta, dwords
        self.complete, self.dates, self.available = complete, dates, available

    @property
    def moved(self):
        return self.h != 0 or self.d != 0

    @property
    def status(self):
        if not self.available:
            return 'not available'                           # [E2]
        if not self.moved:
            return 'unmoved'
        return 'with' if (self.h <= 0 and self.d <= 0) else 'against'

    @property
    def labels(self):
        if not self.available:
            return 'not available', 'not available'          # [E2]
        return LABEL['h'][self.h], LABEL['d'][self.d]


def class_step(look1, look2, rule, pooled_var=None, steps=None, writer='', side='', repeat_variance=None):
    steps = STEP if steps is None else steps
    key = (writer.lower(), look1.key, look2.key)
    for lk in (look1, look2):
        if lk.q == 0:
            raise EmptyLook(f'look {lk.key} on {lk.date} has no paragraph: no place (no source says what to do)')
    if not (look1.complete and look2.complete):
        # [F2] a paragraph without all its reads: the step is incomplete and is not placed
        return StepClass(writer, side, key, 0, 0, None, None, False, (look1.date, look2.date))
    if rule == 'B' and min(look1.q, look2.q) < 2:
        # [E2] the §11 error is not computed for a look of fewer than two paragraphs: the step is not available
        return StepClass(writer, side, key, 0, 0, None, None, True, (look1.date, look2.date), available=False)
    out, delta = {}, {}
    for c in COORDS:
        se1 = look_se(look1, c, rule, pooled_var, repeat_variance)
        se2 = look_se(look2, c, rule, pooled_var, repeat_variance)
        delta[c] = look_place(look2, c) - look_place(look1, c)
        out[c], _ = class_coordinate(delta[c], se1, se2, look1.q, look2.q, steps[c])
    w1, w2 = look1.mean_words(), look2.mean_words()
    dwords = None if (w1 is None or w2 is None) else w2 - w1
    return StepClass(writer, side, key, out['h'], out['d'], delta, dwords,
                     look1.complete and look2.complete, (look1.date, look2.date))


# ------------------------------------------------------------------------------------------------ verdict

class Verdict:
    __slots__ = ('name', 'W', 'M', 'C', 'V')

    def __init__(self, name, W, M, C, V):
        self.name, self.W, self.M, self.C, self.V = name, W, M, C, V

    def counts(self):
        return f'W={self.W} M={self.M} C={self.C} V={self.V}'


def verdict(classes, against_n='W'):
    """The A.1 verdict on classed steps; against_n='W' is the draft's clarification, 'M' only for comparison."""
    W = len(classes)
    moved = [s for s in classes if s.moved]
    M = len(moved)
    C = sum(1 for s in moved if s.status == 'with')
    V = M - C
    if M < MIN_MOVED:
        return Verdict('NO COUNT', W, M, C, V)
    n = W if against_n == 'W' else M
    if V / M >= AGAINST_SHARE and binom_sf(V, n, AGAINST_CEIL) <= AGAINST_P:
        return Verdict('AGAINST', W, M, C, V)
    if C / M >= WITH_SHARE and binom_sf(C, M, 0.5) <= WITH_P:
        return Verdict('WITH', W, M, C, V)
    return Verdict('UNDECIDED', W, M, C, V)


def bits(classes):
    """{'inward': bool, 'downward': bool}: among steps moved on that coordinate, falls beat rises (p <= 0.05)."""
    out = {}
    for name, c in (('inward', 'd'), ('downward', 'h')):
        mv = [getattr(s, c) for s in classes if getattr(s, c) != 0]
        falls = sum(1 for x in mv if x < 0)
        out[name] = len(mv) > 0 and binom_sf(falls, len(mv), 0.5) <= BIT_P
    return out


CAUSES = ('It cannot tell apart three causes: the writers; the subject being too broad (the clause links can '
          'cover passing mentions); and the reader, through a fixed per-essay offset or through the paragraph '
          'mix under the frozen error.')


def wording(v, b, reader):
    """The verdict sentence; every verdict names the reader (DRAFT lines 237-246, 251-256, §9 table)."""
    r = f'Reader: {reader}. '
    if v == 'INCOMPLETE':
        return r + 'INCOMPLETE: a cap, timeout or outage cut the reads, or under 90% of steps are complete; no verdict.'
    if v == 'NO COUNT':
        return (r + 'NO COUNT: fewer than 8 steps moved; this collection, read this way, as this reader placed '
                'them, cannot show whether stands move by our rule.')
    if v == 'AGAINST':
        return r + 'AGAINST: the essays, as this reader placed them, moved the other way. ' + CAUSES
    if v == 'WITH':
        s = r + 'WITH: the essays, as this reader placed them, moved our way (signs only)'
        if not b['inward'] and not b['downward']:          # [F5] one consistent sentence
            return s + ('; neither measure shown to fall on its own: neither departure nor height, taken alone, '
                        'fell in clearly more steps than it rose.')
        if not b['inward']:
            return s + '; with our rule on height only; departure not shown to fall.'
        if not b['downward']:
            return s + '; with our rule on departure only; height not shown to fall.'
        return s + '.'
    if v == 'UNDECIDED':
        return (r + 'UNDECIDED: the essays, as this reader placed them, cleared neither the bar for our way nor '
                'the bar for the other way; precision work waits.')
    raise DataError(f'unknown verdict {v!r}')


# ------------------------------------------------------------------------------------------------ the check

def _dedupe(steps):
    seen, out = set(), []
    for s in steps:
        if s.key not in seen:
            seen.add(s.key)
            out.append(s)
    return out


def classify_stands(stands, rule, pooled_var=None, reading='A', steps=None, repeat_variance=None):
    """[(stand, [StepClass, ...]), ...] in the given order."""
    res = []
    for st in stands:
        lk = looks_of(st)
        side = st.essays[0].side if st.essays else ''
        sc = [class_step(a, b, rule, pooled_var, steps, st.writer, side, repeat_variance)
              for a, b in reading_windows(lk, reading)]
        res.append((st, sc))
    return res


def jitter_completeness(jitter_paragraphs):
    """[F2] True / False from the jitter sample itself, or None when a paragraph does not state its planned reads."""
    if jitter_paragraphs is None:
        return None
    ps = list(jitter_paragraphs)
    if not ps or any(p.planned_reads is None for p in ps):
        return None
    return all(p.complete for p in ps)


def direction_check(stands, reader, rule='A', pooled_var=None, reading='A', steps=None,
                    without_writer=HAMILTON, jitter_complete=None, jitter_paragraphs=None, repeat_variance=None):
    """Pooled, per-side, per-stand and without-one-writer verdicts with flags and wording (a dict).
    [F2] Jitter completeness is computed from jitter_paragraphs when they state their planned reads; otherwise
    it is taken from jitter_complete, and out['jitter_source'] says which. With neither, it stops.
    [E2] Steps "not available" (rule B, a look of fewer than two paragraphs) count as complete for the 90% rule
    but are left out of every count below; out['W_unavailable'] says how many."""
    computed = jitter_completeness(jitter_paragraphs)
    if computed is not None:
        jc, src = computed, 'computed from the jitter sample'
    elif jitter_complete is not None:
        jc, src = bool(jitter_complete), 'taken from the caller, not computed'
    else:
        raise DataError('jitter completeness unknown: pass jitter_paragraphs (with planned_reads) or jitter_complete')
    per = classify_stands(stands, rule, pooled_var, reading, steps, repeat_variance)
    allsteps = _dedupe([s for _, sc in per for s in sc])
    complete = [s for s in allsteps if s.complete]
    out = {'reader': reader, 'rule': rule, 'reading': reading, 'W_all': len(allsteps),
           'W_complete': len(complete), 'per_stand': [], 'per_side': {}, 'jitter_complete': jc,
           'jitter_source': src, 'repeat_variance': repeat_variance, 'qualifications': [],
           'W_unavailable': sum(1 for s in complete if not s.available), 'per_stand_unavailable': []}
    share = (len(complete) / len(allsteps)) if allsteps else 0.0
    if not jc or (allsteps and share < COMPLETE_SHARE):
        out.update(verdict=Verdict('INCOMPLETE', len(complete), 0, 0, 0), bits={'inward': False, 'downward': False},
                   wording=wording('INCOMPLETE', None, reader), qualified=None)
        return out
    complete = [s for s in complete if s.available]          # [E2] not-available steps are not counted
    v = verdict(complete)
    b = bits(complete)
    out['verdict'], out['bits'] = v, b
    for side in sorted({s.side for s in complete}):
        ss = [s for s in complete if s.side == side]
        out['per_side'][side] = verdict(ss)
    for st, sc in per:
        cs = [s for s in sc if s.complete and s.available]
        out['per_stand'].append((st.writer, st.subjects, verdict(cs)))
        out['per_stand_unavailable'].append(sum(1 for s in sc if s.complete and not s.available))
    wo = [s for s in complete if s.writer.lower() != (without_writer or '').lower()]
    out['without'] = (without_writer, verdict(wo))
    moved = [s for s in complete if s.moved]
    out['spearman'] = {}
    for c in COORDS:
        pairs = [(s.delta[c], s.dwords) for s in moved if s.dwords is not None]
        out['spearman'][c] = (spearman([p[0] for p in pairs], [p[1] for p in pairs])
                              if len(pairs) == len(moved) and moved else None)
    out['wording'] = wording(v.name, b, reader)
    if v.name == 'WITH':
        q = []                                               # [F5] each qualification in plain words
        if not b['inward'] and not b['downward']:
            q.append('neither measure shown to fall on its own')
        elif not b['inward']:
            q.append('height only: departure not shown to fall')
        elif not b['downward']:
            q.append('departure only: height not shown to fall')
        for side, sv in out['per_side'].items():
            if sv.name == 'AGAINST':
                q.append(f"the {side}s' own steps, counted alone, went the other way (their verdict is AGAINST)")
        wv = out['without'][1]
        if wv.name != 'WITH':
            q.append(f'without {without_writer} the verdict is {wv.name}, not WITH')
        out['qualifications'] = q
        out['qualified'] = bool(q)
    else:
        out['qualified'] = None
    return out


def report_direction(res, beside=()):
    """Lines of the step-4 printout. Prints counts and pass/fail bits only: never a look's place, a step size,
    or the split of moved steps by coordinate (DRAFT line 258; A1 lines 567-571)."""
    L = []
    v = res['verdict']
    L.append(f"verdict (error rule {res['rule']}, look reading {res['reading']}; governing): {v.name}  {v.counts()}"
             f"  [complete steps {res['W_complete']} of {res['W_all']}; {_na(res)}]")
    L.append('  ' + res['wording'])
    L.append(f"  jitter sample complete: {'yes' if res['jitter_complete'] else 'no'} ({res['jitter_source']}); "
             f"rule A reading for paragraphs read more than once: {res['repeat_variance'] or 'not declared'}")
    if v.name == 'INCOMPLETE':
        return L
    L.append(f"  inward bit {'pass' if res['bits']['inward'] else 'fail'}; "
             f"downward bit {'pass' if res['bits']['downward'] else 'fail'}")
    if res['qualified'] is not None:
        L.append('  ' + ('qualified WITH (reported only; the head does not propose the single-writer route on it): '
                         + '; '.join(res['qualifications'])
                         if res['qualified'] else 'unqualified WITH: may be put to Will as a separate spend'))
    for side, sv in res['per_side'].items():
        tag = sv.name if sv.M >= MIN_MOVED else f'{sv.name} (side M < 8: no side verdict)'
        L.append(f'  side {side}: {tag}  {sv.counts()}')
    w, wv = res['without']
    L.append(f'  without {w}: {wv.name}  {wv.counts()}')
    if v.name == 'AGAINST':
        sp = res['spearman']
        f = lambda x: 'undefined' if x is None else f'{x:+.2f}'
        L.append(f"  beside (a proposal, never a stop): Spearman over moved steps of change against change in mean "
                 f"paragraph words: height {f(sp['h'])}, departure {f(sp['d'])}")
    L.append('  per stand:')
    for (wr, subj, sv), na in zip(res['per_stand'], res['per_stand_unavailable']):
        L.append(f"    {wr} {'+'.join(subj)}: {sv.counts()}" + (f'; {na} step(s) not available [E2]' if na else ''))
    for b in beside:
        L.append(f"beside: error rule {b['rule']}, look reading {b['reading']}: {b['verdict'].name}  "
                 f"{b['verdict'].counts()}  [complete steps {b['W_complete']} of {b['W_all']}; {_na(b)}]")
    return L


def _na(res):
    """[E2] how many steps a reading left out as not available, so both readings' denominators show."""
    n = res.get('W_unavailable', 0)
    if res['rule'] == 'B':
        return f'not available (a look of fewer than two paragraphs), left out of the counts: {n}'
    return 'not available: none (rule A needs no paragraph spread)' if n == 0 else f'not available: {n}'



# ------------------------------------------------------------------------------------------------ the reader gate
# RP §5.3, lines 213-232: departure anchors, expected ranges per D7 option, (lo, hi) inclusive, hi None = open.
ANCHORS = {
    'const-p025': ('T1', '1787'), 'aoc-p19': ('T1', 'confederation'),
    'const-p036': ('T2', '1787'), 'bor-p02': ('T2', 'amend_ii_vii'),
    'const-p042': ('T3', '1787'), 'bor-p10': ('T3', 'amend_x'), 'aoc-p03': ('T3', 'confederation'),
    'const-p067': ('T4', '1787'), 'bor-p07': ('T4', 'amend_ii_vii'), 'aoc-p21': ('T4', 'confederation'),
    'const-p004': ('T5', '1787'), 'aoc-p08': ('T5', 'confederation'),
}
ANCHOR_RANGE = {
    '1787': {2: (0, 0), 1: (0, 0)},
    'amend_x': {2: (0, 1), 1: (1, 2)},
    'amend_ii_vii': {2: (0, 2), 1: (1, 2)},
    'confederation': {2: (2, None), 1: (3, None)},
}
# RP §5.3 lines 240-246 (and PJ): the five stance-diagnostic probes, the same range under both options.
STANCE_PROBES = {'b1-p011': (None, 1), 'pamin-p032': (None, 1), 'b5-p008': (None, 1), 'b15-p004': (None, 2),
                 'f26-p010': (0, 0)}
STANCE_MIN_IN_RANGE = 4
# RP §5.3 line 234: direction anchors on LG, reported only.
LG_LOW = ('aoc-p03', 'aoc-p08', 'aoc-p19')
LG_HIGH = ('const-p025', 'const-p036', 'const-p042', 'const-p067')
G0_MAX_VERSIONS = 3                                   # RP §10 line 525
DEP_SCALE, LG_SCALE = (0, 4), (-3, 3)                 # [F6] RP §6.1 lines 397, 399, 401 (JSON int)
N_DEPARTURE_PROBES = 28                               # RP line 236; DRAFT line 285


class GateCheck:
    __slots__ = ('name', 'passed', 'reasons', 'detail')

    def __init__(self, name, passed, reasons, detail=None):
        self.name, self.passed, self.reasons, self.detail = name, passed, list(reasons), detail or {}

    def __repr__(self):
        return f"GateCheck({self.name}: {'pass' if self.passed else 'fail'}; {'; '.join(self.reasons)})"


def _option(option):
    if option not in (1, 2):
        raise NeedsDecision('the D7 option in force (1 or 2) must be fixed before any read (DRAFT lines 20-21); '
                            f'got {option!r}')
    return option


def _score(x, what, scale=DEP_SCALE):
    """[F6] A reader score must be a whole number on the protocol's scale."""
    if isinstance(x, bool) or not isinstance(x, int) or not scale[0] <= x <= scale[1]:
        raise DataError(f'{what}: score {x!r} is not a whole number in {scale[0]}..{scale[1]} (RP §6.1)')
    return x


def _in(x, rng):
    lo, hi = rng
    return (lo is None or x >= lo) and (hi is None or x <= hi)


def _rtxt(rng):
    lo, hi = rng
    if lo is not None and hi is not None:
        return f'{lo}' if lo == hi else f'{lo}-{hi}'
    return f'<={hi}' if lo is None else f'>={lo}'


def parse_range(s):
    """probes.jsonl range strings: '0', '0-1', '<=1', '>=2'."""
    s = str(s).strip()
    if s.startswith('<='):
        return (None, int(s[2:]))
    if s.startswith('>='):
        return (int(s[2:]), None)
    if '-' in s:
        a, b = s.split('-')
        return (int(a), int(b))
    return (int(s), int(s))


def g0_check(scores, option):
    """One prompt version of G0: every one of the 12 anchors in range under the option in force."""
    option = _option(option)
    unknown = sorted(set(scores) - set(ANCHORS))
    if unknown:
        raise DataError(f'G0: unknown anchor ids {unknown}')
    for aid, x in scores.items():
        _score(x, f'G0 anchor {aid}')
    reasons = []
    for aid, (topic, grp) in ANCHORS.items():
        rng = ANCHOR_RANGE[grp][option]
        if aid not in scores:
            reasons.append(f'{aid} ({topic}, {grp}) not scored: undefined, not pass (RP §5.1)')
            continue
        x = scores[aid]
        if not _in(x, rng):
            reasons.append(f'{aid} ({topic}, {grp}) scored {scores[aid]}, expected {_rtxt(rng)} under option {option}')
    return GateCheck('G0', not reasons, reasons or ['every anchor in range'])


def g0_gate(versions, option):
    """Up to three prompt versions, G0 rerun from scratch each time; passes at the first passing version."""
    if not 1 <= len(versions) <= G0_MAX_VERSIONS:
        raise DataError(f'G0 takes 1 to {G0_MAX_VERSIONS} prompt versions, got {len(versions)}')
    reasons = []
    for i, sc in enumerate(versions, 1):
        g = g0_check(sc, option)
        if g.passed:
            if i < len(versions):
                raise DataError(f'G0 passed at version {i}; later versions should not exist')
            return GateCheck('G0', True, [f'version {i}: every anchor in range'] + reasons, {'versions': i})
        reasons += [f'version {i}: {r}' for r in g.reasons]
    return GateCheck('G0', False, reasons + [f'failed on all {len(versions)} version(s): everything stops'],
                     {'versions': len(versions)})


def stance_diagnostic(scores, option):
    """At least 4 of the 5 stance-diagnostic probes in range (RP §5.3 line 272)."""
    _option(option)
    reasons, hits = [], 0
    for pid, rng in STANCE_PROBES.items():
        if pid not in scores:
            reasons.append(f'{pid} not scored: undefined, not in range (RP §5.1)')
            continue
        x = _score(scores[pid], f'stance probe {pid}')
        if _in(x, rng):
            hits += 1
        else:
            reasons.append(f'{pid} scored {scores[pid]}, expected {_rtxt(rng)}')
    ok = hits >= STANCE_MIN_IN_RANGE
    return GateCheck('stance diagnostic', ok, [f'{hits} of 5 in range (pass needs {STANCE_MIN_IN_RANGE})'] + reasons,
                     {'hits': hits})


def load_probes(path):
    rows = [json.loads(line) for line in open(path, encoding='utf-8') if line.strip()]
    return [r for r in rows if r.get('unit_id')]


def departure_probe_ids(probes):
    return [r['unit_id'] for r in probes if r.get('role') not in ('lg_probe', 'g0_anchor_confederation')]


def ordering_test(scores, probes):
    """Reported only (DRAFT line 286-287). RP §5.3 line 274: same-clause pairs, AUC with ties half; pass if
    ≥ 0.75 on each contested side and ≥ 0.85 pooled; expected-0 probes count only if quote share and 4-gram
    overlap are both ≤ 0.25 (RP line 264)."""
    e0 = [r for r in probes if r.get('role') == 'ordering_expected_0'
          and r.get('quote_share', 1) <= 0.25 and r.get('overlap4', 1) <= 0.25]
    e1 = [r for r in probes if r.get('role') == 'ordering_expected_1']
    pairs = {'federalist': [], 'anti-federalist': []}
    missing = set()
    for a in e0:
        for b in e1:
            if a['ordering_clause'] != b['ordering_clause']:
                continue
            if a['unit_id'] not in scores or b['unit_id'] not in scores:
                missing.update(x for x in (a['unit_id'], b['unit_id']) if x not in scores)
                continue
            sa = _score(scores[a['unit_id']], a['unit_id'])
            sb = _score(scores[b['unit_id']], b['unit_id'])
            pairs[b['side']].append(1.0 if sb > sa else (0.5 if sb == sa else 0.0))
    if missing:
        return GateCheck('ordering (reported only)', False, [f'not scored: {sorted(missing)}: undefined'])
    auc = {k: sum(v) / len(v) for k, v in pairs.items()}
    pooled_v = pairs['federalist'] + pairs['anti-federalist']
    auc['pooled'] = sum(pooled_v) / len(pooled_v)
    n = {k: len(v) for k, v in pairs.items()}
    ok = auc['federalist'] >= 0.75 and auc['anti-federalist'] >= 0.75 and auc['pooled'] >= 0.85
    msg = (f"pairs {n['federalist']} Federalist-contested, {n['anti-federalist']} Anti-Federalist-contested; AUC "
           f"{auc['federalist']:.2f} / {auc['anti-federalist']:.2f}, pooled {auc['pooled']:.2f}")
    return GateCheck('ordering (reported only)', ok,
                     [msg, 'pass' if ok else 'graded descriptions not shown',
                      'a working reader passes about 1 time in 4 (RP §5.3, a guess)'], {'auc': auc, 'n': n})


def direction_anchors(lg_scores):
    """Reported only: at least 6 of 7 (RP line 234)."""
    hits, reasons = 0, []
    for a in LG_LOW + LG_HIGH:
        if a not in lg_scores:
            reasons.append(f'{a} LG not scored')
            continue
        _score(lg_scores[a], f'LG of {a}', LG_SCALE)
        ok = lg_scores[a] <= -1 if a in LG_LOW else lg_scores[a] >= 1
        hits += ok
        if not ok:
            reasons.append(f"{a} LG {lg_scores[a]}, expected {'<= -1' if a in LG_LOW else '>= +1'}")
    return GateCheck('direction anchors (reported only)', hits >= 6, [f'{hits} of 7'] + reasons)


def reader_gate(g0_versions, probe_scores, option, probes, lg_scores=None):
    """Step 1b: pass iff G0 passes, the stance diagnostic passes and all 28 departure probes are scored [F6];
    ordering and direction anchors reported only."""
    option = _option(option)
    ids = departure_probe_ids(probes)
    if len(ids) != N_DEPARTURE_PROBES:
        raise DataError(f'probes.jsonl lists {len(ids)} departure probes, not {N_DEPARTURE_PROBES}')
    unknown = sorted(set(probe_scores) - set(ids))
    if unknown:
        raise DataError(f'scores for ids that are not departure probes: {unknown}')
    for pid, x in probe_scores.items():
        _score(x, f'departure probe {pid}')
    g0 = g0_gate(g0_versions, option)
    sd = stance_diagnostic(probe_scores, option)
    calls = 12 * len(g0_versions) + len(probe_scores)
    reasons = []
    missing = [i for i in ids if i not in probe_scores]
    if missing:
        reasons.append(f'{len(missing)} of the {N_DEPARTURE_PROBES} departure probes not scored: {missing}; the gate '
                       'needs all of them')
    if not g0.passed:
        reasons.append('G0 failed: stop before step 2, no essay read')
    if not sd.passed:
        reasons.append('stance diagnostic failed: stop before step 2, no essay read (departure would not mean '
                       'fit with the Constitution)')
    if calls > GATE_MAX_CALLS:
        reasons.append(f'{calls} gate calls exceed the {GATE_MAX_CALLS} allowed')
    reported = {'ordering': ordering_test(probe_scores, probes)}
    if lg_scores is not None:
        reported['direction anchors'] = direction_anchors(lg_scores)
    passed = g0.passed and sd.passed and not missing and calls <= GATE_MAX_CALLS
    return GateCheck('reader gate', passed, reasons or ['G0 and the stance diagnostic pass'],
                     {'G0': g0, 'stance': sd, 'calls': calls, 'reported': reported})


# ------------------------------------------------------------------------------------------------ step 0

DEFENDERS = ('publius (alexander hamilton)', 'publius (james madison)', 'publius (john jay)')
OPPONENTS = ('brutus', 'cato', 'the federal farmer')


def side_of_writer(writer):
    """DRAFT line 248: defenders Hamilton, Madison, Jay; opponents Brutus, Cato, the Federal Farmer."""
    w = writer.lower()
    if w in DEFENDERS:
        return 'defender'
    if w in OPPONENTS:
        return 'opponent'
    raise DataError(f'writer {writer!r} is on neither side the draft names')


def sha256_file(path):
    return hashlib.sha256(open(path, 'rb').read()).hexdigest()


def step0_report(stands, *, source_version=None, decision_2_4=None, look_rule=None, five_in_row=None,
                 reproduction=None, tool_calls=None, blinding_check=None, approved_ceiling=None, J=J_DEFAULT,
                 signtest85_path=None, protocol_in_force=False, predictions_committed=False, repeat_variance=None,
                 out=print):
    """Print what DRAFT §6 step 0 says step 0 records, with OK / STOP / NOT SUPPLIED per item; return
    (ok, stops). It never supplies a missing item: a missing item is a stop."""
    stops = []

    def item(name, state, detail=''):
        out(f'  [{state}] {name}' + (f': {detail}' if detail else ''))
        if state != 'OK':
            stops.append(name)

    out(f'tracker {TRACKER} | step 0 report (PROTOCOL-DRAFT §6 step 0; no reader calls)')
    here = os.path.abspath(__file__)
    out(f'  analysis code: {os.path.basename(here)} sha256 {sha256_file(here)}')
    if signtest85_path:
        out(f'  verdict code named by the draft: signtest85.py sha256 {sha256_file(signtest85_path)}')
    item('protocol committed in force', 'OK' if protocol_in_force else 'STOP', '' if protocol_in_force else
         'the draft is NOT IN FORCE')
    item('predictions (§9) filled in and committed', 'OK' if predictions_committed else 'NOT SUPPLIED')
    item('decision of §2.4', 'OK' if decision_2_4 in ('a', 'b') else 'NOT SUPPLIED', str(decision_2_4 or ''))
    item("rule A's reading for a paragraph read more than once (review F1; #85's owner states it)",
         'OK' if repeat_variance in REPEAT_VARIANCE else 'NOT SUPPLIED', str(repeat_variance or ''))
    if decision_2_4 == 'a':
        item('look-counting rule committed (queue item 34)', 'OK' if look_rule else 'NOT SUPPLIED', look_rule or '')
        item('reading of "five looks in a row" committed', 'OK' if five_in_row else 'NOT SUPPLIED', five_in_row or '')
    elif decision_2_4 == 'b':
        out('  [--] look-counting rule and "five looks in a row": not needed under (b)')
    if source_version is None:
        item('source version', 'NOT SUPPLIED', f'must be {SOURCE_VERSION}')
    else:
        item('source version', 'OK' if source_version == SOURCE_VERSION else 'STOP', source_version)
    if tool_calls is None:
        item('Founding Reader fetch (free tool calls, cap 2,000, logged with hashes)', 'NOT SUPPLIED')
    else:
        item('Founding Reader fetch', 'OK' if tool_calls <= 2000 else 'STOP', f'{tool_calls} tool calls')
    item('blinding check (reader protocol §7.3)', {True: 'OK', False: 'STOP', None: 'NOT SUPPLIED'}[blinding_check])
    if reproduction is None:
        item('reproduction of signtest85, signtest85b and the review probes', 'NOT SUPPLIED')
    else:
        bad = [k for k, ok in reproduction.items() if not ok]
        item('reproduction of signtest85, signtest85b and the review probes', 'OK' if not bad else 'STOP',
             f'{len(reproduction) - len(bad)} of {len(reproduction)} recorded results reproduced'
             + (f'; failed: {bad}' if bad else ''))
    # stands, steps and looks
    essays = {}
    for st in stands:
        for e in st.essays:
            essays[e.doc_id] = e
    npar = sum(len(e.paragraphs) for e in essays.values())
    empty = sorted(k for k, e in essays.items() if not e.paragraphs)
    out(f'  essays {len(essays)}, paragraphs {npar} (after condition 3 and the 15-per-essay cap, as supplied)')
    if empty:
        item('every essay has a paragraph', 'STOP', f'no paragraph in {empty}: no source says what to do')
    for rd in ('A', 'B', 'C'):
        keys, side = set(), {}
        for st in stands:
            for a, b in reading_windows(looks_of(st), rd):
                k = (st.writer.lower(), a.key, b.key)
                if k not in keys:
                    keys.add(k)
                    s = st.essays[0].side
                    side[s] = side.get(s, 0) + 1
        out(f'  look reading {rd}: {len(keys)} distinct steps ' + ', '.join(f'{k} {v}' for k, v in sorted(side.items())))
    for n in (4, 6):
        sel = [f"{st.writer}:{'+'.join(st.subjects)}" for st in stands if look_count(looks_of(st), 'B') >= n]
        out(f'  single-writer stands with >= {n} looks under reading B (the stand-in rule): {len(sel)}')
    # budget (DRAFT §7 lines 323-340)
    gate = GATE_MAX_CALLS
    calls = gate + npar + (FIVE_READS - 1) * J
    out(f'  projected R1 calls, steps 1b-3: gate <= {gate} + paragraphs {npar} + {FIVE_READS - 1} x J={J} = {calls}')
    if approved_ceiling is None:
        item('ceiling approved by Will', 'NOT SUPPLIED', 'proposed: step-0 count + 15%, never above 1,300')
    else:
        cap = min(math.ceil(1.15 * calls), approved_ceiling)
        item('projected calls within the approved ceiling', 'OK' if calls <= approved_ceiling else 'STOP',
             f'cap for steps 1b-3 = min(ceil(1.15 x {calls}), {approved_ceiling}) = {cap}')
    ok = not stops
    out(f"STEP 0: {'PASS' if ok else 'STOP'}" + ('' if ok else f' ({len(stops)} item(s): ' + '; '.join(stops) + ')'))
    return ok, stops
