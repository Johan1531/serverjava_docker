# Configurar acceso externo con Playit.gg

## ¿Qué es Playit.gg?
Servicio **GRATIS** que crea un túnel para que tus amigos se conecten sin configurar tu router.

## Pasos para configurar

### 1. Detén el servidor actual
```bash
docker-compose down
```

### 2. Usa la nueva configuración
```bash
docker-compose -f docker-compose-playit.yml up -d
```

### 3. Obtén el link de configuración
```bash
docker-compose -f docker-compose-playit.yml logs playit
```

Verás algo como:
```
Claim your agent by visiting https://playit.gg/claim/xxxxx-xxxxx
```

### 4. Configura en el navegador
1. Abre ese link en tu navegador
2. Crea una cuenta o inicia sesión en playit.gg
3. Configura un túnel TCP en el puerto **25565**
4. Te darán una dirección como: `xxxxx.at.playit.gg`

### 5. Comparte la dirección
Tus amigos se conectan con: `xxxxx.at.playit.gg` (sin puerto)

## Ventajas
✅ Gratis  
✅ No necesitas configurar el router  
✅ No expones tu IP real  
✅ Fácil de usar  

## Desventajas
⚠️ Puede tener algo de latencia adicional  
⚠️ Dependes de un servicio externo  
