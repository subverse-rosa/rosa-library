# ROSA plugin for Codex and the ChatGPT desktop app

The ROSA study skill (Reformed Orthodoxy Study Assistant), with tools for ROSA Library, a free Windows app that
searches your own books. The library tools run on your PC, so they work in the Codex app, the Codex CLI and the
ChatGPT desktop app on Windows, not in ChatGPT on the web or on a phone.

## Install

In the Codex app or the ChatGPT desktop app, add the marketplace `subverse-rosa/rosa-library` on the Plugins page and install
ROSA from it. In a terminal:

```
codex plugin marketplace add subverse-rosa/rosa-library
codex plugin add rosa@rosa-library
```

Then start a new chat.

## Without ROSA Library

The skill works on its own. Its library and toolbox tools then answer that ROSA Library is not installed, with the line
that installs it, and the skill goes on to its next source.

## With ROSA Library

Install ROSA Library (Windows 10 or 11, no administrator rights) by running this line in PowerShell:

```
irm https://github.com/subverse-rosa/rosa-library/releases/latest/download/install.ps1 | iex
```

Then start a new chat. The tools start through ROSA Library's own command,
`%LOCALAPPDATA%\ROSA-Retrieval\bin\rosa-mcp.cmd`, so they are always the installed app's own: an update of ROSA
Library reaches them in your next chat, with no plugin update. The tools search and read your books only while ROSA
Library is open.

Your personal toolbox stays in your own folder, never inside the plugin, and a toolbox change is written only after you
confirm its preview.

Codex asks before each tool call unless you tell it otherwise; a plugin cannot change that. To let it search and read
without asking (library_books, library_collections, library_contents_page, library_contents_todo, library_kinds_todo, library_layout_item, library_layout_todo, library_outline, library_precise, library_read, library_references, library_search, library_sections_todo, library_status, toolbox_get are marked read-only), while tools that propose or write changes still ask, add
to `%USERPROFILE%\.codex\config.toml`:

```
[plugins."rosa@rosa-library".mcp_servers.rosa-library]
default_tools_approval_mode = "writes"
```

## Versions

This plugin is version 1.9.25-r18-p5: ROSA skill 1.9.25-r18, plugin revision 5.
The skill's licence is in `skills/rosa/LICENSE.md`. The plugin's own files (its launcher and this README) are part of
ROSA Library and under its terms, in `LICENSE.md`.
