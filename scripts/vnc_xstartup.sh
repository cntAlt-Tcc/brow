#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS

# start the XFCE desktop
startxfce4 &

# wait for desktop session to initialize
sleep 5

# start Google Chrome in the user profile directory
/usr/bin/google-chrome \
  --no-sandbox \
  --disable-gpu \
  --disable-software-rasterizer \
  --disable-dev-shm-usage \
  --user-data-dir=/home/headless/.config/google-chrome \
  --window-size=1600,900 \
  --start-maximized \
  --disable-extensions \
  --disable-background-networking \
  --disable-sync \
  --disable-default-apps \
  --disable-translate \
  &
