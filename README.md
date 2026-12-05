# ROSA Library

ROSA Library is a reading and search app for the books you already own: PDFs and EPUBs in a folder on your PC. It
indexes them on your PC, finds passages by their words and by their meaning, and shows each passage in its book with
the page it is on. Nothing about your books leaves your PC unless you send it yourself (a rendering report you
attach to an issue, below).

This is release 0.4.0. It is free for personal, church and teaching use; see `TERMS.md` in the app folder.
The code is not open source.

## Install

On Windows 10 or 11 (64-bit), open PowerShell (not as administrator) and run:

```
irm https://github.com/subverse-rosa/rosa-library/releases/latest/download/install.ps1 | iex
```

It needs about 2 GB of free space. It installs into your own user folder (`%LOCALAPPDATA%\ROSA-Retrieval`), downloads
ROSA's own Python and its libraries, checking each file's SHA-256, and adds ROSA Library to the Start menu. It needs no
administrator rights. To remove it: Settings > Apps > ROSA Library > Uninstall. Your library list, index and notes
are kept. To remove them too, run the app folder's `uninstall.ps1 -RemoveLibraryData` in PowerShell (the app folder is
`%LOCALAPPDATA%\ROSA-Retrieval\app\<version>`). Your books are never copied, moved or changed.

## What it does

- **Your own books.** Point ROSA at a folder of PDFs and EPUBs. It reads the text the files already have; book files are
  never changed.
- **Search by words and by meaning.** Word search finds the words you type (English words are matched by their stems,
  so a phrase hit is not proof of an exact quotation). Meaning search is off until you turn it on (Maintenance ›
  This PC); it uses a small model that runs on your PC (e5-small) to find passages that say what you asked in other words. It was measured on English questions; questions
  in Chinese and other languages may find little.
- **A reader.** Each book opens at the passage, as the printed page, as a reading view rebuilt from the page's layout,
  or as its extracted text. Highlights and notes stay on your PC.
- **Pages you can cite.** A page number is cited as printed only when ROSA has checked it, or you have; anything less
  is marked "[verify page: …]". A PDF's position in the file is never given as its printed page.
- **Bibles.** Six public-domain or openly licensed Bibles (KJV, Geneva 1599, the Chinese Union Version in traditional
  and simplified characters, SBLGNT, WLC; about 41 MB) can be downloaded from eBible.org from inside ROSA, when you
  ask. Each file is checked before it is kept, and its credit and licence are shown with it.
- **Updates.** ROSA asks GitHub once a day whether a newer release is out (you can turn this off in Maintenance ›
  This PC). An update is installed only when you click, beside the version you use, which you can go back to.

## Honest limits

- **Windows only.** Windows 10 or 11, 64-bit, with Windows PowerShell 5.1 (part of Windows). ROSA opens in a Microsoft
  Edge app window, or in your default browser if Edge is not there.
- **No OCR.** ROSA does not read scanned pages that have no text layer. A scanned PDF whose text was added by other
  software is searchable, and ROSA labels that text as OCR, which can contain misread letters.
- **Search is a starting point.** No result means ROSA found no passage, not that the book never discusses it. Read
  around a passage before relying on it, and check quotations against the page.
- **Layout is rebuilt, not perfect.** The reading view can misplace a heading, a note or a column on unusual pages. The
  printed page is always one click away.

## Problems

In the reader, More actions › **Report a rendering problem** saves a report about the page you are on. Every letter of
your book's text in it is replaced, so its words, title and file name are not in it; digits, punctuation, word
lengths and the file's size and SHA-256 fingerprint are. What you type into it is sent as you typed it. A picture of
the page, which shows its real text, is included only if you tick it. Attach the file to a new issue: https://github.com/subverse-rosa/rosa-library/issues/new

Other problems and questions: https://github.com/subverse-rosa/rosa-library/issues
