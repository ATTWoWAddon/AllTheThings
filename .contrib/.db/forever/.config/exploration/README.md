# Estimate missing exploration coordinates for Forever

Use this tool to fill gaps in Forever's exploration data. It estimates where a
player might discover an area from the part of the zone map that the game
reveals. An area can have coordinates on more than one map. Points collected
in game take precedence for each area and map. [Generator](ExplorationPositions.py)

## Generate a preview

Run the generator from this directory with Python 3.8 or later. The output
directory must already exist. In a POSIX shell, create a temporary directory
so you can review the results alongside the checked-in files.

```sh
review_dir=$(mktemp -d)
python3 ExplorationPositions.py --out "$review_dir"
```

In PowerShell, use `py -3 ExplorationPositions.py --out "$env:TEMP"` to
write the two preview files to your temporary directory.

The script reads four DB2 tables from the sibling Wago directory and harvested
points from the Lua export beside the script. To specify both inputs explicitly,
reuse the POSIX shell's preview directory. [Wago tables](../.wago) ·
[Harvested coordinates](ExplorationAreaPositionDB.lua)

```sh
python3 ExplorationPositions.py --wago ../.wago --export ExplorationAreaPositionDB.lua --out "$review_dir"
```

Each CSV filename has the form `TableName.<build>.csv`. The script selects the
highest numeric build for each table independently and ignores locale-specific
filenames. Use four tables from the same build for a build-specific comparison.
The build printed in the output comes from `AreaTable`.

| Table | What the script reads |
| --- | --- |
| `AreaTable` | Area names and parent areas used to find each zone |
| `UiMap` | Map names and the map type used to identify zone maps |
| `UiMapAssignment` | Assignments from zone area IDs to UI map IDs |
| `WorldMapOverlay` | Area IDs and rectangles for each piece of map art |

Supply the harvested export to compare estimates with observed positions. If
the export file is missing, the script treats the set of harvested points as
empty and generates estimates for every eligible area/map pair.

## How an estimate is chosen

Each map art goes to the zone map receiving the most votes from its overlay
areas. For each area on that map, the script takes the centre of the largest
overlay piece, using a piece's hit rectangle when it has positive area and its
texture rectangle otherwise. It converts the centre to map coordinates on a
0–100 scale and rounds each coordinate to one decimal place.

If several map arts cover the area on that map, the script compares their
estimates with harvested points on the map. When all candidate arts have
comparisons, it uses the art with the smallest mean distance. Otherwise it
uses the highest map art ID. Areas without overlay pieces yield no estimate.
A rectangle centre can be far from the spot where a player actually discovers
the area.

## Review the outputs

-   [ExplorationPositions.lua](ExplorationPositions.lua) contains estimates for
    area/map pairs missing from the harvested export. Each row identifies the
    area, map, and rectangle used (`hit` or `texture`). When the generated Lua
    runs, it fills only empty coordinate lists in
    `ExportDB.ExplorationAreaPositionDB`. A pair with even one harvested point
    keeps its full list.
-   [ExplorationPositions_Report.txt](ExplorationPositions_Report.txt) counts
    estimated, compared, and skipped entries. Its distances measure how far
    the estimated centre is from the nearest harvested point in map-coordinate
    units. The rectangle count shows how many compared pairs have at least one
    harvested point inside the chosen rectangle. To investigate an outlier,
    use the area and map IDs in the largest-disagreements list. The final
    sections identify alternative arts whose centres differ by more than one
    unit and give the reasons for skipped overlay areas.

To regenerate the two files in this directory after reviewing a preview, run
`python3 ExplorationPositions.py`. The harvested Lua export is a separate input.
