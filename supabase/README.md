# Supabase — puesta en marcha

Este proyecto usa Supabase para la lista de correos, el área de miembros, el
registro de sesiones y el control de acceso a los videos.

## 1. Crear el proyecto

1. Entra a <https://supabase.com> y crea un proyecto.
2. Guarda la **URL** y la **anon key** (Project Settings → API).
3. Pega ambas en `assets/js/config.js`.

## 2. Crear el esquema

1. Abre **SQL Editor**.
2. Copia y pega el contenido completo de `schema.sql`.
3. Ejecuta. Debe terminar sin errores.
4. Verifica en **Table Editor** que existan `leads`, `profiles`, `purchases`,
   `subscriptions`, `programs`, `workouts`, `workout_logs`, `progress_entries`,
   `posts` y `testimonials`.

## 3. Activar el acceso por correo

1. **Authentication → Providers → Email**: activa el proveedor.
2. **Authentication → URL Configuration**:
   - Site URL: `https://tudominio.com`
   - Redirect URLs: `https://tudominio.com/app.html` (cuando exista el área).
3. En local añade `http://localhost:8000/app.html` a las redirect URLs.

La página `login.html` ya envía el enlace mágico con `POST /auth/v1/otp`.

## 4. Comprobar RLS

Prueba estos casos antes de publicar:

| Caso | Resultado esperado |
|---|---|
| Insertar un lead con `consent = true` desde anon | Éxito |
| Insertar un lead sin consentimiento | Error de política |
| Leer `leads` desde anon | 0 filas / error |
| Leer `progress_entries` de otra persona | 0 filas |
| Leer `workouts` de pago sin compra | 0 filas |
| Leer `workouts` del plan gratuito | Filas visibles |

## 5. Pagos (siguiente fase)

1. Crea los productos y precios en Stripe y/o Mercado Pago.
2. Pega los links de pago en `assets/js/config.js` (`checkout.program`,
   `checkout.membership`).
3. Crea una Edge Function `payment-webhook` que:
   - Verifique la firma del proveedor.
   - Busque el `profile_id` por correo.
   - Inserte o actualice `purchases` / `subscriptions`.
   - Use la `service_role` key solo en el servidor.
4. Configura el webhook en el proveedor apuntando a la función.

## 6. Videos

Los IDs de video se guardan en `workouts.video_uid`. Recomendación:

- **Cloudflare Stream** o **Mux** para URLs firmadas y reproducción adaptable.
- El cliente pide un token a una Edge Function que valida
  `has_active_access()` antes de devolverlo.
- Nunca pongas el archivo original ni una URL pública permanente en el HTML.

## 7. Mantenimiento

- Copia de seguridad semanal (Database → Backups).
- Revisa los logs de Auth y de las Edge Functions.
- Limita la retención de leads inactivos y de datos de progreso.
- Rota las claves si sospechas una filtración.
