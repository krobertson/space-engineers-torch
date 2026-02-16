# Space Engineers Torch

This is a container for running a Space Engineers dedicated server using Torch
from within a Docker container on a Linux host.

The image is working as of February 2026 with the latest Torch and Space
Engineers v1.208 release.

## Usage

On first startup, it will download the Space Engineers Dedicated Server from
steam, so you can expect the first startup to be slow. It will also download
the latest build of Torch and apply some base level configuration files.

If the Steam install fails with something like "Missing Configuration", simply
run it again. Sometimes steamcmd is a bit finicky.

To run a game server with the image, just use:

```shell
docker run-p 27016:27016/udp -p 8766:8766/tcp -p 8080:8080/tcp \
  -v games:/games ghcr.io/krobertson/space-engineers-torch:latest
```

The volume mount is the most important piece to ensure the game itself is
persisted between restarts.

On each startup, the container will check to update Space Engineers.

## Configuration

On first run, the script will apply some base configuration files for the game
and torch. After that, it will not overwrite any changes. You can edit these
files to change your ports, plugins, mods, game settings, etc. The important
files are:

* `/games/spaceengineers/Torch.cfg` - Torch configuration file. Update this
  to specify Torch plugins to install. See below sections for more info.
* `/games/spaceengineers/instance/SpaceEngineers-Dedicated.cfg` - Space
  Engineers configuration file
* `/games/spaceengineers/.torch_installed` - Removing this file will trigger
  Torch to be downloaded/updated. Use this if Torch releases a new verison.

Other noteworthy files or locations within the image that you should know of:

* `/games/spaceengineers/Plugins` - This is where the Torch plugin files
  themselves will be placed. You can manually upload ones here, or remove them
  for cleanup.
* `/games/spaceengineers/instance/` - Here is where you will most likely find
  configuration files for any Torch plugins you installed.
* `/games/spaceengineers/instance/Saves/<worldname>` - Depending on some of
  the settings in the dedicated server config, you'll find your actual world
  files here. The `Backups` directory will have local game backups. Other
  important files include the `Sandbox_config.sbc`, where you could specify
  game settings after the server has initially started, including game mods.
* `/games/spaceengineers/Logs` - A number of logs are written here, in
  addition to the game's standard output. This can be useful to check for
  debugging or tracking things, like player grids being cleaned up. You might
  also want to periodically clean them up, as the game does nothing to compress
  or rotate them out.

### Torch Plugins

TBD

### Game Mods

TBD

### Backups

This image doesn't instrument any backup management. Ideally, would recommend
another container running along side the game, with the same volume mount, and
have it instrument additional backups of specific data.
