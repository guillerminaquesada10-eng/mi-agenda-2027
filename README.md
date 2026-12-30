# Mi Agenda 2027

Planificador web para seguimiento de clientes, calendario mensual, tareas, recordatorios, finanzas, vision board y metas.

## Cómo está construido
- Sitio estático HTML/CSS/JavaScript (sin servidor de pago).
- Supabase Auth + Postgres + Storage para guardar los datos en la nube.
- GitHub Pages para publicar el sitio.

## Publicación gratuita
1. Crear un repositorio **público** llamado `mi-agenda-2027` en GitHub. GitHub Free ofrece Pages para repositorios públicos.
2. Subir `index.html` a la raíz del repositorio y hacer Commit.
3. En el repositorio, abrir **Settings → Pages**.
4. En **Build and deployment**, elegir **Deploy from a branch**; seleccionar `main` y `/ (root)`, y guardar.
5. La dirección esperada del sitio será `https://guillerminaquesada10-eng.github.io/mi-agenda-2027/`.
6. En Supabase → Authentication → URL Configuration, configurar esa dirección como **Site URL** y agregarla a **Redirect URLs**.
7. La primera vez, crear la cuenta desde “Crear cuenta”. Si la confirmación por correo está activa, abrir el enlace que llegue por email y luego iniciar sesión.

## Supabase ya configurado
El archivo `index.html` incluye la URL y la clave **publishable** del proyecto Supabase `mi-agenda-2027`. La clave publishable está pensada para usarse en el navegador. Nunca agregues una clave `secret` o `service_role` al HTML ni al repositorio.

Las tablas y políticas ya fueron creadas en el proyecto. `supabase-schema.sql` es una copia de referencia del esquema aplicado; no lo ejecutes otra vez en el proyecto existente.

## Privacidad
- Las tablas de la aplicación están protegidas con Row Level Security y limitan el acceso a `auth.uid()`.
- El bucket `vision-board` es privado; cada usuario sólo puede acceder a la carpeta de su propio identificador.
- GitHub contiene el código del sitio, no tus registros personales. Los clientes, notas, finanzas y fotos se guardan en Supabase.

## Feriados 2027
El calendario incluye fechas nacionales previstas por la Ley 27.399 y sus reglas de traslado. El 20/11/2027 aparece marcado como traslado pendiente de confirmar; los días turísticos se podrán añadir cuando exista disposición oficial.