# lexilario
App para ampliar léxico literario

## Cosméticos de perfil

Para habilitar los fondos, compañeros y sellos, ejecuta `user_profile_cosmetics.sql` en el editor SQL de Supabase. La migración crea el inventario/equipamiento, permite comprar y equipar fondos y da al máster permiso para concederlos o retirarlos. Si ya ejecutaste una versión anterior, vuelve a ejecutar el archivo actualizado para añadir esos permisos.

Desde **Máster → Objetos y tienda → Tienda** se pueden añadir fondos y editar el precio y la disponibilidad de todos los fondos del catálogo. Los fondos nuevos aceptan PNG, JPG, GIF o WebP de hasta 2 MB en el bucket `lexium`, o una URL HTTPS; los GIF conservan la animación. El catálogo se guarda en `game_config`, así que no hace falta otra migración. Objetos, botín, conjuntos, colecciones y regalos están en pestañas separadas para reducir el desplazamiento.
