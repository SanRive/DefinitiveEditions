---
edition: ff13
order: 7
title: HD cutscenes
short: HD cutscenes
kind: packed
authors: Team NGS
tested: "main program 1.0.12, all 16 packs"
sources:
  - label: FF XIII HD Full Motion Video, English, Nexus 18
    url: https://www.nexusmods.com/finalfantasy13/mods/18
interactive: true
needsLogin: Nexus Mods
check: "`GAME\\white_data\\movie` holds one `.wmp` file per installed movie (106 for all packs), and the opening cutscene plays in HD."
backup:
  - "GAME\\white_data\\sys"
changes:
  - "GAME\\white_data\\movie\\*.wmp"
  - "GAME\\white_data\\sys\\white_imgu.win32.bin"
  - "GAME\\white_data\\sys\\filelistu.win32.bin"
---

All 106 pre-rendered cutscenes, re-encoded in HD. The download is the "FMV Main Program" plus 16 movie packs. The packs are grouped by location, not by chapter, and the Nexus page's Files tab lists what each one holds. All 16 come to about 90 GB in the game folder.

#### Ask the person

- They download the main program and the packs from Nexus Mods.
- All 16 packs now, or some now and the rest later. Both work; packs can be added at any time.

#### Space

Each pack needs about twice its download size free while installing: the extracted `.bin` movies, plus the installed `.wmp` copies. Check before each pack. After a pack is installed and verified, ask before deleting its archive. **Never delete the extracted `.bin` files** in the main program's `movie` folder: they are the only source for a reinstall once the archives are gone.

#### Procedure

1. Back up `GAME\white_data\sys` to `$BK\sys_before_fmv`.
2. Extract the FMV Main Program to its own folder, outside the game folder.
3. Extract each movie pack into the main program's `movie` subfolder. `tar -xf <pack>.zip -C <folder>` works if 7-Zip is missing.
4. The person runs the installer batch file in the main program folder and follows its prompts. Run it again each time packs are added.

#### Adding packs without the prompts

The batch file uses `CHOICE` prompts, so an agent can't drive it. To add packs to an install that already has cutscenes, the tested route runs its two steps directly. It reads the game folder from `FFXIII_Dir.txt` in the main program folder; confirm that file holds the right path first.

```powershell
$FMV = "<FMV Main Program folder>"
Push-Location $FMV
& ".\FF XIII HD Movies.exe" E FMV_List.txt add                       # E = English
Pop-Location

Push-Location "$FMV\wdb_files\mod"
& "..\..\ff13tool" -i "$GAME\white_data\sys\filelistu.win32.bin" "$GAME\white_data\sys\white_imgu.win32.bin" db\resident\movie_items_us.win32.wdb
Pop-Location
```

`ff13tool` exits with code 1 even when it works. Judge it by its output: it prints four lines, starting `Added`, `Updated`, `Imported` and `Wrote`. A first install through this route was not tested.

#### Verify

```powershell
(Get-ChildItem "$GAME\white_data\movie" -Filter *.wmp).Count          # 106 with all packs

# Each installed .wmp is its source .bin plus a 16-byte header.
Get-ChildItem "$FMV\movie\*.bin" | ForEach-Object {
  $w = Get-Item ("$GAME\white_data\movie\" + $_.BaseName + ".wmp") -ErrorAction SilentlyContinue
  if (-not $w -or $w.Length -ne $_.Length + 16) { "MISMATCH  $($_.Name)" }
}
```

The person confirms the opening cutscene plays in HD.

#### Roll back

Restore `$BK\sys_before_fmv`. The `.wmp` files in `white_data\movie` stay until Steam's file verification replaces them with the originals.
