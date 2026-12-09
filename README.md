# dirty noise — example projects

The library of example projects of the dirty noise audio editor (a code name). The editor on the phone reads the list
from `test/library.xml` and imports a project from its zip.

The library holds one project, `examples`, so one import gives every example. Its patches hold no sample and no
instrument: each plays a built-in sine or the microphone.

- `1 sine`: a sine oscillator of 440 Hz straight into the output, nothing else.
- `2 arpeggiator`: a clock steps an arpeggiator over the scale Am into a synth.
- `3 echo and reverb`: a keyboard plays a plucked synth into an echo, then a reverb.
- `4 modulation`: a slow oscillator (0.5 Hz) moves the pitch of a sine of 440 Hz an octave up and down, into the output.
- `5 mic piano`: a button records the microphone, and a keyboard plays the take.

The names start with a number so that the patches screen, which sorts by name, lists them in this order. The middle of
the devices of each patch lies at (0, 0), so a patch opens around the centre of the screen. The earlier examples,
`deadfall` and `keys`, are gone from the folder and from the library, and the history of this repository keeps their
files. The samples of `deadfall` came from sources whose terms do not allow redistribution.

- `examples/<name>/`: the source of one project, `<name>.dfp` with its `patches/`; today only `examples/examples`.
- `tools/pack-examples.ps1`: `pwsh tools/pack-examples.ps1 examples test` writes `test/<name>.zip` for each project
  folder, with the project folder at the root of the zip, and `test/library.xml`. The same input gives the same zips.
- `test/library.xml`: `<library><project name='…' file='….zip' bytes='…'/></library>`, the projects by name; `file` is
  relative to the list and `bytes` is the size of the zip.

The zips in `test/` are written by the script; they are not edited by hand.
