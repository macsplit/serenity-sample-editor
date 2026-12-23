# Sample Editor for SerenityOS

A graphical audio sample editor for [SerenityOS](https://github.com/SerenityOS/serenity), packaged as an
external port. It opens WAV and FLAC files, and provides waveform display, playback, and cut, copy and paste.

![Sample Editor on the SerenityOS desktop, with part of a waveform selected](Screenshots/sample-editor.png)

This is not part of SerenityOS and has not been accepted by the project.

Developed 2022-2026.

## Installing

You need a SerenityOS checkout that has already been built and installed to its `Build/<arch>/Root`
(`Meta/serenity.sh image` does this). Then:

```console
git clone https://github.com/macsplit/serenity-sample-editor.git
cd serenity-sample-editor
SERENITY_SOURCE_DIR=/path/to/serenity ./package.sh
cd /path/to/serenity
Meta/serenity.sh image
Meta/serenity.sh run
```

Sample Editor then appears in the Media category of the system menu.

`SERENITY_ARCH` and `SERENITY_TOOLCHAIN` are honoured as for any other port, as are the usual subcommands
such as `./package.sh build` and `./package.sh clean`.

Rebuild the port after updating SerenityOS: its libraries have no stable ABI or API.

## Tested versions

Built and tested on SerenityOS master at commit `048fee6d8c` (2026-12-22), x86_64 with the GNU toolchain, in QEMU.
Other architectures and the Clang toolchain have not been tested.

## Known limitations

- Saving as FLAC is often refused. SerenityOS cannot currently write and read back all audio as FLAC correctly, so
  every save is checked against the original audio before it replaces a file. If a save is refused, nothing is
  changed; save as WAV instead.
- WAV files can only be saved as 8-bit or 16-bit.
- The waveform of a FLAC file can stop slightly before the end of the audio.

## License

BSD 2-Clause, see [LICENSE](LICENSE).
