image contains baked in metamod + sourcemod

## ENV

The sourcemod and meta version can be retrieved from `SOURCEMOD_VERSION` and `METAMOD_VERSION` env in the image. As well, there is `SOURCEMOD_URL` and `METAMOD_URL` that give the url to the tar.gz file for the respective version

## Mounts

User can mount these folders:
* `/cfg` -> `/server/left4dead2/cfg/`
* `/cfg/sourcemod` -> `/server/left4dead2/cfg/sourcemod`
* `/addons` -> `/server/left4dead2/addons/`
* `/sourcemod/{configs,extensions,data,gamedata,plugins,translations}` -> `/server/left4dead2/addons/sourcemod/`

Files in those mounts are symlinked on start to their correct folders

If you want to persist logs, you can mount `/server/left4dead2/addons/sourcemod/logs`

## Entrypoint & Command

The image's entrypoint will symlink the mounted folders and then run
`./srcds_run -game left4dead2 "$@"` where `"$@"` is the passed in command.