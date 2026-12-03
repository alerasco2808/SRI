# Scripts Apache – Actividad 2.2

| Script | Qué hace | Sintaxis |
| --- | --- | --- |
| `ejercicio1.sh` | Añade un puerto `Listen` a `/etc/apache2/ports.conf` si no existe y reinicia Apache | `sudo ./ejercicio1.sh <puerto>` |
| `ejercicio2.sh` | Añade un dominio e IP a `/etc/hosts` si el dominio no existe | `sudo ./ejercicio2.sh <dominio> <ip>` |
| `ejercicio3.sh` | Crea una página HTML con título, cabecera y mensaje | `./ejercicio3.sh <fichero.html> "<título>" "<cabecera>" "<mensaje>"` |

Todos los scripts comprueban el número de parámetros y muestran la sintaxis correcta si no es el esperado.
