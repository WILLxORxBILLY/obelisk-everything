"""Candidate bit-preserving interval fold; this package is not canon."""

from .interval import (
    BoundaryInterval,
    coarse_grain,
    decode_cut,
    encode_cut,
    field_at,
    gauge_flip,
    masked_encode,
    refine_cut,
    split_share,
    xor,
)

__all__ = [
    "BoundaryInterval", "coarse_grain", "decode_cut", "encode_cut",
    "field_at", "gauge_flip", "masked_encode", "refine_cut", "split_share", "xor",
]
