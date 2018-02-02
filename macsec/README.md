## Fun with MACsec  

The following Vagrant environment is based on:  
[MACsec: a different solution to encrypt network traffic](https://developers.redhat.com/blog/2016/10/14/macsec-a-different-solution-to-encrypt-network-traffic/)

Requires [Vagrant](https://www.vagrantup.com/) and [VirtualBox](https://www.virtualbox.org/)

Creates 3 Ubuntu 17.10 VMs in VirtualBox - 
macsec-1 & macsec-2 are the MACsec endpoints and are connected via a bridge through macsec-3.
You can use macsec-3 to dump the traffic traversing the bridge.

`setup.sh` (run when the VMs are created) sets up MACsec on 1 & 2 and the bridge on 3.

eth0 is NAT, eth1 is host-only, eth2/3 are internal networks

The `vagrant ssh` commands need to be run in 3 separate terminals
```
vagrant up
vagrant ssh macsec-1
vagrant ssh macsec-2
vagrant ssh macsec-3
```
On macsec-3
```
sudo tcpdump -i br0
```
On macsec-1
```
ping 10.1.1.2
```
