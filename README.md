# dirty noise — example projects

The library of example projects of the dirty noise audio editor (a code name). The editor on the phone reads the list
from `test/library.xml` and imports a project from its zip.

> **The rights of the samples are not cleared.** Many samples of `examples/deadfall` come from sources whose terms do
> not allow redistribution, or whose source is unknown (`examples/deadfall/SAMPLE-SOURCES.md`). The library is for
> private testing only until they are cleaned up. The history of this repository keeps the old files too.

- `examples/<name>/`: the source of one project, `<name>.dfp` with its `patches/` and `instruments/`. The sound is Ogg
  Vorbis.
- `tools/pack-examples.ps1`: `pwsh tools/pack-examples.ps1 examples test` writes `test/<name>.zip` for each project
  folder, with the project folder at the root of the zip, and `test/library.xml`. The same input gives the same zips.
- `test/library.xml`: `<library><project name='…' file='….zip' bytes='…'/></library>`, the projects by name; `file` is
  relative to the list and `bytes` is the size of the zip.

The zips in `test/` are written by the script; they are not edited by hand.
