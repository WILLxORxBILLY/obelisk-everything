# How arkenOS can pick up new work when Will chooses (tracker #104)

Will's words, 2026-10-29 (W-061): "retire it but i want things to be set up such that arkenOS can pick up new work as i see fit. how can this be allowed for?"

This is the head's answer, in plain words, and a proposed setup. Nothing below is done yet: it touches arkenOS's own files and the main folder, which the head does not change without Will's word.

## What "retired" means, and what it does not

Retired means: arkenOS is no longer a lead. It does not own the main folder, it does not decide what reaches the agreed copy, and nothing it wrote binds a Claude session. The Claude head stays the one lead Will talks to.

It does not mean arkenOS is gone. Its home (`.arkenos/`, `.optimus/` in the main folder, its app data under `~/Library/Application Support/arkenOS/`, its one old working copy) stays exactly where it is, untouched and hidden from git as now. Nothing is moved to the archive. So when Will opens arkenOS again, it finds its own files where it left them.

## What has to be true for it to pick up work safely

Today, if arkenOS were opened, it would read its own instructions, which say it is "the sole active working session" and that it "alone owns Git commits", and it would see a main folder that has moved 450 changes past the last thing it knew. Three small things make a return safe:

1. **A notice at the top of its two instruction files** (`.optimus/agents/optimus/AGENTS.md` and `.arkenos/README.md`), in plain words: since 22 October the lead is the Claude head; the agreed copy has moved on; arkenOS now works like any other worker: in its own working copy and branch, on one task with a tracker number, reporting back, never changing the agreed copy. Its old principle 2 ("Active Obelisk work stays in this ArkenOS workspace") is marked as superseded by Will's words of 22 October ("just work from main ... so arkenos can pick up work when it is working and claude can respectively") and 29 October.
2. **A guard on the main folder** so that nothing, arkenOS included, can commit directly to the agreed copy there by accident: a small pre-commit hook in the main folder's git settings that refuses a commit on `main` and says why. The head's merges are not commits and are not affected. (This is one file inside the main folder's `.git/hooks/`; it needs Will's word because it is a change in the main folder.)
3. **One short re-entry procedure**, written in CLAUDE.md's arkenOS section, so every future head does the same thing:
   - Will tells the head what he wants arkenOS to do.
   - The head opens a tracker issue for it and names a branch (`arkenos/issue-<N>-<word>`), and writes a one-paragraph brief into a run folder.
   - Will opens arkenOS and gives it the brief (the head drafts the prompt for him, as it does for a new head session).
   - arkenOS works in its own working copy on that branch (its app already makes one per task, as it did on 21 October), commits there, and writes its results into the run folder.
   - The head reviews it like any worker's work (starscream), and merges on Will's word. The issue closes with the merge.
   - While arkenOS works, the head starts nothing that touches the same files.

## Two practical notes

- arkenOS's own Python environment (`.arkenos/envs/lab`) imports the package from the main folder, not from a working copy. In its own working copy it must set the import path, exactly as SETUP.md says for Claude sessions. The brief says so each time.
- arkenOS's old task branch from 21 October (tracker #3, "under HOLD") stays as it is until Will decides tracker #3.

## What Will would see

Nothing changes in how he works with the head. When he wants arkenOS on something, he says so; the head hands him a prompt; he opens arkenOS and pastes it; the result comes back through the head like everything else.

## What needs his word

Writing the notice into arkenOS's two files; adding the guard hook in the main folder; adding the re-entry paragraph to CLAUDE.md (a rule change). All three are reversible and delete nothing.
