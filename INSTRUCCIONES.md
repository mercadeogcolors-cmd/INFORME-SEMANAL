# Publicar el informe en Firebase Hosting (gratis)

Este paquete ya trae todo lo necesario. Firebase Hosting es gratis (plan
Spark) para un sitio como este y te da una URL pública tipo
`https://tu-proyecto.web.app` que cualquiera puede abrir desde el celular o
el computador, sin necesidad de login.

No puedo ejecutar el despliegue yo mismo porque corro en un entorno en la
nube sin acceso a instalar `firebase-tools` ni a tu cuenta de Google — pero
son 5 pasos y 5 minutos desde tu computador.

## Requisitos previos

- Tener Node.js instalado (si no lo tienes: https://nodejs.org, instala la
  versión LTS).
- Una cuenta de Google (la misma que usas para Drive está perfecta).

## Pasos

1. **Descomprime este .zip** en cualquier carpeta, por ejemplo
   `Documentos\informe-grupo-colors`.

2. **Abre una terminal** (PowerShell o CMD) en esa carpeta — clic derecho
   dentro de la carpeta → "Abrir en Terminal" (Windows 11) o navega con `cd`.

3. **Instala Firebase CLI** (una sola vez, sirve para futuros informes
   también):
   ```
   npm install -g firebase-tools
   ```

4. **Inicia sesión** (abre el navegador para que autorices con tu cuenta de
   Google):
   ```
   firebase login
   ```

5. **Crea el proyecto y despliega.** Si es la primera vez que publicas algo
   con Firebase, primero crea un proyecto gratis en
   https://console.firebase.google.com (botón "Agregar proyecto", nombre
   sugerido: `informes-grupo-colors`, puedes desactivar Google Analytics, no
   lo necesitas para esto).

   Luego, desde la misma carpeta descomprimida:
   ```
   firebase init hosting
   ```
   Te va a preguntar varias cosas — responde así:
   - "Please select an option" → **Use an existing project** → elige el
     proyecto que acabas de crear.
   - "What do you want to use as your public directory?" → escribe `public`
     y Enter (ya existe con el informe adentro).
   - "Configure as a single-page app?" → **No**.
   - "Set up automatic builds and deploys with GitHub?" → **No**.
   - "File public/index.html already exists. Overwrite?" → **No** (muy
     importante, para no perder el informe).

   Y finalmente:
   ```
   firebase deploy --only hosting
   ```

   Al terminar te muestra algo como:
   ```
   Hosting URL: https://informes-grupo-colors.web.app
   ```

   Esa es la URL pública — compártela con quien quieras, se puede abrir
   desde cualquier dispositivo sin necesidad de cuenta ni permisos.

## Para actualizar el informe más adelante

Cuando generemos una versión nueva del informe, solo reemplaza el archivo
`public/index.html` por el nuevo y vuelve a correr, desde la misma carpeta:
```
firebase deploy --only hosting
```
La URL se mantiene igual — no hay que repetir `firebase init`.

## Si prefieres que lo despliegue yo

Si conectas tu carpeta de trabajo en la app de Claude (Cowork) para que
tenga acceso a tu computador, puedo intentar dejarte el paquete ya
descomprimido ahí directamente — pero el paso de `firebase login` y la
primera creación del proyecto siempre los tienes que hacer tú manualmente,
porque requieren tu sesión de navegador y tu cuenta de Google.
