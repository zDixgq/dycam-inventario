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
- Inicio de sesión: solo entran los correos autorizados.

## Cómo está hecha

- Una sola página (`index.html`) en HTML, CSS y JavaScript, sin proceso de compilación.
- Base de datos, fotos, inicio de sesión y sincronización en tiempo real con [Supabase](https://supabase.com).
- Publicada con GitHub Pages.
- La estructura de la base de datos está en `supabase/schema.sql`.

## Autorizar a alguien del equipo

La persona crea su cuenta desde la pantalla de inicio. Después se agrega su correo a la lista
autorizada, en el editor SQL de Supabase:

```sql
insert into public.team (email) values ('correo@ejemplo.com');
```

Para quitarle el acceso, se borra esa fila de `public.team`.

## Nota

La clave que aparece en `index.html` es la clave pública (publishable) de Supabase. Está hecha
para ir en el navegador. Los datos están protegidos por las reglas de seguridad de la base
(RLS) y por el inicio de sesión, no por ocultar esa clave.
