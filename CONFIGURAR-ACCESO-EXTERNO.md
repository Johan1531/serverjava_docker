# Configurar acceso externo

### Paso 1: Descargar Playit
1. Ve a https://playit.gg/download
2. Descarga la versión para Windows
3. Ejecuta el instalador

### Paso 2: Configurar el túnel
1. Abre la aplicación Playit
2. Te pedirá crear una cuenta o iniciar sesión
3. Haz clic en "Add Tunnel"
4. Selecciona:
   - **Type**: TCP
   - **Local Port**: 25565
   - **Local IP**: localhost
5. Haz clic en "Create"

### Paso 3: Obtener la dirección
1. Verás tu túnel creado con una dirección como: `xxxxx.at.playit.gg:12345`
2. Comparte esa dirección con tus amigos
3. Ellos se conectan con esa dirección (incluyendo el puerto)

### Paso 4: Mantener activo
- Deja la aplicación Playit abierta mientras jueguen
- El servidor de Minecraft debe estar corriendo con: `docker-compose up -d`

---

## Alternativa: ngrok (también fácil)

### Paso 1: Crear cuenta
1. Ve a https://ngrok.com
2. Crea una cuenta gratuita
3. Descarga ngrok para Windows

### Paso 2: Configurar authtoken
```powershell
ngrok config add-authtoken TU_TOKEN_AQUI
```
(El token lo obtienes de tu dashboard de ngrok)

### Paso 3: Crear túnel
```powershell
ngrok tcp 25565
```

### Paso 4: Compartir dirección
- Verás algo como: `tcp://0.tcp.ngrok.io:12345`
- Tus amigos se conectan con: `0.tcp.ngrok.io:12345`

---

## Opción avanzada: Port Forwarding en router

Si prefieres no usar servicios externos:

1. **Encuentra tu IP local**:
   ```powershell
   ipconfig
   ```
   Busca "IPv4 Address" (ejemplo: 192.168.1.100)

2. **Accede a tu router**:
   - En el navegador: `192.168.1.1` o `192.168.0.1`
   - Usuario/Contraseña (comúnmente está en el router)

3. **Configura Port Forwarding**:
   - Busca "Port Forwarding", "NAT", o "Virtual Server"
   - Agrega una regla:
     - **Puerto externo**: 25565
     - **Puerto interno**: 25565
     - **IP interna**: Tu IP local (ejemplo: 192.168.1.100)
     - **Protocolo**: TCP y UDP

4. **Obtén tu IP pública**:
   - Google: "cuál es mi IP"
   - Comparte esa IP con tus amigos: `TU_IP_PUBLICA:25565`

⚠️ **Advertencia**: Esto expone tu IP pública y puede tener riesgos de seguridad.
