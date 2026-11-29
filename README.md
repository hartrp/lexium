# lexilario
App para ampliar léxico literario

## Cosméticos de perfil

Para habilitar los fondos, compañeros y sellos, ejecuta `user_profile_cosmetics.sql` en el editor SQL de Supabase. La migración crea el inventario/equipamiento, permite comprar y equipar fondos y da al máster permiso para concederlos o retirarlos. Si ya ejecutaste una versión anterior, vuelve a ejecutar el archivo actualizado para añadir esos permisos.

Los fondos nuevos se añaden desde **Máster → Tienda → Fondos de perfil**. El catálogo se guarda en `game_config`, así que no hace falta otra migración. Puedes subir PNG, JPG, GIF o WebP de hasta 2 MB al bucket `lexium`, o usar una URL HTTPS; los GIF conservan la animación. El precio y la disponibilidad de los fondos añadidos se editan en esa misma sección.
