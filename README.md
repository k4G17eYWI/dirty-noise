# dirty noise — example projects

The library of example projects of the dirty noise audio editor (a code name). The editor on the phone reads the list
from `test/library.xml` and imports a project from its zip.

The examples hold no sample and no instrument: each patch plays a built-in sine or the microphone.

- `examples/1 sine`: a keyboard plays a sine synth into the output.
- `examples/2 arpeggiator`: a clock steps an arpeggiator over the scale Am into a synth.
- `examples/3 echo and reverb`: a keyboard plays a plucked synth into an echo, then a reverb.
- `examples/4 modulation`: a keyboard plays a synth through a band-pass filter whose cutoff a slow oscillator sweeps.
- `examples/mic_piano`: a button records the microphone, and a keyboard plays the take.

The first four names start with a number so that the picker, which sorts by name, lists them in this order. The middle
of the devices of each patch lies at (0, 0), so a patch opens around the centre of the screen. The earlier examples,
`deadfall` and `keys`, are gone from the folder and from the library, and the history of this repository keeps their
files. The samples of `deadfall` came from sources whose terms do not allow redistribution.

- `examples/<name>/`: the source of one project, `<name>.dfp` with its `patches/`.
- `tools/pack-examples.ps1`: `pwsh tools/pack-examples.ps1 examples test` writes `test/<name>.zip` for each project
  folder, with the project folder at the root of the zip, and `test/library.xml`. The same input gives the same zips.
- `test/library.xml`: `<library><project name='…' file='….zip' bytes='…'/></library>`, the projects by name; `file` is
  relative to the list and `bytes` is the size of the zip.

The zips in `test/` are written by the script; they are not edited by hand.
