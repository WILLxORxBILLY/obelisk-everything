# Turns PRICE.md (8535894f) into the next one: perl -0pi fix_price_2.pl PRICE.md
s{\*\*places are back on the list\. It is five things, and not four\.\*\*}{**it is five things, and not four. One was hidden: where each thing is.**};
s{\| \*\*0\*\* \| \*\*Places that stay\.\*\*.*?\n}{| **0** | **Where each thing is.** Each thing is at a place, from tick to tick (51) | Decision 3 | No comparing can say it. A place that is other to a thing would take away all weight [Lean: `place_no_thing`, `no_where` in `Heavy.lean`] |\n};
s{\| ~~Places that stay~~ \| .*?\n}{| Places that stay | They are items of the start, other to their neighbours and silent to all things. Items are kept, so they stay (51) [Lean: `two_parts` in `Heavy.lean`] |\n};
s{- A net of three directions\.}{- Two parts that are silent to each other: places, and things.\n- A net of three directions.};
