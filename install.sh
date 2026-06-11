#!/bin/bash

#? DEPRECATED — use the Docker image instead.
#?
#? This installer targeted Amazon Linux (2018.03) and Amazon Linux 2, whose
#? openswan/xl2tpd packages came from EPEL. Amazon Linux 2 reaches end of
#? support on 2026-06-30 and Amazon Linux 2023 ships neither package (no
#? EPEL support, and they are not in SPAL either), so the host-install path
#? has no future. The config templates in conf/ now target the libreswan 4
#? syntax used by the Docker image and are no longer compatible with the
#? libreswan 3.x that AL2's EPEL "openswan" package provides.
#?
#? Run the containerized server instead (works on AL2, AL2023, and any
#? Linux host with Docker):
#?
#?   docker run -d --name l2tpd --restart=always \
#?     --privileged --network=host \
#?     -v /lib/modules:/lib/modules:ro \
#?     -e IPSEC_PSK=your_psk \
#?     -e L2TP_USERNAME=your_user \
#?     -e L2TP_PASSWORD=your_password \
#?     alexzhangs/aws-ec2-xl2tpd
#?
#? See README.md for details. If you really need the legacy host install on
#? an Amazon Linux 2 host, check out the last pre-Docker revision:
#?
#?   git checkout 948e143 -- install.sh conf/
#?   bash install.sh -h
#?

awk '/^#\?/ {sub(/^#\? ?/, ""); print}' "$0" >&2
exit 255
