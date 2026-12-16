#!/bin/bash

package_variant() {
    IN="$1"
    OUT="$2"

    if [[ -d "$IN/bin" ]] && compgen -G "$IN/bin/*" > /dev/null; then
        mkdir -p "$OUT/bin"
        cp -r "$IN"/bin/* "$OUT/bin"
    fi

    if [[ -d "$IN/include" ]] && compgen -G "$IN/include/*" > /dev/null; then
        mkdir -p "$OUT/include"
        cp -r "$IN"/include/* "$OUT/include"
    fi

    if [[ -d "$IN/lib" ]] && compgen -G "$IN/lib/*" > /dev/null; then
        mkdir -p "$OUT/lib"
        cp -r "$IN"/lib/* "$OUT/lib"
    fi

    if [[ -d "$IN/share/doc/ffmpeg" ]] && compgen -G "$IN/share/doc/ffmpeg/*" > /dev/null; then
        mkdir -p "$OUT/doc"
        cp -r "$IN"/share/doc/ffmpeg/* "$OUT/doc"
    fi

    if [[ -d "$IN/share/man" ]] && compgen -G "$IN/share/man/*" > /dev/null; then
        mkdir -p "$OUT/man"
        cp -r "$IN"/share/man/* "$OUT/man"
    fi

    if [[ -d "$IN/share/ffmpeg" ]] && compgen -G "$IN/share/ffmpeg/*.ffpreset" > /dev/null; then
        mkdir -p "$OUT/presets"
        cp "$IN"/share/ffmpeg/*.ffpreset "$OUT/presets"
    fi
}
