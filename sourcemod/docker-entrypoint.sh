#!/bin/bash
BASE=/server/left4dead2/
if [[ -d "/cfg" ]]; then 
    echo Linking cfg
    for src in /cfg/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/cfg/$(basename "$src")"
    done

    echo Linking cfg/sourcemod
    for src in /cfg/sourcemod/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/cfg/sourcemod/$(basename "$src")"
    done
fi
if [[ -d "/addons" ]]; then
    echo Linking addons
    for src in /addons/*.vpk; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/$(basename "$src")"
    done
fi
if [[ -d "/sourcemod" ]]; then
    echo Linking plugins
    for src in /sourcemod/plugins/*.smx; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/plugins/$(basename "$src")"
    done

    echo Linking translations
    for src in /sourcemod/translations/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/translations/$(basename "$src")"
    done

    echo Linking gamedata
    for src in /sourcemod/gamedata/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/gamedata/$(basename "$src")"
    done

    echo Linking data
    for src in /sourcemod/data/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/data/$(basename "$src")"
    done

    echo Linking configs
    for src in /sourcemod/configs/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/configs/$(basename "$src")"
    done
fi
./srcds_run -game left4dead2 "$@"