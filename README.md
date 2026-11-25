# smx-coop-infra

Infraestructura multi-VLAN sobre KVM/libvirt y cloud-init para **SMX-Coop** (Fase 5).

## Componentes desplegados
- **smx-router** (`192.168.40.129` WAN, gateways VLAN 10 `192.168.10.1`, VLAN 20 `192.168.20.1`, VLAN 30 `192.168.30.1`): encaminamiento inter-VLAN, NAT y `dnsmasq` (`smx-coop.local`, DHCP VLAN 20).
- **smx-dir-mgmt** (`192.168.10.10/24` VLAN 10): servidor OpenLDAP (`dc=smx-coop,dc=local`) con OUs (`Grups`, `Usuaris`), grupos (`Administradors`, `Treballadors`, `Administracio`) y usuarios de prueba.
- **smx-web-dmz** (`192.168.30.10/24` VLAN 30): servidor web Nginx (`web.smx-coop.local`) con portal corporativo y endpoint `/api/contacte`.
