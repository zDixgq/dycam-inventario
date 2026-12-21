# DYCAM Inventario

App web para el celular que usa la tienda DYCAM para llevar su inventario y sus ventas.
Está pensada para que varias personas de la familia la usen a la vez: lo que uno cambia
se ve en los demás celulares al instante.

## Qué hace

- Guarda productos con nombre, precio, descripción y foto.
- Busca por nombre o escaneando el código QR del producto, y genera el QR de cada uno.
- Arma ventas sumando productos (por búsqueda o QR) y muestra el total a pagar.
- Guarda el historial de ventas con el detalle de cada una.
- Muestra el QR de Yape para que el cliente pague sin abrir otra app.
- No pide cuenta ni contraseña: se abre la dirección y se usa.

## Cómo está hecha

- Una sola página (`index.html`) en HTML, CSS y JavaScript, sin proceso de compilación.
- Base de datos, fotos y sincronización en tiempo real con [Supabase](https://supabase.com).
- Publicada con GitHub Pages.
- La estructura de la base de datos está en `supabase/schema.sql`.

## Acceso

La app no tiene inicio de sesión. Cualquier persona que tenga la dirección puede ver y
cambiar los datos, así que la dirección se comparte solo con la familia. La clave que aparece
en `index.html` es la clave pública (publishable) de Supabase, hecha para ir en el navegador.
