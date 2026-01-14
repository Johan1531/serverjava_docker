# Servidor de Minecraft con Docker

Servidor de Minecraft Java Edition ejecutado en Docker con acceso externo mediante Playit.gg.

## Requisitos

- Docker Desktop instalado y ejecutándose
- Minecraft Java Edition (versión 1.21.11 o superior)
- Cuenta gratuita en Playit.gg (para acceso externo)

## Instalación

### 1. Clonar o descargar este repositorio

### 2. Iniciar Docker Desktop
Asegúrate de que Docker Desktop esté ejecutándose antes de continuar.

### 3. Iniciar el servidor de Minecraft
```powershell(Terminal)
docker start minecraft-server
```

Si es la primera vez, el servidor descargará los archivos necesarios. Esto puede tomar varios minutos.

### 4. Configurar acceso externo con Playit.gg

#### 4.1. Crear agente Docker
Visita https://playit.gg/account/agents y haz clic en "Create a new docker based agent".

#### 4.2. Ejecutar el agente
Copia el comando proporcionado (similar a):
```powershell
docker run -d --restart unless-stopped --name playit-tunnel -e SECRET_KEY=tu_secret_key -v playit-data:/root/.config/playit ghcr.io/playit-cloud/playit-agent:latest
```

#### 4.3. Conectar agente a la red del servidor
```powershell
docker network connect minecraft_default playit-tunnel
```

#### 4.4. Crear túnel
1. Ve a https://playit.gg/account/tunnels
2. Haz clic en "Add Tunnel"
3. Configura:
   - Region: Global Anycast (free)
   - Tunnel Type: Minecraft Java (game)
   - Enable Tunnel: Marcado
4. Haz clic en "Add Tunnel"

#### 4.5. Configurar dirección local
Obtén la IP del servidor de Minecraft:
```powershell
docker inspect minecraft-server -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}'
```

En la página del túnel, actualiza:
- Local Address: La IP obtenida (ejemplo: 172.18.0.2)
- Local Port: 25565

## Uso

### Iniciar servidor
```powershell
docker start minecraft-server playit-tunnel
```

### Detener servidor
```powershell
docker stop minecraft-server playit-tunnel
```

### Ver logs
```powershell
docker logs minecraft-server -f
```

### Reiniciar servidor
```powershell
docker restart minecraft-server
```

## Conectarse al servidor

### Conexión local
- Dirección: `localhost:25565`

### Conexión externa
- Dirección: `control-croatia.gl.joinmc.link` (o la dirección que Playit.gg te asignó)

## Configuración

Edita `docker-compose.yml` para modificar:

| Variable | Descripción | Valores |
|----------|-------------|---------|
| VERSION | Versión de Minecraft | LATEST, 1.21.11, 1.20.4, etc. |
| TYPE | Tipo de servidor | VANILLA, SPIGOT, PAPER, FORGE, FABRIC |
| MEMORY | Memoria RAM asignada | "2G", "4G", "8G", etc. |
| DIFFICULTY | Dificultad del juego | peaceful, easy, normal, hard |
| MODE | Modo de juego | survival, creative, adventure |
| MAX_PLAYERS | Jugadores máximos | Número entero |
| ONLINE_MODE | Autenticación Microsoft | TRUE, FALSE |
| OPS | Operadores | Usuarios separados por comas |
| WHITELIST | Lista blanca | Usuarios separados por comas |

Después de modificar, reinicia el servidor para aplicar cambios.

## Estructura de archivos

```
minecraft/
├── docker-compose.yml          # Configuración del servidor
├── data/                        # Datos persistentes del servidor
│   ├── world/                   # Mundo principal
│   ├── server.properties        # Propiedades del servidor
│   └── logs/                    # Registros
└── README.md                    # Este archivo
```

## Solución de problemas

### El servidor no inicia
- Verifica que Docker Desktop esté ejecutándose
- Ejecuta `docker logs minecraft-server` para ver errores

### No puedo conectarme externamente
- Verifica que el túnel de Playit esté activo en https://playit.gg/account/tunnels
- Confirma que ambos contenedores estén corriendo: `docker ps`
- Verifica que la dirección local del túnel sea correcta

### Error de autenticación
- Si aparece "la sesión no es válida", cambia `ONLINE_MODE` a `FALSE` en docker-compose.yml
- Reinicia el servidor después del cambio

## Notas

- Los datos del mundo se guardan en `./data` y persisten entre reinicios
- El servidor se pausará automáticamente después de 60 segundos sin jugadores
- Con `ONLINE_MODE: FALSE`, cualquier persona puede conectarse sin validación de cuenta
