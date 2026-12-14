#!/bin/bash -eux

./scripts/build.sh
sudo ~/go/bin/mcumgr --conntype serial --connstring "dev=/dev/tty${1:-ACM0},baud=115200" image upload build/framework_cb_matrix/zephyr/zmk.signed.bin
sudo ~/go/bin/mcumgr --conntype serial --connstring "dev=/dev/tty${1:-ACM0},baud=115200" reset
