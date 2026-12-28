# Your notes vault: what it holds now, and the plan for a home outside the code project (tracker #104, W-076)

Will's words, 2026-10-29 (W-076): "Keep the whole vault intact and plan a separate home outside the code project. Don't move, archive or split it yet. Before moving, verify its backup and sync setup; preserve attachments, internal links and settings, then check that everything still works. Personal notes must stay out of GitLab."

**Nothing has been moved, copied, opened or changed.** Everything below was read without opening the notes app.

## What is there now (read-only inventory, 2026-10-29)

- Where: `/Users/agent/Documents/obelisk/obelisk-repo/.arkenos/obelisk-notes/`, inside the main project folder, 96 KB.
- 19 files: 14 notes, the app's settings folder (4 files), and one macOS folder file. Folders: Inbox, Research, Sources (with Sources/Discord), Attachments (empty today).
- Links: 39 links or embeds between notes in Markdown form; no `[[...]]`-style links found.
- Settings: the app's core plugins include sync switched on (`"sync": true` in `.obsidian/core-plugins.json`); publishing off. Whether the sync account is signed in and actually syncing, and to which devices, cannot be seen from the files; it has to be checked in the notes app.
- Backup: Time Machine includes the folder (`tmutil isexcluded` → Included); the latest backup is 2026-10-29 10:27.
- Git: the vault has never been committed. It is kept out of git by the machine-local rule for `.arkenos/` (`.git/info/exclude`). As an extra guard that travels with the repository, `.arkenos/obelisk-notes/` is now named in the project's own `.gitignore`, so no clone, mirror or future GitLab push can pick it up by accident.

## The plan (not started; each step waits on Will)

1. **Choose the new home** with Will, outside the code project and outside anything synced to a code host: e.g. `~/Documents/Notes/obelisk-notes/` (pick to be his).
2. **Check before moving, in the notes app, with Will at the Mac:** that sync is signed in, which remote vault it syncs to, and which devices are connected; that the phone (if any) shows the same 14 notes. Note the settings.
3. **Make a dated copy first**: a zip of the whole folder, settings included, into `~/Documents/obelisk-archive/` with a checksum list, and confirm a fresh Time Machine backup has completed.
4. **Move it the app's way**: close the notes app, move the whole folder in one piece (nothing split, nothing left behind), reopen it from the new place ("Open folder as vault"). The settings folder moves with it, so sync and plugins come along.
5. **Check everything still works**: 19 files present with the same checksums; the 39 links all resolve (the app's link check, and a read-only script comparing before and after); sync shows "fully synced" and the phone still has the notes; nothing remains at the old place except an empty folder, which is then removed on Will's word.
6. **Tell arkenOS**: its notice already says its record stays; one line added there saying the vault now lives elsewhere.

What Will would see: the notes app opening the same vault from a new folder, nothing lost, and the project folder holding only Obelisk.
