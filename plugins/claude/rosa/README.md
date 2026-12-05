# ROSA plugin

The ROSA study skill (Reformed Orthodoxy Study Assistant) for Claude Code, with tools for ROSA Library, a free Windows
app that searches your own books.

## Install

In Claude Code (2.1.275 or later):

```
/plugin install rosa --marketplace subverse-rosa/rosa-library
```

On an older Claude Code, add the marketplace first: `/plugin marketplace add subverse-rosa/rosa-library`, then
`/plugin install rosa@rosa-library`.

## Without ROSA Library

The skill works on its own. Its library and toolbox tools then answer that ROSA Library is not installed, with the line
that installs it, and the skill goes on to its next source.

## With ROSA Library

Install ROSA Library (Windows 10 or 11, no administrator rights) by running this line in PowerShell:

```
irm https://github.com/subverse-rosa/rosa-library/releases/latest/download/install.ps1 | iex
```

Then start a new Claude Code session. The tools start through ROSA Library's own command,
`%LOCALAPPDATA%\ROSA-Retrieval\bin\rosa-mcp.cmd`, so they are always the installed app's own: an update of ROSA
Library reaches them in your next session, with no plugin update. The tools search and read your books only while ROSA
Library is open.

Your personal toolbox stays in your own folder, never inside the plugin, and a toolbox change is written only after you
confirm its preview.

ROSA's read-only library tools (library_books, library_collections, library_contents_page, library_contents_todo, library_kinds_todo, library_layout_item, library_layout_todo, library_outline, library_precise, library_read, library_references, library_search, library_sections_todo, library_status, toolbox_get) are pre-approved by this plugin's hook, so searching and reading
do not ask each time. Tools that propose or write changes still ask, and your own deny or ask rules in Claude Code
settings still win.

## Versions

This plugin is version 1.9.25-r18-p5: ROSA skill 1.9.25-r18, plugin revision 5.
The skill's licence is in `skills/rosa/LICENSE.md`. The plugin's own files (its launcher, hook and this README) are
part of ROSA Library and under its terms, in `LICENSE.md`.
