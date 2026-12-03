# DESIGN.md — Club Pedal

Sistema de diseño del sitio. Resume las decisiones visuales y las reglas que
mantienen las páginas coherentes. Se aplicó la guía de las skills
`impeccable` (dirección de arte y craft) y `apple-design` (respuesta, materiales,
tipografía y accesibilidad de movimiento).

## 1. Mundo visual

**Modo:** Persuade. La visita tiene que entender la historia, confiar y actuar.

**Idea:** editorial cálido, no “fitness de gimnasio”. La página se siente como una
revista impresa: papel crema, tipografía con carácter, fotografías reales,
mucho aire y una sola idea por sección.

**Emoción buscada:** calma y confianza. Nada de culpa, urgencia falsa ni
estética de transformación agresiva.

**Anti-referencias:** landing de infoproducto, tarjetas idénticas con icono,
degradados de texto, números gigantes como decoración, barras de acento a la
izquierda, testimonios inventados.

## 2. Tokens

### Color

| Token | Valor | Uso |
|---|---|---|
| `--cream` | `#f6f0e6` | Fondo principal |
| `--cream-2` | `#ede2d1` | Secciones alternas, superficies |
| `--white` | `#fffdf8` | Tarjetas, formularios |
| `--ink` | `#211f1c` | Texto principal, secciones oscuras |
| `--ink-soft` | `#5b544b` | Texto secundario (6.58:1 sobre crema) |
| `--ink-faint` | `#6f685f` | Metadatos (4.85:1 sobre crema) |
| `--clay` | `#b5532f` | Acción, acento, ilustración |
| `--clay-dark` | `#93401f` | Hover, enlaces, texto de acento |
| `--clay-soft` | `#f2d9cc` | Rellenos suaves |
| `--sage` | `#6b7a5e` | Checks y detalles secundarios |
| `--line` | `rgba(33,31,28,.14)` | Reglas y bordes |

Contraste: blanco sobre `--clay` = 4.77:1. Todo texto de cuerpo debe superar
4.5:1. Sobre superficies oscuras, el texto secundario se tiñe de crema, nunca de
gris.

### Tipografía

- **Display:** Fraunces (variable, óptica 9–144). Títulos, citas, precios.
- **Texto:** Inter. Cuerpo, navegación, metadatos.
- **Escala:**
  - `display-1`: `clamp(2.7rem, 5.7vw, 4.7rem)`, line-height 1.05, tracking -0.035em.
  - `display-2`: `clamp(2rem, 3.8vw, 3.1rem)`, tracking -0.03em.
  - `display-3`: `clamp(1.35rem, 2.2vw, 1.75rem)`.
  - cuerpo: 16px / 1.65.
  - `.lead`: 1.02–1.16rem, máximo 36rem (~65ch).
  - `.meta`: 0.68rem, mayúsculas, tracking 0.1em.
- **Reglas:** `text-wrap: balance` en títulos y `pretty` en párrafos. Sin
  `letter-spacing` fijo para todos los tamaños. Medida de lectura 65–75ch.
- **Cifras:** `font-variant-numeric: tabular-nums` en precios y tablas.

### Espacio y forma

- Contenedor: `min(1160px, 100% - 48px)`; móvil `100% - 36px`.
- Escala base de 4px; secciones `clamp(64px, 8vw, 104px)`.
- Radios: 22px tarjetas, 28px paneles, 999px botones.
- Una sola sombra suave con desplazamiento vertical:
  `0 24px 60px -32px rgba(33,31,28,.35)`.
- Reglas de 1px (`--line`) para separar; evitar cajas dentro de cajas.

## 3. Composición

- **Hero:** texto a la izquierda, póster ilustrado a la derecha. Sin tarjetas de
  estadísticas flotantes. El póster lleva un rótulo vertical y una nota de
  “retrato pendiente”.
- **Secciones:** una idea por bloque. Alternar crema, arena y tinta. Evitar la
  retícula de tarjetas idénticas; usar capitulos, pilares y citas editoriales.
- **Historia:** capítulos “Antes / El clic / Hoy” separados por reglas, sin
  numeración decorativa.
- **Método:** cuatro pilares en 2×2 con reglas superiores, no tarjetas.
- **Testimonios:** tres citas con la primera destacada; sin tarjetas.
- **Precios:** tres tarjetas porque la comparación lo exige; solo la opción
  recomendada lleva borde de acento y etiqueta.
- **FAQ:** `details/summary` nativo, sin JS.
- **Formularios:** panel blanco sobre fondo oscuro; etiquetas visibles, ayuda
  corta, consentimiento explícito.

## 4. Movimiento

- **Un solo momento autoral:** entrada del hero (texto escalonado + póster que se
  desenmascara). Sin animaciones de scroll repetidas en cada sección.
- **Respuesta inmediata:** los botones se hunden con `scale(.975)` en `:active`
  durante 80ms.
- **Navegación móvil:** entra desde el borde superior con opacidad + escala,
  `transform-origin: top`, y se puede cerrar con Escape.
- **Materiales:** header y CTA móvil son capas translúcidas funcionales
  (`backdrop-filter`), no decoración. Con `prefers-reduced-transparency` pasan a
  superficie sólida.
- **Reduced motion:** se eliminan las animaciones del hero y se conserva el
  cambio de estado por opacidad/color.
- Sin `@keyframes` para interacciones que el usuario pueda arrastrar. Si en el
  futuro hay gestos (drawer, carrusel), usar springs y partir del valor actual.

## 5. Componentes y estados

- **Botón:** primario (clay), oscuro, fantasma, claro. Hover eleva 1px; active
  hunde; focus visible con anillo clay.
- **Header:** sticky, translúcido, borde al hacer scroll. En móvil el menú es un
  panel desplegable con `aria-expanded`.
- **Enlaces:** subrayado con offset; hover a `--ink` o `--clay-dark`.
- **Tarjetas:** solo cuando agrupan una unidad real (precio, lección, formulario).
- **Avisos:** borde completo, fondo arena, sin barra lateral de color.
- **Tablas:** filas con reglas, cifras tabulares, scroll horizontal accesible en
  móvil.
- **Formularios:** foco visible, placeholder con contraste, error y éxito
  explícitos. Honeypot anti-bot. Consentimiento obligatorio.

## 6. Accesibilidad

- Contraste mínimo 4.5:1 en texto y placeholders; 3:1 en texto grande.
- Foco visible en todos los controles; skip link al contenido.
- Navegación por teclado y cierre de menú con Escape.
- `prefers-reduced-motion`, `prefers-reduced-transparency` y
  `prefers-contrast: more` atendidos.
- Iconos como SVG propio, no emoji. Controles con nombre accesible.
- Formularios con `label`, `autocomplete`, `inputmode` y mensajes `role="status"`.
- Nunca enviar datos de salud a analítica ni a píxeles publicitarios.

## 7. Contenido

- Voz cercana, directa, sin culpa. “Entrenar”, no “castigar el cuerpo”.
- Sin promesas de kilos ni fechas. Resultados variables y contexto médico.
- Testimonios solo con consentimiento y contexto verificable.
- Cifras en USD; Mercado Pago convierte a MXN al cobrar.
- Español de México/LatAm; tuteo.

## 8. Archivos clave

- `assets/css/styles.css` — tokens, composición, componentes y motion.
- `assets/js/main.js` — navegación, materiales, checkout, WhatsApp.
- `assets/js/lead.js` — captura de leads con Supabase o modo local.
- `assets/js/config.js` — marca, redes, Supabase y links de pago.
- `supabase/schema.sql` — datos, RLS y programa gratuito de ejemplo.

## 9. Deuda visual conocida

- Faltan fotografías reales y retrato de la protagonista.
- Los testimonios son ejemplos; deben sustituirse antes de publicar.
- El póster del hero es una ilustración provisional; la versión final puede ser
  una fotografía recortada con la misma composición.
- Falta la imagen Open Graph de 1200×630.
- El área de miembros y los videos aún no existen.
