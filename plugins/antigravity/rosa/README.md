# ROSA plugin for Google Antigravity

The ROSA study skill (Reformed Orthodoxy Study Assistant), with tools for ROSA Library, a free Windows app that
searches your own books. The library tools run on your PC, so they work in Antigravity on Windows (the app and its
command line), not in the Gemini app, on the web, on a phone or in Antigravity's Remote Agents.

## Install

Open PowerShell (not as administrator) and run:

```
irm https://raw.githubusercontent.com/subverse-rosa/rosa-library/main/plugins/antigravity/install.ps1 | iex
```

It copies this plugin to `%USERPROFILE%\.gemini\config\plugins\rosa`, the folder Antigravity reads plugins from. Restart
Antigravity, or start a new `agy` session: ROSA is listed under Plugins › Installed. Run the same line again to update
it. To remove it, use Uninstall there.

If you have Git and Antigravity's command line, this does the same: `agy plugin install https://github.com/subverse-rosa/rosa-library/tree/main/plugins/antigravity/rosa`

This is not a plugin of Antigravity's own Marketplace, so it is not found by searching there.

## Without ROSA Library

The skill works on its own. Its library and toolbox tools then answer that ROSA Library is not installed, with the line
that installs it, and the skill goes on to its next source.

## With ROSA Library

Install ROSA Library (Windows 10 or 11, no administrator rights) by running this line in PowerShell:

```
irm https://github.com/subverse-rosa/rosa-library/releases/latest/download/install.ps1 | iex
```

Then start a new conversation. The tools start through ROSA Library's own command,
`%LOCALAPPDATA%\ROSA-Retrieval\bin\rosa-mcp.cmd`, so they are always the installed app's own: an update of ROSA
Library reaches them with no plugin update. The tools search and read your books only while ROSA Library is open.

Your personal toolbox stays in your own folder, never inside the plugin, and a toolbox change is written only after you
confirm its preview.

Antigravity asks before each tool call until you allow it. You can allow the tools that only search and read
(library_books, library_collections, library_contents_page, library_contents_todo, library_kinds_todo, library_layout_item, library_layout_todo, library_outline, library_precise, library_read, library_references, library_search, library_sections_todo, library_status, toolbox_get) when it asks; leave the tools that propose or write changes on ask.

## Versions

This plugin is version 1.9.25-r18-p6: ROSA skill 1.9.25-r18, plugin revision 6.
Antigravity's plugin check says that only the first 24,000 bytes of a skill's main file are loaded, and ROSA's is longer,
so here it is in two files, `SKILL.md` and `SKILL-continued.md`: the same text, with notes that lead from one to the other.
The skill's licence is in `skills/rosa/LICENSE.md`. The plugin's own files (its launcher and this README) are part of
ROSA Library and under its terms, in `LICENSE.md`.
