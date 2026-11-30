# smx-coop-infra

Infraestructura multi-VLAN sobre KVM/libvirt y cloud-init para **SMX-Coop** (Fase 5).

## Componentes desplegados
- **smx-router** (`192.168.40.129` WAN, gateways VLAN 10 `192.168.10.1`, VLAN 20 `192.168.20.1`, VLAN 30 `192.168.30.1`): encaminamiento inter-VLAN, NAT y `dnsmasq` (`smx-coop.local`, DHCP VLAN 20).
- **smx-dir-mgmt** (`192.168.10.10/24` VLAN 10): servidor OpenLDAP (`dc=smx-coop,dc=local`) con OUs (`Grups`, `Usuaris`), grupos (`Administradors`, `Treballadors`, `Administracio`) y usuarios de prueba.
- **smx-web-dmz** (`192.168.30.10/24` VLAN 30): servidor web Nginx (`web.smx-coop.local`) con portal corporativo y endpoint `/api/contacte`.

---

## 1.4 Definición de VLANs y direccionamiento IP

| Zona / VLAN | Subred / Máscara | Gateway (`smx-router`) | Rol / Nodos principales |
| :--- | :--- | :--- | :--- |
| **WAN** | `192.168.40.0/24` (IP `192.168.40.129`) | Salida NAT / WAN | `smx-router` (salida exterior) |
| **VLAN 10 (MGMT)** | `192.168.10.0/24` | `192.168.10.1` | `smx-dir-mgmt` (`192.168.10.10/24`, OpenLDAP `dc=smx-coop,dc=local`) |
| **VLAN 20 (LAN)** | `192.168.20.0/24` | `192.168.20.1` | DHCP (`dnsmasq`), clientes LAN / Ubuntu Desktop |
| **VLAN 30 (DMZ)** | `192.168.30.0/24` | `192.168.30.1` | `smx-web-dmz` (`192.168.30.10/24`, Nginx `web.smx-coop.local`, `/api/contacte`) |

---

## 1.5 Matriz de seguridad entre zonas

| Origen \ Destino | **WAN (`192.168.40.129`)** | **VLAN 10 · MGMT (`192.168.10.0/24`)** | **VLAN 20 · LAN (`192.168.20.0/24`)** | **VLAN 30 · DMZ (`192.168.30.0/24`)** |
| :--- | :--- | :--- | :--- | :--- |
| **WAN** | — | **DENY** | **DENY** | **ALLOW** TCP 80, 443 (`smx-web-dmz`) |
| **VLAN 10 (MGMT)** | **ALLOW** (NAT / paquetes) | **ALLOW** (gestión / OpenLDAP) | **ALLOW** (administración / pruebas) | **ALLOW** (administración / pruebas) |
| **VLAN 20 (LAN)** | **ALLOW** (NAT / DNS) | **ALLOW** (autenticación / consulta LDAP) | **ALLOW** (DHCP / DNS `smx-coop.local` / LAN) | **ALLOW** TCP 80, 443 (`web.smx-coop.local`) |
| **VLAN 30 (DMZ)** | **ALLOW** (NAT / paquetes) | **ALLOW** (consulta LDAP si aplica) | **DENY** | **ALLOW** (interno DMZ) |
