# SMX-Coop · Infraestructura TIC Integral (IsardVDI · Ubuntu 26.04 LTS)

## Misión y Objetivo
Diseñar, virtualizar, desplegar y automatizar toda la infraestructura de red, servidores, seguridad y servicios colaborativos de una cooperativa tecnológica, simulando un entorno de producción real con estándares empresariales.

- **Plataforma de virtualización:** IsardVDI
- **Sistema operativo base:** Ubuntu 26.04 LTS (`ubuntu-26.04-live-server-amd64` y `ubuntu-26.04-desktop-amd64`)
- **Repositorio oficial:** https://github.com/jvelasco-lgtm/smx-coop-infra

## Topología Multi-VLAN y Máquinas Virtuales (IsardVDI)
| Máquina Virtual | Plantilla IsardVDI | Redes asignadas | Rol / Servicios |
| :--- | :--- | :--- | :--- |
| `smx-router` | `ubuntu-26.04-live-server-amd64` | `Default` (WAN) + `Personal1` (VLAN 10) + `Personal2` (VLAN 20) + `Personal3` (VLAN 30) | Enrutamiento inter-VLAN, NAT, cortafuegos, DHCP y DNS (`smx-coop.local`) |
| `smx-dir-mgmt` | `ubuntu-26.04-live-server-amd64` | `Personal1` (VLAN 10 MGMT) | Directorio centralizado (OpenLDAP / FreeIPA), gestión interna |
| `smx-web-dmz` | `ubuntu-26.04-live-server-amd64` | `Personal3` (VLAN 30 DMZ) | Servidor Web (`Nginx`), aplicación/tienda y API `/api/contacte` |
| `smx-client-desktop` | `ubuntu-26.04-desktop-amd64` | `Personal2` (VLAN 20 LAN) | Estación cliente de pruebas y validación |

## Estructura del Repositorio
- `router/dnsmasq/`: Configuración de DNS y DHCP.
- `dir-mgmt/ldap/`: Estructura LDIF (`dc=smx-coop,dc=local`), OUs, grupos y usuarios.
- `web-dmz/nginx-api/`: Virtual host Nginx (`smx-coop.nginx.conf`), web y API de contacto.
- `docs/`: Documentación funcional, pruebas de cliente y evidencias.
