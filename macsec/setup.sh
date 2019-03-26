#!/usr/bin/env bash

if [ $HOSTNAME == 'macsec-1' ]; then
  ip link add link eth2 macsec0 type macsec encrypt on
  ip macsec add macsec0 tx sa 0 pn 1 on key 00 b974ce7834610385504349467c65f42e
  ip macsec add macsec0 rx port 1 address 08:00:27:ec:ff:e2
  ip macsec add macsec0 rx port 1 address 08:00:27:ec:ff:e2 sa 0 pn 1 on key 01 571f3f0de01e4fb66b8ff41c7801128c
  ip link set eth2 up
  ip link set macsec0 up
  ip addr add 10.1.1.1/24 dev macsec0
fi   

if [ $HOSTNAME == 'macsec-2' ]; then
  ip link add link eth2 macsec0 type macsec encrypt on
  ip macsec add macsec0 tx sa 0 pn 1 on key 01 571f3f0de01e4fb66b8ff41c7801128c
  ip macsec add macsec0 rx port 1 address 08:00:27:6b:6c:8e
  ip macsec add macsec0 rx port 1 address 08:00:27:6b:6c:8e sa 0 pn 1 on key 00 b974ce7834610385504349467c65f42e
  ip link set eth2 up
  ip link set macsec0 up
  ip addr add 10.1.1.2/24 dev macsec0
fi

if [ $HOSTNAME == 'macsec-3' ]; then
  apt-get install -y bridge-utils
  brctl addbr br0
  brctl addif br0 eth2 eth3
  ip link set eth2 up
  ip link set eth3 up
  ip link set br0 up
fi
