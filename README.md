# Mesa 25.0.7 for iOS arm64e (HakiOS, Adreno 618)

The OpenGL ES library iOS 18 is drawn with in HakiOS on miatoll: what is changed in Mesa 25.0.7, not Mesa itself.

- `mesa-25.0.7-darwin.patch`: apply to Mesa 25.0.7; the new files are under `src/`, to be copied over its tree.
- `mesa.sh` builds it, `mesa18.sh` packs `libOSMesa.8.dylib`, `shim18.sh` builds `libdarwin-gl.dylib`. Paths are those of the author's computer (`~/hakios`).

Much of it comes from the Bergamota project (`LICENSE.bergamota`); Mesa's own files stay under Mesa's licence.
No file of Apple's or of the phone's maker is here.
