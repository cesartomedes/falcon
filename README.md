# Resolución del carrito en Falcon Theme - PrestaShop 8

## Instalación y compilación básica con Webpack

1. Clonar el tema **Falcon** en la carpeta `/themes/` de PrestaShop.
2. Instalar dependencias de Node.js:
   ```bash
   npm install

Configurar la URL del servidor para Webpack (por ejemplo, falcon.test) para que pueda generar correctamente los assets con rutas relativas.

Ejecutar Webpack en modo desarrollo:

npm run dev
Esto permite compilar automáticamente los archivos CSS y JS mientras realizas cambios en los templates y archivos del tema. Es útil para ver los cambios en tiempo real sin necesidad de recompilar manualmente todo.

Compilar los assets para producción:

npm run build
Esta tarea genera los archivos optimizados, minificados y listos para el entorno final.

Limpiar la caché de PrestaShop desde el back office o manualmente en /var/cache para asegurarse de que los cambios se reflejen correctamente.

Nota sobre Webpack en Falcon:
Webpack se encarga de procesar SCSS, JavaScript y otros assets del tema Falcon. Cada vez que modificas un template Smarty (.tpl) que tiene clases o elementos que interactúan con JS (como el dropdown del carrito), es necesario recompilar los assets para que los scripts de Falcon funcionen correctamente.

Problema del carrito y solución
Problema: El contador del carrito se actualizaba correctamente, pero al hacer clic en el icono en escritorio, el dropdown no mostraba los productos y redirigía a #. En mobile funcionaba correctamente.

Solución:

Se modificó el módulo is_shoppingcart para que los enlaces del carrito apuntaran a {$cart_url}.

Se verificaron las clases dropdown-toggle y dropdown-menu para que Webpack/Falcon inicializara correctamente el dropdown.

Cada cambio en los templates requería recompilar los assets con Webpack (npm run dev o npm run build) y limpiar la caché para que los estilos y scripts se aplicaran correctamente.

Enlace de video: 
https://youtu.be/CqejPchHTMU
