# dirty noise — example projects

The library of example projects of the dirty noise audio editor (a code name). The editor on the phone reads the list
from `test/library.xml` and imports a project from its zip.

- `test/library.xml`: `<library><project name='…' file='….zip' bytes='…'/></library>`, the projects by name; `file` is
  relative to the list and `bytes` is the size of the zip.
- `test/<name>.zip`: one project folder at the root of the zip (`<name>/<name>.dfp`, `<name>/patches/…`,
  `<name>/instruments/…`).

The files are written by a packing script from the editor's own repository; they are not edited here by hand.
