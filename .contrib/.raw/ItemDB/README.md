# ItemDB exports

This folder contains item data collected in game and exported to SavedVariables.
To collect the data, use `/attfinditems`, a command available only in ATT Classic.

## File format

Each Lua file must define `DBContext`, `DBFileName`, and `ItemDB`.

```lua
DBContext = "CLASSICERA";
DBFileName = "01 - Classic Era";
ItemDB = {};
```

## Update an expansion

1. Replace the contents of `ItemDB` in the expansion's Lua file with the new export.
2. Update the patch number in the filename.
3. Run the Item Database Consolidator to rebuild `00 - Item DB/.dynamic` from the updated data.
