# Rusty-Commander — a fast dual-pane file manager for Windows 11

[Русский](README.md) | **English** | [Español](README.es.md) | [Deutsch](README.de.md) | [Français](README.fr.md) | [简体中文](README.zh-CN.md) | [日本語](README.ja.md)

Rust + egui. One portable `.exe`, no installation. Dark and light themes, icons, keyboard and mouse control.

## Features

The interface labels below describe the corresponding commands; they do not imply that the application UI has been translated.

| Feature | How to use it |
|---|---|
| Two panes and tabs | `Tab` or click; `Ctrl+T` new tab, `Ctrl+W` close, `Ctrl+Tab` next; middle-click a folder to open a tab |
| Backups | `Ctrl+P` → scheduled backup |
| Retry copying | Choose retry errors in a completed local job. Only failed files with a known destination are retried |
| Shortcuts and appearance | `Ctrl+P` → keys, columns and colors: hide type/size/date, color names by extension, reassign command shortcuts |
| Balance preset | First launch offers a light theme, spacious rows and extensions in names. Appearance changes apply only after Save. New folder and Copy use the active pane. After upgrading: `Ctrl+Shift+,` → apply Balance → Save; scaling and font size stay unchanged |
| Compact mode | `Ctrl+Shift+,` → compact mode for small screens. A narrow command bar switches to icons; widening restores your chosen mode. Drives and favorites remain available through the palette |
| Workspaces | `Ctrl+P` → workspaces: name and save your tabs. Opening a set replaces both panes' tabs. Archives and servers store the local folder path |
| Navigation | Arrows, `PgUp/PgDn`, `Home/End`, `Enter`, `Backspace`, `Alt+←/→`, mouse side buttons |
| Jump by name | Start typing |
| Select files | `Space` / `Insert`, `Shift+arrows`, `Ctrl/Shift+click`, `Ctrl+A` |
| Folder sizes | `Space` calculates a folder's size in the background, like Total Commander; `Alt+Shift+Enter` calculates all folders. Sort by size to find large folders |
| Explorer drag and drop | Drag files/folders from Explorer to a local pane or folder, check the destination and choose copy/move. Dragging to Explorer copies by default; hold `Shift` until the pointer leaves the window and you release the mouse to move. Explorer then performs the operation |
| Terminal clipboard | Right-click copies the selection; with no selection, it pastes directly from the Windows clipboard |
| Version | In the header beside GitHub and © Mikhail Bandurkin; in compact mode, on the command bar |
| Copy / move | `F5` / `F6` or drag to a folder/other pane (`Shift` to move). Background operation with percentage, speed, remaining time and cancellation |
| Quick view | `Ctrl+Q` / `F3`: text (UTF-8, UTF-16, Windows-1251), images, folder summary, beginning of a binary file |
| Duplicate files | In a local folder, `Ctrl+P` → find duplicate files. Includes small files, compares content byte by byte, exports a report; no deletion |
| Folder synchronization | `Ctrl+F10` opens comparison. Save the folder pair and settings under a name to compare again. Copy plan places the action list on the clipboard |
| Find files | `Alt+F7`: partial name or mask (`*.jpg`, `photo_20??`) in all subfolders |
| Robocopy | `Shift+F5`: all 96 switches grouped as checkboxes/fields, switch search, presets (copy, update, mirror, move, check), command preview, log and cancel. Selected switches are remembered |
| FTP, FTPS, SFTP | `Ctrl+N`: connections, server list, connection test, SFTP key fingerprint. Browse a server like a folder; `F5`/`F6` transfer both ways. Reconnect and resume after interruption. Passwords use Windows Credential Manager, not application files |
| Editor | `F4` replaces panes with an editor: up to 20 tabs, syntax highlighting, `Ctrl+F` / `Ctrl+H` find/replace with regex, `Ctrl+G` go to line, encodings, line endings, safe `Ctrl+S` save |
| Tools | `F10` or bottom toolbar. **Copy:** Robocopy, shadow copy. **Links/files:** symbolic links, junctions, sized files, sparse files, hard links, case sensitivity. **Check:** hashes, file/folder comparison, conditional selection, NTFS streams, internet mark. **Attributes/permissions:** attributes, owner, reset permissions, compression, encryption. **Stubborn deletion:** locked files (identify holder, close/delete, delete on reboot), fast/filter deletion, wiping. **Disks:** shadow copies, defragmentation, chkdsk, filesystem information, 8.3 names |
| Disk usage | `Alt+F10`: disk/folder usage, multithreaded scan, treemap or rings (`Ctrl+M`), folder tree with bars, 1,000 largest files, cleanup candidates (temporary files, browser/GPU caches, dumps, Recycle Bin, Windows Update, build folders, old downloads, duplicates). Map: click selects, double-click enters, right-click / `Alt+↑` goes up. `Space` selects, `Del` recycles, `Shift+Del` deletes permanently, `Ctrl+Enter` shows in pane. System items (Windows, pagefile, hiberfil) are protected |
| Rename / new folder / new file | `F2` / `F7` / `Shift+F4` |
| Delete | `F8` / `Del` to Recycle Bin; `Shift+Del` permanently, in background with disk type/eco mode or 1/3-pass wiping |
| Job queue | Copy jobs run sequentially; others wait. Pause ⏸, run next ⤒, or run immediately outside the queue in the copy dialog. Up to 4 concurrent jobs (configurable) |
| Speed limit | ⌚ on a job: 10–500 MB/s or unlimited; adjustable while running |
| Conflicts | Ask shows both sizes/dates: replace, replace if newer, keep both, skip, apply to all |
| Batch rename | `Ctrl+M`: mask (`[N]`, `[E]`, `[C]` counter, `[P]` folder, `[DATE]`, `[EXIF]` capture date…), regex find/replace, case, preview checking duplicate/occupied names |
| Undo | `Ctrl+Z`: rename including batches, move, copy (copies go to Recycle Bin), recycling (restore), new folder/file |
| Operation log | `Ctrl+J`: last 1,000 lines, text search, errors-only filter, copy filtered report. Full log: `%APPDATA%\Rusty-Commander\journal.log` |
| Operation settings | `Ctrl+,`: default conflicts, speed, disk type/threads, cache bypass threshold, xxHash verification, priority, wiping, notifications |
| Command palette | `Ctrl+P`: commands, drives, folders, path entry |
| Filter / path entry | `Ctrl+F` / `Ctrl+L` |
| Explorer menu | Right-click a file/empty space for Windows context menu (Open with, Send to, 7-Zip…). Hold `Shift` for extended items. Rusty-Commander commands appear at the top |
| Favorites | `Ctrl+B` or ☆ in path bar; bookmark bar below header; `Ctrl+1…9` jumps; middle-click opens in the other pane |
| Theme | `F9`: dark → light → Windows default |
| Scaling | `Ctrl+wheel`, `Ctrl+=` / `Ctrl+−`, `Ctrl+0` for 100%; remembered |
| Pane widths | Drag divider; double-click for equal widths |
| Other | `Ctrl+H` hidden files, `Ctrl+U` swap panes, `Ctrl+E` same folder, ``Ctrl+` `` terminal, `Ctrl+Shift+E` Explorer, `F1` all shortcuts |

Name conflicts offer keep both, replace, replace older, skip or ask. Tabs, pane paths and settings persist between sessions.

## Archives

Open with `Enter`; navigate folders and return with `Backspace`. `F3` previews a file; `F5` or dragging to a local pane extracts selected items without changing the archive. To extract everything or check readability, select the archive on disk and press `Alt+F9`. To create an archive, select source files and press `Alt+F5`. Both commands open the same operation dialog.

| Formats | Support |
|---|---|
| ZIP, 7z | Browse, extract and create. Read JAR/APK/EPUB as ZIP; Office documents open in their own applications |
| RAR, RAR5 | Built-in reading, including passwords and volumes. Keep all volumes together and open the first. Creating/adding requires licensed WinRAR with `Rar.exe`. To update, specify the existing archive name and enable replacement of matching names |
| TAR, TAR.GZ (TGZ), TAR.BZ2, TAR.XZ, TAR.ZST | Read/create files and folders. Listing a compressed TAR reads the whole stream |
| GZ, BZ2, XZ, ZST, LZ4 | Read/compress one file |
| ISO, CAB, WIM, ESD, ARJ, LZH | Read through 7-Zip installed in its standard location |
| ACE | Experimental reading through system Python 3.10–3.14 with `acefile` in Program Files |

Enter ZIP/7z/RAR passwords in the application. If names are visible without a password, an incorrect password may be detected only while reading data. External decoders do not support encrypted entries. Checks read accessible entries and verify sizes/checksums where supported by the format and decoder.

Some formats are recognized by file signature. Keep compound extensions for compressed TAR. Nested archives support four levels; previewing/opening extracts the selected file (up to 1 GiB) to a temporary folder. Files opened externally may remain there afterward. Solid archives may require reading preceding entries; RAR verification may require extra temporary space.

Reading limits: 200,000 entries and 64 GiB of uncompressed data. TAR stream limits include metadata blocks. Unsafe extraction paths are rejected; writing through links/reparse points in destination paths is forbidden.

## Daily folder backup

1. Open the source in the active pane and an existing backup folder in the other, preferably on another physical disk.
2. `Ctrl+P` → scheduled backup: check paths, enable the schedule, set local time, Save.
3. Keep the application open. If the time has passed, launching before midnight starts today's copy. Missed days are not backfilled. One schedule per user.
4. Results appear in `Ctrl+J`. Stop via the schedule dialog in the same instance. Temporary failures trigger up to five retries, 30 seconds to 8 minutes apart. Manual stop cancels today's retries; saving the schedule again can restart it.

`Rusty-Commander-YYYY-MM-DD` appears at the destination only after verifying the folder tree and file contents with SHA-256. Restore with `F5` from the required day's folder. An occupied name remains unchanged. Each backup is complete; monitor free space and remove unwanted copies yourself.

Each backup contains `.rusty-commander-manifest.json` listing files, sizes and checksums. Skip it when restoring; that name is reserved in the source root. If today's folder exists, its manifest and source path are checked. Older folders without manifests remain untouched and do not count as verified. Before cleaning abandoned temporary folders, ensure no other window is copying.

Copies preserve regular file contents and modification times, not permissions, extra NTFS streams or other attributes. Nested source/destination roots, links, reparse points and EFS files are unsupported. Close applications modifying source data to avoid inconsistent copies.

## Server connections after upgrading

Saved passwords are bound to protocol, address, port and username; re-enter passwords for older profiles. On first SFTP connection, compare the displayed fingerprint with one supplied by the server administrator. Confirmation is requested before sending a password.

Moves re-read server data for verification, increasing traffic. If integrity cannot be confirmed, inspect both locations before retrying. A failed replacement may leave the old version under a temporary name recorded in the log. FTP/SFTP do not guarantee atomic replacement on every server.

## Operating modes and data protection

- Enable eco mode in `Ctrl+,` and Save: one queued job at a time, one worker each for local copy/background deletion. Manual settings return when disabled; immediate jobs remain available.
- Sorting lists over 10,000 rows runs in background; repeated clicks apply the latest requested order.
- Eco preview limits thumbnails to 1,024 pixels per side and a 32 MiB decoder budget; normal mode uses 1,600 pixels / 128 MiB. Very large images may not preview.
- Reliable copy enables xxHash verification, conflict prompts and sequential jobs; Save to apply.
- Filtering clears selection on hidden rows. Before deleting, show all paths expands the item list. Remote deletion is irreversible.
- Synchronization stops on directory-listing errors. Nested roots are disallowed. With a mask, whole-folder rows are skipped by default; a manually selected folder action applies to all its contents.

## Why copying is fast

- Automatic disk detection: HDD one file at a time, SSD 4 workers, NVMe/network 8. Large files (16 MB+) always run sequentially; manual settings are available.
- Windows uses `CopyFileExW`, like Explorer: large blocks, dates, attributes and NTFS streams. Files from 1 GB (configurable) bypass the Windows cache to avoid filling memory.
- Same-volume moves use instant renaming, including merges into existing folders.
- Low I/O priority always or only while the PC is busy, like Windows Update.

## File-operation checks

- Copies are written to neighboring temporary files and receive their real names only when complete (and xxHash-verified if enabled). Cancellation/crash/shutdown leaves no partial file under its final name.
- A complete copy replaces an existing file with one rename; a different file appearing during copying is not overwritten.
- Move sources are deleted only after successful copying; folders only when empty. Files never replace folders or vice versa.
- Deletion does not follow links/junctions.
- Unfinished copy/move/background-delete jobs are recorded in `%APPDATA%\Rusty-Commander\pending.json`. After a crash/reboot, resume skips completed files and avoids “(2)” duplicates. Declining to resume restores folders hidden for background deletion if ownership by the job can be verified.
- Wiping and ordinary permanent deletion must be restarted after a crash; check selected paths first.
- `Ctrl+Z` for copying checks the versions of created files and removes only empty folders. If files changed, read the log message.

## Architecture

- `core/`: GUI-free directory reading/sorting, background copy/move/delete (progress, cancel, conflicts), sizes, search, disks.
- `core/src/remote/`: FTP/FTPS (suppaftp), SFTP (russh), reconnect/resume.
- `core/src/tools/`: F10 tools; `core/src/textfile.rs`: editor file handling.
- `core/src/diskmap.rs`, `core/src/mft.rs`, `core/src/treemap.rs`, `core/src/sunburst.rs`, `core/src/cleanup.rs`, `app/src/disk_ui.rs`: disk usage (`Alt+F10`).
- `app/`: egui/eframe UI (wgpu → DirectX 12) → `Rusty-Commander.exe`.

## Build and test

```sh
git clone https://github.com/bandurkin-ai/Rusty-Commander.git
cd Rusty-Commander
cargo test --workspace
cargo build --release -p rusty-commander
```

100,000-file benchmarks: `cargo test --locked --release --workspace -- --ignored --nocapture --test-threads=1 bench_listing huge_folder`. They create temporary files and measure frames with and without full selection.

Windows CI runs ordinary tests and benchmarks with `--locked --profile ci-test --workspace`. This optimized profile (`opt-level = 3`) keeps `debug_assert!` and overflow checks, without LTO or debug symbols. Performance and MFT steps reuse the compiled test binaries; timing thresholds are unchanged. Local `cargo test --workspace` still uses the standard development profile.

The executable is built separately with the existing `release`, LTO and `panic = "abort"`; tests require `unwind`, so these builds cannot be fully combined. Cargo caches dependency sources and `target`, separated by OS, architecture and compiler commit. When manifests change, the nearest cache for that compiler is restored and Cargo rebuilds changed dependencies. The first run after changing the cache scheme or compiler is cold.

Launch with a folder path and `--backup`, `--customize`, `--compact`, `--duplicates`, `--workspaces` or `--journal`. For comparison, use two paths and `--sync`.

UI tests run egui without a window and check clicks, dragging and size calculations. GitHub Actions ([workflow](.github/workflows/build.yml)) builds the executable and publishes [Releases](https://github.com/bandurkin-ai/Rusty-Commander/releases). Assets contain `Rusty-Commander.exe` and GitHub's ZIP/TAR.GZ source archives; screenshots are in the Actions build artifact.

## Versions

Version format: `MAJOR.MINOR.BUILD`, e.g. `1.0.57`.

| Part | Source |
|---|---|
| `MAJOR.MINOR` | Root `Cargo.toml` version; manually changed for significant updates |
| `BUILD` | GitHub Actions run number, increasing with each push |

Each `main` push creates a new tagged release (`v1.0.57`) marked Latest; older releases remain. Other branches overwrite one `preview` release. Version appears in the window header, executable properties and crash report. Get the [latest release](https://github.com/bandurkin-ai/Rusty-Commander/releases/latest).

Arguments: `Rusty-Commander.exe [left folder] [right folder]`.

## Moving to Rusty-Commander

The application uses a separate profile: UI settings/tabs under `Rusty-Commander`; logs/pending jobs in `%APPDATA%\Rusty-Commander` (Linux: `~/.config/rusty-commander`). Older profiles are not migrated automatically. Finish operations and close all windows before upgrading. You can transfer the log and backup schedule to the new data folder before first launch. Reconfigure UI settings, tabs and connections; re-enter FTP/SFTP passwords.

New backups use `Rusty-Commander-YYYY-MM-DD` with `.rusty-commander-manifest.json`. Previous backups remain on disk and can be restored manually.
