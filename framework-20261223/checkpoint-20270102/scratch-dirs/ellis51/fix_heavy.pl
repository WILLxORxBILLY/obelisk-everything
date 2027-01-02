# Turns HEAVY.md (711e3315) into the next one: perl -0pi fix_heavy.pl HEAVY.md
s{Nothing in the repository was changed\.\n}{Nothing in the repository was changed. Corrected the same day, after a review: answer 3, and sections 1, 3, 7, 9 and 10.\n};
s{3\. \*\*A place is no thing\.\*\* A place weighs nothing.*?The price is five things, and not four\.\n}{3. **A place must be silent to all things.** If a place were other to a thing, nothing would weigh anything. [Lean: `place_no_thing`] So no comparing says where a thing is. [Lean: `no_where`] **Where each thing is must be supplied.** `PRICE.md` had that hidden. The price is five things, and not four.\n}s;
s{(That is decision 4\.)( So the count of acts in a derivation is no weight\.)}{$1 (Outside decision 4 it would be a choice.)$2};
s{(So the weight of y must be the same before and after\.)}{$1 (Items are kept, and so a turn makes a new item. A thing is here a line: one item at each tick, each the next of the one before. That a line does not branch belongs to line 4 of the price.)};
s{## 3\. A place is no thing\n.*?(?=## 4\. Matter that pulls)}{## 3. What a place can be

`EMPTY.md` found that a new place in an empty cell must cost nothing. Now let a place be other to one of the things. Then it weighs what they all weigh. So nothing would weigh anything. [Lean: `place_no_thing`] **So a place must be silent to every thing** (given that a cut costs nothing, and that matter keeps its amount).

I first wrote here that places must then be a new kind, and no items at all. A review found a cheaper way: **a place may be an item that is silent to every thing.**

- **Not silent to each other as well.** Then all places would read the same. A law that reads what they read as would give all links one length, and there would be no shape. [Lean: `silent_same`]
- **Other to their neighbours, and silent to all things.** That works. The start has two parts that are silent to each other. Places may weigh nothing and things one, no turn changes that, and turns never mix the two. [Lean: `two_parts`]
- **They stay by themselves.** Items are kept (step 83 of the chain).

So no new kind is needed. But something else is. If a thing is silent to all places, it reads the same at each of them. [Lean: `no_where`] And if it were not silent, it would lose its weight. **So no comparing can say where a thing is. That must be supplied: each thing is at a place, from tick to tick.** Line 4 of the price ("things go by the lengths") had it hidden: to go by a length, a thing must be somewhere.

}s;
s{\| \*\*Places that stay, and are no things\*\* \| \*\*supplied\. Back on the list\*\* \|}{| **Where each thing is** | **supplied. It was hidden** |\n| Places | items of the start, other to their neighbours and silent to all things |};
s{\(step 24 of the chain; I have it from the Pusey session, and have not checked it here\)}{(step 170 of the chain, `one_item_each`: which of the two is first would have to be supplied; not checked here)};
s{`Heavy\.lean`: 9 theorems\.}{`Heavy.lean`: 12 theorems.};
