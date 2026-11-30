# lexilario
App para ampliar léxico literario

## Cosméticos de perfil

Para habilitar los fondos, efectos de retrato y sellos, ejecuta `user_profile_cosmetics.sql` en el editor SQL de Supabase. La migración crea el inventario/equipamiento, permite comprar y equipar cosméticos de perfil y da al máster permiso para concederlos o retirarlos. Si ya ejecutaste una versión anterior, vuelve a ejecutar el archivo actualizado para añadir esos permisos.

Desde **Máster → Objetos y tienda → Tienda** se pueden añadir fondos y editar el precio y la disponibilidad de todos los fondos del catálogo. Los fondos nuevos aceptan PNG, JPG, GIF o WebP de hasta 2 MB en el bucket `lexium`, o una URL HTTPS; los GIF conservan la animación. El catálogo se guarda en `game_config`, así que no hace falta otra migración. Objetos, botín, conjuntos, colecciones y regalos están en pestañas separadas para reducir el desplazamiento.

## Recompensas y tienda

Ejecuta `boss_gold_rewards.sql` y `game_store_stock.sql` en el editor SQL de Supabase antes de publicar los cambios. La primera separa XP y oro, conserva el oro de los jefes ya derrotados, y reduce al 40 % del XP el oro de los que aún no han caído; los premios nuevos se guardan en la derrota para que futuros cambios no alteren el saldo histórico. Ambas recompensas se pueden ajustar desde **Máster → Mazmorra**. La segunda pone en venta nueve objetos ya existentes: tres comunes (120 de oro), tres raros (320) y tres épicos (800); los legendarios siguen siendo hallazgos y premios destacados.
