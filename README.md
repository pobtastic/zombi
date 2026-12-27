Zombi disassembly
=================

A disassembly of the [Spectrum](https://en.wikipedia.org/wiki/ZX_Spectrum)
version of [Zombi](https://en.wikipedia.org/wiki/Zombi_(1986_video_game)), created
using [SkoolKit](https://skoolkit.ca).

Decide which number base you prefer and then click the corresponding link below
to browse the latest release:

* [Zombi disassembly](https://pobtastic.github.io/zombi/) (hexadecimal; mirror [here](https://skoolkit.arcadegeek.co.uk/zombi/))
* [Zombi disassembly](https://pobtastic.github.io/zombi/dec/) (decimal; mirror [here](https://skoolkit.arcadegeek.co.uk/zombi/dec/))

To build the current development version of the disassembly, first obtain
[SkoolKit](https://github.com/skoolkid/skoolkit). Then:

    $ skool2html.py -H sources/zomb.skool

This builds the hexadecimal version. For decimal, use `-D` instead of `-H`.

To build an assembly language source file that can be fed to an assembler:

    $ skool2asm.py -H sources/zomb.skool > zomb.asm

Disclaimer
----------

You will need to own the original game in order to disassemble the game code.

1990 [UbiSoft Ltd](https://en.wikipedia.org/wiki/Ubisoft)
