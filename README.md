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

## Acceso y seguridad

La app no tiene inicio de sesión. Cualquiera que tenga la dirección puede ver y cambiar los datos.
Esto es una decisión de diseño: el cliente pidió una herramienta para tres trabajadores que venden
juntos, que solo ellos conocen el enlace, y priorizó que sea rápida de usar en el mostrador antes
que añadir cuentas y contraseñas.

La clave que aparece en `index.html` es la clave pública (publishable) de Supabase, pensada para ir
en el navegador. Por sí sola no da acceso a nada que no esté permitido por las reglas de la base de datos.

Si la app se llegara a usar fuera de ese grupo, o compartir el enlace con más personas, habría que
agregar autenticación (Supabase Auth) y reglas de acceso por fila (RLS) antes de hacerlo.
