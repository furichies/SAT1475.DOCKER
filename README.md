# Micro1475 - Sistema de Gestión de Tienda y SAT

Sistema completo de gestión para tienda de informática con servicio técnico integrado (SAT). Desarrollado con Next.js 15, Prisma, SQLite y Bun, completamente dockerizado para un despliegue rápido y sencillo.

## 📋 Características Principales

- 🛒 **Tienda Online**: Catálogo de productos con filtros avanzados, carrito de compras y gestión de pedidos
- 🔧 **Sistema SAT**: Gestión completa de tickets de soporte técnico con seguimiento en tiempo real
- 👥 **Gestión de Usuarios**: Sistema de autenticación con roles (cliente, técnico, admin, superadmin)
- 📊 **Panel de Administración**: Dashboard completo para gestión de productos, pedidos, tickets y clientes
- 📄 **Generación de PDFs**: Informes de pedidos y tickets con códigos QR para seguimiento
- 📱 **Diseño Responsive**: Interfaz moderna y adaptable a todos los dispositivos
- 🔐 **Autenticación Segura**: Sistema de login con NextAuth.js y bcrypt
- 🐳 **Dockerizado**: Despliegue rápido con Docker y Docker Compose

## 🐳 Instalación con Docker (Recomendado)

### Requisitos Previos

- **Docker Engine** y **Docker Compose** instalados en tu sistema
- **Git** para clonar el repositorio

### 1. Instalación de Docker

#### 🐧 Linux (Ubuntu/Debian)

Sigue la guía oficial de Docker:

**Instalación mediante el repositorio oficial:**

1. Actualiza el índice de paquetes e instala los requisitos previos:
```bash
sudo apt-get update
sudo apt-get install ca-certificates curl gnupg
```

2. Añade la clave GPG oficial de Docker:
```bash
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg
```

3. Añade el repositorio de Docker a las fuentes de APT:
```bash
echo \
  "deb [arch="$(dpkg --print-architecture)" signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  "$(. /etc/os-release && echo "$VERSION_CODENAME")" stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
```

4. Instala Docker Engine, Docker Compose y containerd:
```bash
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

5. Verifica la instalación:
```bash
sudo docker --version
docker compose version
```

6. (Opcional) Añade tu usuario al grupo docker para no usar `sudo`:
```bash
sudo usermod -aG docker $USER
newgrp docker
```

**📚 Documentación oficial:** https://docs.docker.com/engine/install/ubuntu/

#### 🪟 Windows

Sigue la guía oficial de Docker Desktop:

1. **Requisitos del sistema:**
   - Windows 10 64-bit: Pro, Enterprise, o Education (Build 19041 o superior)
   - WSL 2 habilitado

2. **Descargar Docker Desktop:**
   - Visita: https://www.docker.com/products/docker-desktop/
   - Descarga e instala **Docker Desktop para Windows**

3. **Instalación:**
   - Ejecuta el instalador descargado
   - Asegúrate de habilitar la opción **"Use WSL 2 instead of Hyper-V"**
   - Reinicia el sistema cuando se te solicite

4. **Verifica la instalación:**
   - Abre PowerShell o CMD
   ```powershell
   docker --version
   docker compose version
   ```

**📚 Documentación oficial:** https://docs.docker.com/desktop/install/windows-install/

### 2. Clonar el Repositorio

```bash
git clone <URL_DEL_REPOSITORIO>
cd SAT1475
```

### 3. Configurar Variables de Entorno (Opcional)

El proyecto funciona con valores por defecto, pero puedes personalizar la configuración creando un archivo `.env` en la raíz del proyecto:

```bash
# Linux/macOS
cat > .env << EOF
DATABASE_URL=file:/app/persistent/dev.db
NEXTAUTH_SECRET=tu-secreto-aleatorio-muy-seguro-cambiar-en-produccion
NEXTAUTH_URL=http://localhost:3000
IMAGE_SERVICE_URL=http://image-service:3002
EOF
```

```powershell
# Windows PowerShell
@"
DATABASE_URL=file:/app/persistent/dev.db
NEXTAUTH_SECRET=tu-secreto-aleatorio-muy-seguro-cambiar-en-produccion
NEXTAUTH_URL=http://localhost:3000
IMAGE_SERVICE_URL=http://image-service:3002
"@ | Out-File -FilePath .env -Encoding ASCII
```

> **⚠️ IMPORTANTE:** Cambia `NEXTAUTH_SECRET` por un valor aleatorio seguro en producción.

### 4. Construcción y Ejecución

Construye y levanta todos los servicios con un solo comando:

```bash
docker compose up --build -d
```

**Desglose del comando:**
- `docker compose up`: Levanta los servicios definidos en `docker-compose.yml`
- `--build`: Construye las imágenes antes de levantar los contenedores
- `-d`: Modo detached (segundo plano)

La primera vez tomará varios minutos ya que descarga las imágenes base y construye la aplicación. Las siguientes ejecuciones serán mucho más rápidas.

### 5. Propagar Datos Iniciales (Seed)

Una vez que los contenedores estén corriendo, necesitas poblar la base de datos con datos de ejemplo:

**Opción 1: Ejecutar los scripts desde el contenedor**

```bash
# Poblar productos
docker compose exec app bun /app/scripts/seed-productos.ts

# Poblar técnicos
docker compose exec app bun /app/scripts/seed-tecnicos.ts
```

**Opción 2: Usando Bun localmente (si lo tienes instalado)**

```bash
# Poblar productos
bun scripts/seed-productos.ts

# Poblar técnicos
bun scripts/seed-tecnicos.ts
```

Esto creará:
- ✅ 12 productos de ejemplo (equipos completos, componentes y periféricos)
- ✅ 6 técnicos con diferentes niveles y especialidades
- ✅ Productos con ofertas y stock
- ✅ Estructura completa de la base de datos

### 6. Acceder a la Aplicación

Una vez que los servicios estén corriendo, accede a:

- 🌐 **Aplicación Principal**: http://localhost:3000
- 🖼️ **Servicio de Imágenes**: http://localhost:3002
- 📊 **Health Check**: http://localhost:3002/health

### 7. Iniciar Sesión

#### Usuario Cliente (creado automáticamente con el seed):
- 📧 **Email**: `cliente@microinfo.es`
- 🔑 **Contraseña**: `cliente123`

#### Crear Usuario Administrador:
Visita: http://localhost:3000/create-admin y crea tu cuenta de administrador.

## 🛠️ Comandos Útiles de Docker

### Gestión de Servicios

```bash
# Ver estado de los contenedores
docker compose ps

# Ver logs en tiempo real
docker compose logs -f

# Ver logs de un servicio específico
docker compose logs -f app
docker compose logs -f image-service

# Detener los servicios
docker compose down

# Detener y eliminar volúmenes (⚠️ elimina la base de datos)
docker compose down -v

# Reiniciar un servicio específico
docker compose restart app
```

### Gestión de Base de Datos

```bash
# Acceder al shell del contenedor de la app
docker compose exec app sh

# Generar el cliente de Prisma
docker compose exec app bunx prisma generate

# Aplicar migraciones
docker compose exec app bunx prisma db push

# Ver el estado de la base de datos
docker compose exec app bunx prisma studio
```

### Reconstrucción y Limpieza

```bash
# Reconstruir una imagen específica
docker compose build app

# Reconstruir sin usar caché
docker compose build --no-cache

# Eliminar imágenes antiguas
docker image prune -a

# Limpieza completa del sistema Docker
docker system prune -a --volumes
```

## 🐛 Posibles Problemas y Soluciones

### ❌ Error: Puerto 3000 o 3002 ya en uso

**Síntoma:**
```
Error starting userland proxy: listen tcp4 0.0.0.0:3000: bind: address already in use
```

**Solución:**
1. Identifica el proceso que está usando el puerto:
   ```bash
   # Linux/macOS
   sudo lsof -i :3000
   sudo lsof -i :3002
   
   # Windows
   netstat -ano | findstr :3000
   netstat -ano | findstr :3002
   ```

2. Detén el proceso o cambia los puertos en `docker-compose.yml`:
   ```yaml
   ports:
     - "0.0.0.0:3001:3000"  # Cambia 3001 por el puerto que prefieras
   ```

### ❌ Error: Cannot connect to the Docker daemon

**Síntoma:**
```
Cannot connect to the Docker daemon at unix:///var/run/docker.sock
```

**Solución:**
1. Verifica que Docker esté corriendo:
   ```bash
   # Linux
   sudo systemctl status docker
   sudo systemctl start docker
   
   # Windows
   # Abre Docker Desktop desde el menú de inicio
   ```

2. Añade tu usuario al grupo docker (Linux):
   ```bash
   sudo usermod -aG docker $USER
   newgrp docker
   ```

### ❌ Error: Database is locked

**Síntoma:**
```
SqliteError: database is locked
```

**Solución:**
1. Detén todos los contenedores:
   ```bash
   docker compose down
   ```

2. Elimina el archivo de bloqueo:
   ```bash
   rm -f prisma/dev.db-shm prisma/dev.db-wal
   ```

3. Reinicia los servicios:
   ```bash
   docker compose up -d
   ```

### ❌ Error de compilación TypeScript

**Síntoma:**
```
Failed to compile
Type error: ...
```

**Solución:**
1. Reconstruye sin caché:
   ```bash
   docker compose down
   docker compose build --no-cache
   docker compose up -d
   ```

2. Si persiste, verifica que no haya archivos corruptos:
   ```bash
   git status
   git checkout .
   ```

### ❌ Los seeds no se ejecutan correctamente

**Síntoma:**
```
Error: Table 'Usuario' does not exist
```

**Solución:**
1. Genera el cliente de Prisma:
   ```bash
   docker compose exec app bunx prisma generate
   ```

2. Aplica el esquema a la base de datos:
   ```bash
   docker compose exec app bunx prisma db push
   ```

3. Vuelve a ejecutar los seeds:
   ```bash
   docker compose exec app bun /app/scripts/seed-productos.ts
   docker compose exec app bun /app/scripts/seed-tecnicos.ts
   ```

### ❌ Imagen demasiado grande / Build muy lento

**Solución:**
1. Verifica que el archivo `.dockerignore` existe y contiene:
   ```
   node_modules
   .next
   .git
   ```

2. Limpia caché de Docker:
   ```bash
   docker builder prune
   ```

### ❌ Permiso denegado en Linux

**Síntoma:**
```
Permission denied while trying to connect to the Docker daemon socket
```

**Solución:**
```bash
sudo usermod -aG docker $USER
newgrp docker
# O ejecuta con sudo:
sudo docker compose up -d
```

## 📁 Estructura del Proyecto

```
├── Dockerfile                  # Imagen de la aplicación Next.js
├── docker-compose.yml          # Orquestación multi-servicio
├── .dockerignore              # Archivos excluidos del build
├── prisma/
│   ├── schema.prisma          # Esquema de la base de datos
│   └── dev.db                 # Base de datos SQLite (persistente)
├── scripts/
│   ├── seed-productos.ts      # Seed de catálogo
│   └── seed-tecnicos.ts       # Seed de técnicos
├── mini-services/
│   └── image-service/
│       ├── Dockerfile         # Imagen del servicio de generación
│       └── index.ts           # Microservicio de imágenes
├── src/
│   ├── app/                   # Rutas y páginas Next.js
│   ├── components/            # Componentes React
│   ├── lib/                   # Utilidades y configuración
│   └── types/                 # Definiciones TypeScript
├── public/                    # Archivos estáticos
└── package.json               # Dependencias
```

## 🗄️ Arquitectura Docker

El proyecto utiliza una arquitectura multi-contenedor:

1. **App Container** (Puerto 3000):
   - Next.js 15 en modo standalone
   - Bun como runtime
   - Prisma + SQLite
   - Volumen persistente para la base de datos

2. **Image Service Container** (Puerto 3002):
   - Microservicio de generación de imágenes
   - SDK de IA para generación
   - Volumen compartido para imágenes generadas

3. **Shared Volumes**:
   - `./prisma`: Base de datos SQLite persistente
   - `shared-images`: Imágenes generadas compartidas entre servicios

## 🛠️ Tecnologías Utilizadas

- **Containerización**: Docker, Docker Compose
- **Framework**: Next.js 15 (App Router)
- **Runtime**: Bun
- **Base de Datos**: SQLite + Prisma ORM
- **Autenticación**: NextAuth.js
- **UI**: React 19, Tailwind CSS, shadcn/ui
- **Estado**: Zustand
- **Generación PDF**: jsPDF + jspdf-autotable
- **Códigos QR**: qrcode
- **Validación**: Zod
- **Iconos**: Lucide React

## 🔒 Seguridad

- ✅ Contraseñas hasheadas con bcrypt
- ✅ Sesiones seguras con NextAuth.js
- ✅ Protección CSRF
- ✅ Validación de datos con Zod
- ✅ Sanitización de inputs
- ✅ Roles y permisos por usuario
- ✅ Contenedores sin privilegios de root
- ✅ Secrets gestionados mediante variables de entorno

## 📄 Licencia

Este proyecto está licenciado bajo la **GNU General Public License v3.0 (GPLv3)**.

Esto significa que:
- ✅ Puedes usar, modificar y distribuir este software libremente
- ✅ Debes mantener la misma licencia GPLv3 en trabajos derivados
- ✅ Debes proporcionar el código fuente si distribuyes el software
- ✅ Debes documentar los cambios realizados

Para más información, consulta el archivo [LICENSE](LICENSE) o visita: https://www.gnu.org/licenses/gpl-3.0.html

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📧 Soporte

Para reportar bugs o solicitar nuevas características, por favor abre un issue en el repositorio.

## 🎯 Roadmap

- [x] Dockerización completa
- [ ] Integración con pasarelas de pago
- [ ] Sistema de notificaciones por email
- [ ] Chat en tiempo real para soporte
- [ ] App móvil con React Native
- [ ] Integración con sistemas de envío
- [ ] Analytics y reportes avanzados
- [ ] Kubernetes deployment
- [ ] CI/CD con GitHub Actions

---

**Desarrollado con ❤️ usando Next.js, Bun y Docker**
