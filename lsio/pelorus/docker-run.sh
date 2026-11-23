# Pelorus is the AI agent interface built into
# [Selkies](https://github.com/selkies-project/selkies). It describes the
# desktop to an LLM as text, the windows the Selkies window manager places and
# the controls applications expose over the Linux accessibility tree (AT-SPI),
# and drives it with mouse, keyboard, window and screenshot actions from a chat.
# This image runs Pelorus on the Selkies desktop with a split pane web
# interface.

. ./.env
docker run -d \
  --name=pelorus \
  -e PUID=${PUID:-1000} `# Run 'id [USER]' for the owner of the host volume directories to get the UID to use here.` \
  -e PGID=${PGID:-1000} `# Run 'id [USER]' for the owner of the host volume directories to get the GID to use here.` \
  -e TZ=${TZ:-Etc/UTC} `# specify a timezone to use, see this [list](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones#List).` \
  -p 3000:3000 `# Pelorus split pane GUI HTTP, must be proxied.` \
  -p 3001:3001 `# Pelorus split pane GUI HTTPS.` \
  -v ${BASEDIR:-/srv/lsio}/pelorus/config:/config `# Users home directory in the container, stores local files and settings` \
  --shm-size="1gb" \
  --restart unless-stopped \
  lscr.io/linuxserver/pelorus:latest
