#!/bin/bash

sudo apt install -y qemu-system-x86 websockify novnc
sudo mkdir -p /opt/srjos
sudo cp srj-os-0.1.0-amd64.iso /opt/srjos/

# Boot the live ISO, VNC bound to localhost only
qemu-system-x86_64 \
  -m 2048 -smp 2 \
  -cdrom /opt/srjos/srj-os-0.1.0-amd64.iso \
  -boot d -vga std \
  -netdev user,id=n0 -device e1000,netdev=n0 \
  -vnc 127.0.0.1:0 \
  -daemonize

# Bridge VNC to the browser
websockify -D --web /usr/share/novnc 6080 localhost:5900
