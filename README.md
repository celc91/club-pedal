# Club Pedal — esqueleto del sitio

[![Sitio](https://img.shields.io/badge/sitio-celc91.github.io%2Fclub--pedal-b5532f?style=flat-square)](https://celc91.github.io/club-pedal/)
[![Repo](https://img.shields.io/badge/repositorio-GitHub-211f1c?style=flat-square)](https://github.com/celc91/club-pedal)

Sitio estático de marca personal para vender un estilo de vida y un programa de
bicicleta estática. Basado en la historia real de 93 → 48 kg.

**Demo:** <https://celc91.github.io/club-pedal/>

- **Stack:** HTML + CSS + JavaScript, sin build ni dependencias.
- **Backend previsto:** Supabase (leads, auth, compras, progreso).
- **Pagos previstos:** Stripe y/o Mercado Pago.
- **Plan del proyecto:** [`PLAN.md`](PLAN.md).

---

## Arrancar en local

No hace falta instalar nada. Desde la carpeta del proyecto:

```bash
python -m http.server 8000
```

Abre <http://localhost:8000>. También puedes usar `npx serve .` o la extensión
Live Server de VS Code.

> Abrir `index.html` con doble clic también funciona, pero algunas rutas y
> peticiones a Supabase se comportan mejor con un servidor local.

---

## Estructura

```
lifestyle-bici/
├─ index.html                     Landing principal
├─ programa.html                  Venta del programa de 12 semanas
├─ membresia.html                 Club Pedal y comparativa
├─ plan-7-dias.html               Captura del lead magnet
├─ sobre-mi.html                  Historia extendida
├─ login.html                     Acceso por enlace mágico (fase 2)
├─ privacidad.html                Aviso de privacidad (borrador)
├─ terminos.html                  Términos y condiciones (borrador)
├─ cookies.html                   Política de cookies (borrador)
├─ 404.html                       Página no encontrada
├─ blog/
│  ├─ index.html                  Índice del blog
│  └─ bicicleta-estatica-principiantes.html
├─ assets/
│  ├─ css/styles.css              Sistema de diseño completo
│  ├─ js/config.js                Configuración pública (editar)
│  ├─ js/main.js                  Navegación, materiales, checkout, WhatsApp
│  ├─ js/lead.js                  Captura de leads (Supabase o local)
│  └─ img/favicon.svg
├─ supabase/
│  ├─ schema.sql                  Tablas, RLS y datos de ejemplo
│  └─ README.md                   Puesta en marcha
├─ DESIGN.md                      Sistema visual y reglas de diseño
└─ PLAN.md                        Plan de negocio y roadmap
```

El header y el footer están duplicados en cada página a propósito: el sitio no
tiene build y así funciona incluso sin JavaScript. Si el número de páginas
crece, conviene migrar a includes o a un generador estático.

El sistema visual (color, tipografía, composición, movimiento y reglas de
accesibilidad) está documentado en [`DESIGN.md`](DESIGN.md). Respétalo al añadir
páginas nuevas: sin “eyebrows” sobre los títulos, sin tarjetas repetidas como
estructura, sin barras de acento laterales y con un solo momento de movimiento
autoral.

---

## Configurar antes de publicar

Edita `assets/js/config.js`:

```js
window.APP_CONFIG = {
  brand: "Club Pedal",
  email: "hola@clubpedal.com",
  instagram: "https://instagram.com/tucuenta",
  tiktok: "https://tiktok.com/@tucuenta",
  whatsapp: "5215512345678",        // sin + ni espacios
  supabaseUrl: "https://xxxx.supabase.co",
  supabaseAnonKey: "eyJ...",
  checkout: {
    program: "https://buy.stripe.com/...",
    membership: "https://buy.stripe.com/...",
    coaching: "",
  },
};
```

Mientras `whatsapp` esté vacío, los enlaces de WhatsApp se ocultan. Mientras los
links de checkout estén vacíos, los botones muestran un aviso de "pendiente".

### Conectar Supabase

Sigue [`supabase/README.md`](supabase/README.md). En resumen:

1. Crea el proyecto.
2. Ejecuta `supabase/schema.sql` en el SQL Editor.
3. Copia URL y anon key a `config.js`.
4. Activa Auth por correo y configura las redirect URLs.

Sin Supabase, el formulario de leads funciona en **modo desarrollo**: guarda los
correos en `localStorage` (`cp_leads`) para que puedas probar el flujo.

---

## Contenido que debes reemplazar

Antes de publicar, sustituye todo lo marcado como ejemplo o pendiente:

- [ ] Nombre real de la protagonista (ahora "María") y su historia verificada.
- [ ] Fotos reales: retrato del hero, sesiones, antes/después con contexto.
- [ ] Testimonios reales con consentimiento firmado (los actuales son ejemplos).
- [ ] Precios definitivos ($59 programa, $15/mes membresía son propuesta).
- [ ] Links de pago de Stripe/Mercado Pago.
- [ ] Número de WhatsApp y correo reales.
- [ ] Dominio y nombre de marca (Club Pedal es un placeholder).
- [ ] Fechas, edades y resultados de los testimonios.
- [ ] Datos fiscales en los documentos legales.
- [ ] Revisión legal de privacidad, términos y cookies (LFPDPPP en México).
- [ ] Guion y grabación de los videos del programa.
- [ ] Imagen Open Graph (1200×630) para compartir en redes.

---

## Publicar

### GitHub Pages

1. Sube el contenido a un repositorio.
2. Settings → Pages → Deploy from branch → `main` / root.
3. Configura el dominio personalizado y HTTPS.

### Cloudflare Pages

1. Conecta el repositorio.
2. Build command: *(vacío)*.
3. Output directory: `/`.

Ambos sirven el sitio sin build. Si usas un dominio propio, actualiza las URLs
canónicas y de Open Graph.

---

## Notas de seguridad y ética

- No prometas kilos, fechas ni resultados garantizados.
- Mantén visible el aviso de que el contenido no sustituye atención médica.
- No envíes datos de salud a analítica ni a píxeles publicitarios.
- Los datos de progreso son sensibles: RLS estricta y acceso solo de la dueña.
- Protege los videos con URLs firmadas; nunca enlaces públicos permanentes.
- Verifica la firma de los webhooks de pago y usa `service_role` solo en servidor.
- Publica testimonios únicamente con consentimiento y contexto.

---

## Siguientes pasos técnicos

1. **Precios y checkout:** crear productos en Stripe/Mercado Pago y pegar links.
2. **Área de miembros:** página `app.html` con auth, sesiones y registro.
3. **Video:** integrar Cloudflare Stream o Mux con token firmado.
4. **Email:** conectar Resend/Buttondown y la secuencia de 5 correos.
5. **Analítica:** Plausible/Umami sin cookies.
6. **SEO:** 10–15 artículos, sitemap, robots.txt y datos estructurados.
7. **Contenido:** grabar 36 sesiones y 8–12 piezas de redes al mes.

---

## Licencia

Código: MIT. Contenido, marca e imágenes: todos los derechos reservados.
