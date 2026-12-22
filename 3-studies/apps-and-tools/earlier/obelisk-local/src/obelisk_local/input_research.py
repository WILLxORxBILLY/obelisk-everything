"""Data-only adapters for all seven v6 research directories."""

from . import (
    input_research_codes,
    input_research_cone,
    input_research_cutoff,
    input_research_finite,
    input_research_groups,
    input_research_level,
)

ROUTES = {}
for module in (
    input_research_codes,
    input_research_cone,
    input_research_cutoff,
    input_research_finite,
    input_research_groups,
    input_research_level,
):
    ROUTES.update(module.ROUTES)
