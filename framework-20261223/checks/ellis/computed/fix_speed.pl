# Turns the first SPEED.md (35037d5c) into the second one: perl -0pi fix_speed.pl SPEED.md
s|Nothing in the repository was changed\.\n|Nothing in the repository was changed. Some lines were added or changed the same day after the framework session's review.\n|;
s|the least number of links from one to the other\. \(|the least number of links from one to the other, by way of start items. Items that are made later can be shortcuts (section 4), and they are not counted. (|;
s|without any schedule \(step 90\)\. By depth|without any schedule (step 90). This takes for granted that every pair that may fire does fire in the end. Steps 79 and 93 say how far that is forced. By depth|;
s|- And no comparison tells that a firing has happened at all \(step 60\)\.\n|- And no comparison tells that a firing has happened at all (step 60).\n- *The record is another matter.* It keeps what each item was made from (step 83, decision 2). Whoever reads the record sees the near end at once. So this is about comparisons only.\n|;
s/\| Such a link sends no message by itself \| Section 5 \|/| Such a link sends no message by itself: the outcome in the middle must first be sent on | Section 5, but for another reason. Here there is no outcome to send. No comparison at the far end shows the near end |/;
s|\(the joining theorem, `FRAMEWORK\.md`\)|("The joining theorem, checked", in `FRAMEWORK.md` below F19)|;
s|I expect the answer to be no, and that a rule on who may act is what makes a lasting space\.|`APART.md` takes it up.|;
