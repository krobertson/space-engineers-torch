#!/bin/sh

set -eux

export WINEDLLOVERRIDES="mscoree=n,b;mshtml=n,b"

# Install Space Engineers
steamcmd +force_install_dir /games/spaceengineers +login anonymous +@sSteamCmdForcePlatformType windows +app_update 298740 +quit

# Initialize wine
if [ ! -e $WINEPREFIX ]; then
  /usr/bin/wineboot --init --update
  /usr/local/bin/setupwinetricks.sh vcrun2022 corefonts dotnet48
  mkdir -p $WINEPREFIX
fi

cd /games/spaceengineers

# Install Torch
if [ ! -f /games/spaceengineers/.torch_installed ]; then
  wget -O /tmp/torch.zip https://build.torchapi.com/job/Torch/job/master/lastSuccessfulBuild/artifact/bin/torch-server.zip
  unzip -o /tmp/torch.zip -d /games/spaceengineers
  rm /tmp/torch.zip
  cp DedicatedServer64/steamclient64.dll DedicatedServer64/tier0_s64.dll DedicatedServer64/vstdlib_s64.dll .
  mkdir -p instance Plugins
  touch /games/spaceengineers/.torch_installed
fi

# Copy base config files, if needed
if [ ! -f /games/spaceengineers/Torch.cfg ]; then
  cp /opt/base/torch.cfg /games/spaceengineers/Torch.cfg
fi
if [ ! -f /games/spaceengineers/instance/SpaceEngineers-Dedicated.cfg ]; then
  cp /opt/base/dedicated.cfg /games/spaceengineers/instance/SpaceEngineers-Dedicated.cfg
fi

exec xvfb-run -a wine /games/spaceengineers/Torch.Server.exe -noupdate -autostart -nogui -console
