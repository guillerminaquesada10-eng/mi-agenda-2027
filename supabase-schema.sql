# Mi Agenda 2027

Agenda web personal para seguimiento de clientes, calendario mensual, tareas, recordatorios, movimientos de dinero, vision board y metas.

## Stack
- Sitio estático HTML/CSS/JavaScript (sin costos de servidor propios).
- Supabase Auth + Postgres + Storage.
- GitHub Pages para publicación.

## Configuración actual
El `index.html` incluye la URL y la clave **publishable** del proyecto Supabase `mi-agenda-2027`. La clave publishable está pensada para aplicaciones web; la protección real de los datos está en las políticas RLS de la base. Nunca agregues una clave `secret` o `service_role` al HTML ni al repositorio.

## Publicación
1. Crear un repositorio **público** llamado `mi-agenda-2027` en GitHub.
2. Subir el contenido de esta carpeta a la rama `main`, manteniendo la carpeta `.github/workflows`.
3. En GitHub: Settings → Pages → Build and deployment → Source: **GitHub Actions**.
4. El workflow `Deploy Mi Agenda 2027 to GitHub Pages` publicará el sitio cada vez que hagas push a `main`.
5. En Supabase → Authentication → URL Configuration, establecer la `Site URL` y agregar la URL de GitHub Pages a Redirect URLs.
6. En Authentication → Providers → Email, revisar la confirmación por correo. Con confirmación activa, la primera cuenta deberá verificar el correo antes de iniciar sesión.

## Datos y privacidad
- Todas las tablas de la aplicación usan Row Level Security y filtran por `auth.uid()`.
- El bucket `vision-board` es privado; cada usuario sólo puede ver y modificar objetos dentro de su carpeta.
- En GitHub se publica el código, no los datos personales. La información de la agenda queda en Supabase.

## Feriados
El calendario trae fechas nacionales previstas para 2027. El 20/11/2027 está marcado como traslado pendiente de confirmar. Los días no laborables turísticos se deben actualizar cuando exista disposición oficial.