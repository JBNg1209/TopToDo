# Changelog

All notable user-facing or maintenance-relevant changes are recorded here.

## 1.4.0 (build 6)

- Clear a new-task draft and keep typing in either list.
- Choose global note line spacing from any note's context menu. Clearing a note preserves the selected spacing across both lists.
- Click outside a text field to finish editing. Escape cancels title edits, preserves new-task drafts, clears search, or leaves notes expanded. Focused notes show an accent border.
- Return supports consecutive task entry. Blank title edits preserve the original task and its details.

- Added expandable, automatically saved task notes in Today Top5 and Task Pool, with text colors, bold, italic, and strikethrough.
- Task timestamps now reflect note text and formatting edits.

## 1.3.2

- Added current-tab task search with live title matching, clear search, and no-results feedback.
- Upgraded the default build version to 1.3.2 (build 5).

## 1.3.0

- Added gray and blue task highlights alongside the existing red highlight.
- Added a color-preserving highlight picker with visible red, gray, and blue flags.
- Added a visible last-modified timestamp beneath every task title.
- Increased the fixed app window width from 600 to 750 points.
- Preserved compatibility with legacy boolean highlight data and tasks without last-modified metadata.
- Added repeatable architecture, persistence, validation, CI, and Command Line Tools checks.

## 1.2.0

- Added task highlighting, move-to-top, move-up, and move-down actions.
- Added per-task single-shot reminders with app-runtime alert dialogs and persistence.
- Replaced the reminder calendar with compact year, month, day, hour, and five-minute selectors.
- Reworked row actions so frequent controls remain visible and lower-frequency controls live in the more menu.
- Aligned Today behavior with persistent Top5 product rules and removed obsolete `iDo` migration handling from the default persistence path.
- Added project documentation and validation for persistence, task movement, reminder metadata, and the removal of date-reset metadata.

## 1.1.0

- Published the DMG download and documented the Today Top5 and Task Pool workflow.
- Documented trilingual UI, font-size controls, inline editing, task movement, and JSON persistence.

## Earlier development

- The app began under the internal `iDo` name and was renamed to TopToDo before public release.
