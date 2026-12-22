#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Write theory/superseded-pictures.json (tracker #229). Agent-written by ratchet, 2026-11-14.

The file is data for .github/scripts/check_baseline.py. This builder exists so the regular expressions are written once
in Python (no hand-escaped JSON); its output is committed and the check reads only the JSON. Rerun after editing:
    python3 records/runs/20261114-baseline-check/tools/build_pictures.py
Every ruling key and quote below is verified against theory/APPROVALS.jsonl by the check itself on every run, and every
"replaced_by" sentence against theory/CURRENT-POSITION.md; nothing here is pinned by hash, count or line.
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]

N = r"(?:\s+\w+){0,3}"  # up to three words

PICTURES = [
    {
        "id": "cells-move",
        "name": "cells that move or travel",
        "rulings": [
            {"key": "W-090", "quote": 'cell is "a fixed place"'},
            {"key": "W-105", "quote": "a cell is the same point at every moment"},
        ],
        "replaced_by": "A cell is located at a point outside the cone with coordinates on the three axes, the same point "
                       "at every moment at which it is present.",
        "patterns": [
            r"\b(?:moves?|moved|moving)\s+(?:the\s+|its\s+|those\s+)?cells?\b",
            r"\bcells?(?:\s+(?:it|that|which|they))?\s+(?:\w+\s+)?(?:moves?|moving|travel(?:s|s?led|s?ling|ed|ing)?|drift(?:s|ed|ing)?)\b",
            r"\bcells?\s+(?:were|are|is)\s+pictured\s+as\s+travel",
            r"\b(?:one|1)\s+(?:point|position|place)?\s*(?:per\s+cell\s+)?per\s+moment\b",
            r"\b(?:may|can|could|might)\s+(?:both\s+)?(?:differ|change|vary)\s+(?:between|across|from)\s+(?:one\s+)?moments?\b",
            r"\bdifferent\s+heights\s+at\s+different\s+moments\b",
            r"\bcell'?s?\s+current\s+(?:height|position|direction|azimuth|point|place)\b",
            r"\bat\s+the\s+cell'?s\s+current\b",
            r"\bturned\s+cell\b",
            r"\ba\s+turn\s+is\s+a\s+live\s+case\b",
            r"\bidentity\b[^.;]{0,30}?\bby\s+label\b",
            r"\bmoved\s+in\s*/\s*moved\s+out\b",
            {"re": r"\bhow\s+cells\s+move\b", "negation_guard": False},
            r"\bcells?\s+(?:ceased|appeared|drew\s+in)\b",
            r"\btilt\s+rose\b",
            r"\bmotion\s+along\s+a\s+ray\s+from\s+\$?A\b",
            r"\b(?:height|azimuth|direction)\s+(?:and\s+(?:azimuth|direction)\s+)?(?:is|are)\s+free\b",
            r"\bazimuth\s+free\b",
            r"\bditching\s+the\s+fixity\b",
            r"\bwithdrawal\s+of\s+height\s+and\s+azimuth\s+fixity\b",
            r"\b(?:position|point|place)\s+(?:of\s+a\s+cell\s+)?(?:may|can)\s+differ\b",
        ],
    },
    {
        "id": "expression-as-cell",
        "name": "\"expression\" used as another word for \"cell\" (or as a unit)",
        "rulings": [
            {"key": "W-093", "quote": "expression is the word for what sits in the space"},
        ],
        "replaced_by": "expression is still the word for what sits in the space. \"cell\" is the unit of space.",
        "patterns": [
            r"\bexpressions?\b[^.;]{0,40}?\b(?:is|are|as)\s+(?:the|a|an)\s+(?:\w+\s+)?units?\b",
            r"\bexpressions?\b[^.;]{0,60}?\breads?\s+(?:as\s+)?[\"“]?(?:the\s+)?(?:observed\s+)?cells?\b",
            r"\bwhere\s+it\s+reads\s+[\"“](?:the\s+observed\s+)?cells?\b",
            r"\bexpressions?\s*\((?:i\.e\.,?\s*|that\s+is,?\s*)?(?:the\s+)?cells?\)",
            r"\bcells?\s*\((?:i\.e\.,?\s*|or\s+|formerly\s+)?(?:the\s+)?expressions?\)",
            r"\bexpressions?\s*/\s*cells?\b",
            r"\bcells?\s*/\s*expressions?\b",
            r"\bexpressions?,?\s+(?:i\.e\.|that\s+is),?\s+cells?\b",
            r"\bexpressions?\s+(?:is|are|means?)\s+(?:a\s+|the\s+)?cells?\b",
            # "a cell is an expression" asserts it; "what sits at a cell is expression" is the approved statement.
            r"(?<!\bat\sa\s)(?<!\bat\s)(?<!\bat\sthe\s)(?<!\bat\seach\s)(?<!\bat\severy\s)\bcells?\s+(?:is|are)\s+"
            r"(?:an?\s+|the\s+)?expressions?\b",
            r"\bexpression\s+is\s+how\s+content\b",
            r"\b(?:Expression|Content)\s+(?:node|unit)\b",
            r"`Expression`",
            r"\bpresent-cell\s+projection\b",
            r"\bthe\s+cells\s+present\s+at\s+the\s+moment\b",
            r"\bobserved\s+cells\b",
            r"\bcarried\s+(?:over\s+)?to\s+cells\b",
            r"\bthe\s+place\s+expressions\s+had\b",
            r"\bcells?\s+(?:may|can|might)\s+sit\b",
            r"\bthe\s+(?:observed|placed)\s+expressions\s+(?:are|as)\s+(?:the\s+)?(?:units|occupants)\b",
        ],
    },
    {
        "id": "content-fills",
        "name": "content that fills a place (content as a thing in the theory)",
        "rulings": [
            {"key": "W-105", "quote": "there is no more \"content\""},
            {"key": "W-090", "quote": "who ever said fills?"},
        ],
        "replaced_by": "there is no more \"content\". Content is newtonian physics thinking. the space exists or does not. "
                       "the space may have expression.",
        "patterns": [
            r"\bcontent\s+(?:occupies|fills|filling|is\s+expressed|manifests|has\s+a\s+state|fixes|is\s+compatible|"
            r"is\s+stateless|that\s+is\s+not\s+expressed)\b",
            r"\bwhat\s+fills\b",
            r"\b(?:fill|fills|filled|filling)\s+(?:the\s+|a\s+|an\s+|its\s+|that\s+|each\s+)?(?:local\s+)?"
            r"(?:space|place|places|exterior|outside|region|canvas|grid|cell|cells)\b",
            r"\b(?:space|exterior|outside|place|places|cone)\b[^.;]{0,30}?\b(?:being|is|are|gets?|get)\s+filled\b",
            r"\bcells?\s+fill\b",
            r"\bfilling\s+layer\b",
            r"\bfills\s+it\b",
            r"\bworks?\s+on\s+content\b",
            r"\bassociated\s+content\b",
            r"\b(?:the|its|of\s+the|of\s+its)\s+content\s+(?:filling|it\s+carries|of\s+a\s+cell|at\s+a\s+(?:cell|place)|"
            r"in\s+the\s+space|unit|units|identity|node|layer)\b",
            r"\bcontents?\s+(?:and|or)\s+expressions?\s+(?:are|as)\s+(?:the\s+)?units?\b",
            r"\bexpression\s+of\s+the\s+(?:state\s+of\s+the\s+)?(?:same\s+)?content\b",
            r"`Content`",
            r"\bcontent\s+has\s+a\s+state\b",
            r"\bcontent[- ]rays?\b",
            r"\bcontent\s+events?\b",
            r"\bcontent[- ]identity\b",
            r"\bclusters?\s+of\s+content\b",
            r"\bthe\s+content\s+(?:an|the|each|that)\s+expression\b",
            r"\bcontent'?s?\s+outermost\s+expression\b",
            r"\bcontent\b[^.;]{0,30}?\bmanifests?\b",
        ],
    },
    {
        "id": "cylinder",
        "name": "the cylinder as a rule, an invariant or a normalisation",
        "rulings": [
            {"key": "W-092", "quote": "No cylinder. No need for it"},
        ],
        "replaced_by": "No normalization formula, units convention, calibration, or particular driving law is selected here.",
        "patterns": [
            r"\bencode\s+the\s+cylinder\b",
            r"\bcylinder\s+(?:is|as|becomes|stays|remains|was)\s+(?:to\s+be\s+considered\s+)?(?:an?\s+|the\s+)?"
            r"(?:\w+\s+)?(?:invariant|rule|normali[sz]ation|cutoff|bound|envelope|reference|frame|part\s+of\s+the\s+model)\b",
            r"\bcylinder\s+is\s+to\s+be\s+considered\b",
            r"\bcylinder\b[^.;]{0,30}?\b(?:invariant|cutoff)\b",
            r"\bfixed\s+cylinder\b",
            r"\bfixedCylinder\b",
            r"\bcylinderNorm\b",
            r"\bcylinder(?:'s)?\s+(?:candidate|cutoff|normali[sz]ation|volume|radius|bound|envelope)\b",
            r"\bnormali[sz]\w*\s+(?:\w+\s+){0,4}(?:on|by|from|to|against)\s+the\s+cylinder\b",
            r"\b(?:inside|within|enclosing|unit|bounding)\s+(?:the\s+|a\s+)?cylinder\b",
            r"\bcylinder\s+candidate\s+works\b",
        ],
    },
    {
        "id": "angle-test",
        "name": "the angle test from A, and the interior built on it",
        "rulings": [
            {"key": "W-091", "quote": "the angle test from A has no meaning"},
            {"key": "TC-036", "quote": "The angle test from A leaves the theory"},
        ],
        "replaced_by": "what is spread over the system is an interior field of notional factspace with its own dynamics "
                       "and quasi boundary",
        "patterns": [
            r"\b(?:cell|place|expression|point)s?\s+(?:that\s+|which\s+)?oppos(?:es|e)\b",
            r"\boppos(?:es|e)\s+(?:an?\s+|the\s+|that\s+|every\s+|some\s+)?(?:inside\s+|interior\s+)?(?:point|place|cell)s?\b",
            r"[\"“]opposes[\"”]\s+(?:means|is)\b",
            r"\bopposed\s+(?:interior|region|set|part|points?)\b",
            r"\bdual\s+interior\b",
            r"\baccounted\s+(?:interior|part)\b",
            r"\binterior\s+residual\b",
            r"\bIRV\b",
            r"\binterior(?:'s)?\s+share\b",
            r"\bshare\s+of\s+the\s+cone\b",
            r"\bcircle[- ]segment\b",
            r"\bdirection[- ]closure\b",
            r"\bself-duality\s+of\s+the\s+reference\s+cone\b",
            r"\bmore\s+than\s+a\s+right\s+angle\s+apart\b",
            r"\b(?:by|under|with|using|through|from)\s+the\s+angle\s+test\b",
            r"\b(?:accounted|determined|fixed)\s+(?:for\s+)?by\s+the\s+(?:cells|expressions)\s+through\b",
            r"\bthrough\s+a\s+fixed\s+geometric\s+pairing\b",
            r"\boppos(?:es|e|ed)\b[^.;]{0,25}?\b(?:places?|points?|everything)\b",
            r"\b(?:adopted|later)\s+interior\s+(?:result|adoption)\b",
            r"\binterior\s+adoption\b",
            r"\bthe\s+adopted\s+interior\b",
            r"\bthe\s+adopted\s+core\b",
            r"\bthe\s+adopted\s+(?:interior\s+)?result\b",
            r"⟨⟨",
            r"\bexprInterior\b",
            r"\bI\(σ\)",
            r"\bcarv(?:es|e|ed|ing)\b",
            r"\bcoordinates\s+measured\s+from\s+A\b",
        ],
    },
    {
        "id": "surface-store-as-model",
        "name": "a surface that stores what arrives, presented as the model itself",
        "rulings": [
            {"key": "W-105", "quote": "results about one instrument"},
        ],
        "replaced_by": "They are not results about two fields meeting at a boundary (section 2).",
        "patterns": [
            r"\b(?:the\s+)?(?:cone'?s?\s+)?surface\s+(?:stores|accumulates|charges|banks)\b",
            r"\bthe\s+cone(?:'s\s+surface)?\s+(?:stores|lights|replies|answers)\b",
            r"\blights?\s+the\s+(?:whole\s+)?cone\b",
            r"\bwhat\s+the\s+cone\s+reflects\b",
            r"\bthe\s+cone'?s?\s+(?:threshold|resting\s+state|lit\s+state|stores?)\b",
            r"\b(?:the\s+)?trunk\b[^.;]{0,40}?\b(?:is|as)\s+the\s+(?:model|theory)\b",
            r"\bthe\s+model'?s?\s+(?:stores?|store\s+law|answer\s+law)\b",
            r"\bthe\s+theory'?s?\s+(?:stores?|store\s+law|answer\s+law|threshold)\b",
        ],
    },
    {
        "id": "activation-computed",
        "name": "activation computed from cells, or by a formula",
        "rulings": [
            {"key": "W-055", "quote": "Keep it given from outside"},
            {"key": "W-082", "quote": "low activation = something like apathy towards the A"},
            {"key": "W-083", "quote": "nothing in the theory requires human domain"},
        ],
        "replaced_by": "the theory receives L2 as one value per window, or missing, and never computes it.",
        "patterns": [
            r"(?:\bL2\b|\$L2\$|\bactivation(?:\s+value)?\b)[^.;]{0,30}?\b(?:is|are|be|gets?|was)\s+"
            r"(?:\w+\s+)?(?:computed|calculated|derived|aggregated)\s+(?:by\s+the\s+theory\s+)?from\b",
            r"\b(?:computes?|computing|calculates?|calculating|derives?|deriving|aggregates?)\s+(?:the\s+)?"
            r"(?:L2|\$L2\$|activation)\s+(?:value\s+)?from\b",
            r"(?:\bL2\b|\$L2\$)\s*(?:\(W\)\s*)?(?::=|=|≔)\s*(?:\\frac|\\sum|\\bar|\\mathbb\{E\}|mean|avg|average|sum|Σ|∑|"
            r"\(1\s*/\s*n\)|1\s*/\s*n|\|)",
            r"\bactivation\s+(?:is|=|means|measures)\s+(?:the\s+)?(?:mean|average|sum|share|fraction|proportion|count|"
            r"number|rate|ratio)\s+of\b",
            r"\bactivation\s+(?:is|means|measures)\s+(?:the\s+)?(?:endorsement|compliance|effort|support|agreement|"
            r"success|capacity|mentions|resources)\b",
            r"\bdirectedness\s+toward\s+A\s+or\s+intensity\b",
            r"\bopposite\s+of\s+activation\s+is\s+opposition\b",
            r"\bactivation\s+(?:formula|aggregation\s+rule)\s+(?:is|=)\b",
            r"\bwhether\s+(?:\$?L2\$?|the\s+activation\s+value)\s+may\s+(?:instead\s+)?be\s+computed\b",
        ],
    },
    {
        "id": "l1-as-distance",
        "name": "\"L1\" used for a distance or a position",
        "rulings": [
            {"key": "W-105", "quote": "the State Law's L1 is not used in that sentence"},
        ],
        "replaced_by": "L1 concerns whether that axiom is operative with respect to the mapped space.",
        "patterns": [
            r"\bL1\s*>\s*0\s+approaching\b",
            r"\bL1\s*(?:>|→|->|↘)\s*0\b[^.;]{0,40}?\b(?:approach\w*|near|cutoff|distance|surface|apex|top\s+point)\b",
            r"\bL1\s+(?:distance|norm|metric|radius|coordinate|position)\b",
            r"\b(?:top\s+point|apex|A\s+itself)\s*(?:\$?A\$?\s*)?(?:itself\s*)?\(\s*L1\s*=\s*0\s*\)",
            r"\bL1\s+(?:for|as)\s+(?:position|a\s+position|distance|a\s+distance|place)\b",
            r"\bpunctured\s+cone\b",
            r"\bstrict\s+vacuum\b",
            {"re": r"\bvacuum(?:\s+state)?\s+that\s+nothing\s+lands\b", "negation_guard": False},
        ],
    },
    {
        "id": "law-picked",
        "name": "a law of motion or of energy picked or stipulated",
        "rulings": [
            {"key": "W-105", "quote": "no law of either field or of the boundary"},
        ],
        "replaced_by": "No law of either field or of the boundary is chosen.",
        "patterns": [
            r"\b(?:the|a|its|one)\s+(?:law\s+of\s+motion|governing\s+law|driving\s+law|transition\s+law|energy\s+law|"
            r"law\s+of\s+energy|boundary\s+law|surface\s+law|field\s+law|law\s+of\s+the\s+(?:boundary|field|surface))\s+"
            r"(?:is|was|has\s+been|stands)\s+(?:now\s+)?(?:chosen|selected|adopted|fixed|stipulated|picked|given\s+by|set|"
            r"settled|decided)\b",
            r"\b(?:we|the\s+theory|this\s+edition|the\s+model|obelisk|he|will)\s+(?:adopts?|chooses?|chose|selects?|"
            r"stipulates?|picks?|picked|fixes)\s+(?:the|a|an|its)\s+(?:\w+\s+){0,2}(?:law|laws|dynamics|energy\s+balance)\b",
            r"\b(?:conservation\s+of\s+energy|energy\s+conservation)\s+(?:is|holds\s+as|stands\s+as)\s+(?:the|a)\s+"
            r"(?:law|rule)\b",
            r"\bis\s+the\s+(?:governing|boundary|surface)\s+(?:law|rule)\b",
            r"\b(?:stipulated|chosen|selected|adopted|picked)\s+(?:\w+\s+)?(?:law|rule)\s+(?:of|for)\s+(?:motion|energy|"
            r"the\s+boundary|the\s+surface|the\s+fields?|the\s+interior|the\s+exterior)\b",
            r"\b(?:law|rule)\s+(?:of|for)\s+(?:motion|energy|the\s+boundary|the\s+surface)\s+(?:is|was)\s+"
            r"(?:chosen|selected|adopted|stipulated|picked|fixed)\b",
            r"\bthe\s+energy\s+balance\s+(?:at\s+the\s+boundary\s+)?is\s+(?:that|given|fixed|chosen|stipulated)\b",
        ],
    },
]

PICTURES += [
    {
        "id": "tent-and-drawing-rules",
        "name": "the tent and the drawing rules for the envelope as the basis for measuring",
        "rulings": [
            {"key": "W-085", "quote": "the tent is dead"},
            {"key": "W-086", "quote": "no longer part of the theory. a historical artifact"},
            {"key": "W-087", "quote": "the tent and the envelope measurement basis we had landed on have to go"},
            {"key": "TC-032", "quote": "Archive the tent and the envelope measure"},
        ],
        "replaced_by": "Its drawing rule stays open (§12); configuration-dependence is retained.",
        "patterns": [
            r"\btent\b",
            r"\bworking\s+default\b",
            r"\b(?:shadow|sector|hull|fan|conic|fin|cylinder)\s+(?:drawing|rule|sweep)s?\b",
            r"\bdrawings?\s+(?:still\s+|that\s+stay\s+)?in\s+play\b",
            r"\bthe\s+four\s+drawings\b",
            r"\bconvex\s+hull\b",
            r"\bMinkowski(?:\s+sweep)?\b",
            r"\bslid\s+cone\b",
            r"\bthin\s+standing\s+(?:drawing|fin)\b",
            r"\b(?:hull|shadow|sector|sweep)\s+gap\b",
            r"\b(?:hull|shadow)\s+(?:or|and)\s+(?:shadow|hull|sector)\b",
            r"\bthe\s+(?:shadow|hull|sector|fin)\s+(?:is|are|stays?|remains?)\s+(?:a\s+|the\s+)?(?:candidate|default)\b",
            r"\bdrawing\s+rules?\s+(?:that\s+had\s+been\s+)?(?:landed\s+on|named|in\s+play|candidates?)\b",
            r"\b(?:shadow|reach)\s+cones?\s+(?:joined|below\s+each)\b",
        ],
    },
    {
        "id": "nothing-inside-the-cone",
        "name": "\"nothing can be placed inside the cone\" / no modelled interior",
        "rulings": [
            {"key": "W-089", "quote": "that was only ever supposed to be a placeholder"},
            {"key": "TC-034", "quote": "The ruling that nothing can be placed inside the cone is withdrawn"},
        ],
        "replaced_by": "what is spread over the system is an interior field of notional factspace with its own dynamics "
                       "and quasi boundary (what you had been referring to as surface).",
        "negation_guard": False,
        "patterns": [
            r"\bnothing\s+(?:can|may|could|is\s+to)\s+be\s+placed\s+inside\b",
            r"\bnothing\s+(?:sits|lies|is)\s+inside\s+the\s+cone\b",
            r"\bno\s+(?:additional\s+)?modell?ed\s+interior\b",
            r"\binterior\s+is\s+not\s+modell?ed\b",
            r"\bno\s+interior\s+quantity\b",
            r"\bnot\s+a\s+place\s+cells\s+are\b",
            r"\bno\s+(?:cell|expression|occupant)s?\s+(?:is|are|can\s+be|may\s+be)\s+(?:placed\s+)?inside\s+the\s+cone\b",
            r"\b(?:the\s+)?(?:cone'?s?\s+)?interior\s+is\s+(?:empty|unoccupied|not\s+a\s+place)\b",
        ],
    },
]

DOC = {
    "about": "Pictures of the model that a ruling has ended (tracker #229; agent-written by ratchet, 2026-11-14, on "
             "Will's typed direction of 2026-11-14 to the head session: \"we need the whole repo to be on the same page "
             "and not regressive and entropic\"). Each entry: the ruling(s) that ended it (key in theory/APPROVALS.jsonl, "
             "or a change record under theory/changes/, with a quote that .github/scripts/check_baseline.py verifies on "
             "every run), one sentence of theory/CURRENT-POSITION.md that replaced it (also verified on every run), and "
             "regular expressions (Python, case-insensitive) for wording that asserts the picture. Bookkeeping and check "
             "configuration: this file adopts nothing and states no theory; the approved text is "
             "theory/CURRENT-POSITION.md. How history may still mention these pictures: records/HISTORY-CONVENTION.md. "
             "Generated by records/runs/20261114-baseline-check/tools/build_pictures.py.",
    "pictures": PICTURES,
}

if __name__ == "__main__":
    out = ROOT / "theory/superseded-pictures.json"
    out.write_text(json.dumps(DOC, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"wrote {out.relative_to(ROOT)}: {len(PICTURES)} pictures")
