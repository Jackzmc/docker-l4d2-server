#!/bin/bash
BASE=/server/left4dead2/
if [[ -d "/cfg" ]]; then 
    # Ensure two writable files saved
    echo Linking cfg/banned_ip.cfg, cfg/banned_user.cfg
    for f in banned_ip.cfg banned_user.cfg; do
        ln -sfn "/cfg/$f" "$CFG/$f"   # target may not exist yet — that's fine
    done
    echo Linking cfg content
    for src in /cfg/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/cfg/$(basename "$src")"
    done

    echo Linking cfg/sourcemod content
    for src in /cfg/sourcemod/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/cfg/sourcemod/$(basename "$src")"
    done
fi
# TODO: addons like stripper need to be mounted. figure out recursive mount and clean this file up
if [[ -d "/addons" ]]; then
    echo Linking addons content
    for src in /addons/*.vpk; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/$(basename "$src")"
    done
fi
if [[ -d "/metamod" ]]; then
    echo Linking metamod content
    for src in /metamod/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/metamod/$(basename "$src")"
    done
fi
if [[ -d "/sourcemod" ]]; then
    mkdir /sourcemod/data || true # ensure data folder is symlinked
    echo Linking sourcemod/plugins content
    for src in /sourcemod/plugins/*.smx; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/plugins/$(basename "$src")"
    done

    echo Linking sourcemod/translations content
    for src in /sourcemod/translations/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/translations/$(basename "$src")"
    done

    echo Linking sourcemod/extensions content
    for src in /sourcemod/extensions/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/extensions/$(basename "$src")"
    done

    echo Linking sourcemod/gamedata content
    for src in /sourcemod/gamedata/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/gamedata/$(basename "$src")"
    done

    echo Linking sourcemod/data
    ln -sfn /sourcemod/data "$BASE/addons/sourcemod/data"

    echo Linking sourcemod/configs content
    for src in /sourcemod/configs/*; do
        [ -e "$src" ] || continue
        ln -sfn "$src" "$BASE/addons/sourcemod/configs/$(basename "$src")"
    done
fi
./srcds_run -game left4dead2 "$@"