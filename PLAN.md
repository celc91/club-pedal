# Plan de proyecto — Lifestyle y bicicleta estática

> Sitio de marca personal para una mujer que pasó de 93 kg a 48 kg: vende su estilo de vida, su método de hábitos y sus rutinas de bicicleta estática.
>
> Estado: plan inicial · Fecha: diciembre 2026 · Autor: equipo de proyecto

---

## 1. Resumen ejecutivo

El proyecto no es "una web de ejercicios". Es un **embudo de marca personal** donde la historia real (93 → 48 kg) es el gancho, el **método de bicicleta estática** es el producto principal y el **estilo de vida** (hábitos, alimentación real, mentalidad) es lo que genera confianza y recurrencia.

La web debe cumplir cuatro funciones, en este orden:

1. **Contar la historia** y captar atención (landing + video + redes).
2. **Capturar correo** con un plan de bici gratuito de 7 días.
3. **Vender** un programa de 12 semanas y una membresía mensual.
4. **Retener** con contenido nuevo, progreso medible y comunidad.

**Recomendación de alcance:** lanzar un MVP en 2–3 semanas (landing + captación + venta con Stripe/Mercado Pago) y construir el área de miembros en una segunda fase. Validar demanda antes de invertir en producción de video a gran escala.

---

## 2. La historia como activo (y sus límites)

### Ángulo narrativo
- **Antes:** 93 kg, cansancio, ropa que no queda, intentos fallidos.
- **Punto de quiebre:** una bici estática en casa, 20 minutos al día, sin gimnasio ni dietas extremas.
- **Después:** 48 kg, pero el mensaje central es **"no fue la bici, fue el sistema"**: constancia, hábitos pequeños, comida real, descanso.
- **Promesa:** "Te enseño el sistema que usé, adaptado a tu punto de partida."

### Reglas éticas y legales (no negociables)
- **Sin promesas de resultados**: nada de "baja 45 kg en 3 meses". Usar "resultados variables", "requiere constancia y supervisión".
- **Antes/después con contexto**: incluir fecha, método, tiempo transcurrido y que fue un proceso supervisado. Evitar fotos editadas o ángulos engañosos.
- **Disclaimer visible**: el contenido es educativo, no sustituye atención médica ni nutricional. Personas con condiciones cardíacas, embarazo, cirugía reciente o lesiones deben consultar a un profesional.
- **Datos de salud = datos sensibles**: no se guardan en analítica ni en campos abiertos; solo lo mínimo (peso inicial opcional, objetivo) con consentimiento explícito.
- **Derechos de imagen**: contrato firmado con la protagonista y consentimiento para testimonios de clientas.

> El ángulo "de 93 a 48" atrae, pero también atrae comparaciones y críticas. La marca debe posicionarse en **salud y hábitos sostenibles**, no en el número de la báscula.

---

## 3. Público objetivo

| Persona | Perfil | Dolor | Qué compra |
|---|---|---|---|
| **Mujer 30–45, mamá con poco tiempo** | Trabaja, familia, 20–40 min libres | "No tengo tiempo ni gimnasio" | Rutinas de 20–30 min en casa |
| **Mujer 25–35, principiante** | Nunca entrenó, le da pena el gym | "No sé por dónde empezar" | Plan guiado paso a paso |
| **Mujer 40–55, salud** | Sobrepeso, rodillas sensibles | "Me da miedo lastimarme" | Bici estática de bajo impacto + progresión |
| **Hombre 30–50 (secundario)** | Quiere bajar sin gym | "Odio correr" | Plan de bici sin impacto |

**Mercado inicial:** México y LatAm hispanohablante. Precios en USD (Mercado Pago convierte a MXN al cobrar), tono cercano, pagos con Stripe y Mercado Pago/OXXO.

---

## 4. Oferta y embudo

```
Contenido (Reels/TikTok/YouTube Shorts)
        ↓
Landing: historia + prueba social
        ↓
Lead magnet: "Plan Bici 7 días" (PDF + 3 videos)  ← captura correo
        ↓
Secuencia de email de 5 días (historia → método → oferta)
        ↓
Programa 12 semanas (venta única)  →  Membresía mensual  →  Coaching 1:1
```

### Productos

| Producto | Precio sugerido | Formato | Objetivo |
|---|---|---|---|
| **Plan Bici 7 días** | Gratis | PDF + 3 videos cortos | Captar correo |
| **Método Pedal 12 semanas** | $49–$69 USD | Programa en video + PDF + calendario | Producto de entrada |
| **Club Pedal (membresía)** | $12–$19 USD/mes | 2 rutinas nuevas/semana + comunidad + progreso | Ingreso recurrente |
| **Coaching 1:1** | $99–$199 USD/mes | Llamadas + plan personalizado | Alto ticket, pocos cupos |
| **Afiliados** | Comisión | Bici, ropa, suplementos, apps | Ingreso pasivo |

**Estrategia de precios:** el programa de 12 semanas debe costar el equivalente a 3–4 meses de membresía, para que la membresía sea la opción "obvia" a largo plazo. Ofrecer garantía de 7–14 días.

---

## 5. Marca

### Nombres candidatos
- **Club Pedal** (membresía) — claro, memorable, escalable.
- **Método Pedal** (programa).
- **Vida en Bici** (paraguas de contenido).
- **Pedal a Pedal** (tono cercano, "un hábito a la vez").

> Verificar disponibilidad de dominio y redes antes de decidir. Evitar nombres que encierren el peso ("De 93 a 48") para no limitar la marca a una sola historia.

### Identidad
- **Tono:** cercano, directo, sin culpa, con humor ligero. Habla de "entrenar", no de "castigar el cuerpo".
- **Paleta:** terracota/coral cálido + verde salvia + crema + carbón. Evitar rosa fitness genérico y estética "antes/después" agresiva.
- **Tipografía:** una display con carácter (Bricolage Grotesque o Fraunces) + una sans legible (Inter/Archivo).
- **Fotografía:** luz natural, ropa real, casa real, bici real. Nada de stock de gimnasio.
- **Voz visual:** editorial, cálida, con textura de papel y detalles manuscritos.

---

## 6. Arquitectura del sitio

### Mapa de páginas (MVP)
```
/                        Landing principal (historia + oferta + prueba social)
/plan-7-dias             Captura del lead magnet
/programa                Venta del programa de 12 semanas
/membresia               Club Pedal y comparativa de planes
/blog                    Artículos SEO
/blog/[slug]             Artículo
/sobre-mi                Historia extendida y credenciales
/testimonios             Resultados reales con consentimiento
/faq                     Preguntas frecuentes
/contacto                Formulario + WhatsApp
/legal/privacidad        Aviso de privacidad (LFPDPPP)
/legal/terminos          Términos y condiciones
/legal/cookies           Política de cookies
/login                   Acceso a miembros (fase 2)
/app                     Área de miembros (fase 2)
```

### Landing principal (orden de secciones)
1. **Hero:** video vertical de 10 s + titular ("Bajé 45 kg sin gym. Te enseño el sistema que sí funcionó.") + CTA "Empieza gratis".
2. **Barra de confianza:** "12 semanas · 3 sesiones/semana · 20–40 min · en casa".
3. **Historia en 3 actos:** antes / punto de quiebre / después (con fechas y contexto).
4. **El método:** 4 pilares (bici, hábitos, comida real, descanso) en tarjetas.
5. **Vista del programa:** semanas, duración, qué incluye, muestra de video.
6. **Prueba social:** 3–6 testimonios con foto, nombre y resultado medido en tiempo.
7. **Comparativa:** gratis vs programa vs membresía.
8. **FAQ:** "¿Necesito bici especial?", "¿Y si nunca he entrenado?", "¿Cuánto tiempo al día?".
9. **CTA final** + garantía.
10. **Footer:** legal, redes, contacto.

**Regla de conversión:** un solo objetivo por pantalla y CTA repetido cada 2 secciones. En móvil, botón fijo inferior "Quiero mi plan gratis".

---

## 7. Stack técnico

### Recomendado: estático + Supabase (igual que like hoodie)
- **Frontend:** HTML + CSS + JavaScript sin build, componentes reutilizables por includes o JS. Rápido, barato, fácil de mantener.
- **Hosting:** GitHub Pages o Cloudflare Pages (gratis, CDN, HTTPS).
- **Backend:** Supabase (Postgres + Auth + Storage + Edge Functions).
- **Pagos:** Stripe Payment Links / Checkout para tarjeta; Mercado Pago para OXXO y meses sin intereses (México).
- **Video:** Cloudflare Stream (firmado, adaptable, sin descarga fácil) o Mux. Para el MVP, YouTube no listado es aceptable pero se puede descargar.
- **Email:** Resend o Buttondown (captura + secuencia automatizada).
- **Analítica:** Plausible/Umami (sin cookies) o Supabase propio. **Nunca** enviar datos de salud.
- **Blog:** Markdown → JSON generado por script (como el resto del sitio).

### Alternativa si el catálogo de video crece
- **Astro + Supabase:** mismo hosting, componentes y contenido más mantenible.
- **Next.js + Supabase:** solo si se necesita SSR, pagos complejos o app.

### Modelo de datos (Supabase)
```sql
profiles            (id uuid pk → auth.users, nombre, email, pais, created_at)
leads               (id, email, fuente, consentimiento, created_at)
products            (id, slug, nombre, tipo, precio, moneda, activo)
purchases           (id, profile_id, product_id, provider, provider_ref, estado, monto, created_at)
subscriptions       (id, profile_id, plan, estado, periodo_fin, provider_ref)
programs            (id, slug, nombre, semanas, descripcion)
workouts            (id, program_id, semana, dia, titulo, duracion_min, nivel, video_id, descripcion)
workout_logs        (id, profile_id, workout_id, completado, rpe, notas, fecha)
progress_entries    (id, profile_id, fecha, peso_opcional, cintura_opcional, energia, sueno) -- datos sensibles, RLS estricta
posts               (id, slug, titulo, extracto, contenido_md, portada, publicado, fecha)
testimonials        (id, nombre, texto, foto, consentimiento, resultado, fecha)
```

**Seguridad:**
- Row Level Security en todas las tablas: cada usuaria solo ve sus datos.
- Videos servidos con URL firmada de corta duración desde una Edge Function que valida compra/suscripción.
- Webhooks de pago verificados por firma; idempotencia por `provider_ref`.
- Rate limit en login, captura y webhooks.
- Secretos solo en variables de entorno de Supabase/Vercel; nunca en el repo.
- Copias de seguridad semanales y retención definida.

---

## 8. Contenido y plan de ejercicios

### Plan de 12 semanas en bici estática (3 sesiones/semana)

| Semanas | Sesión A (intervalos) | Sesión B (continuo) | Sesión C (mixta) |
|---|---|---|---|
| 1–2 | 20 min: 5' calentamiento + 6×1' RPE 5–6 + 1' suave | 20–25 min continuo RPE 4–5, 80–90 rpm | 20 min: 3 bloques de 4' + movilidad |
| 3–4 | 25 min: 8×1' RPE 6 + 1' suave | 25–30 min RPE 5 | 25 min: 2×8' tempo + core |
| 5 | **Descarga:** 20 min suave + movilidad | 20 min suave | 15 min + estiramientos |
| 6–7 | 30 min: 6×90" RPE 6–7 + 90" suave | 30 min RPE 5–6 | 30 min: 3×6' tempo |
| 8–9 | 35 min: 4×3' RPE 7 + 2' suave | 30–35 min RPE 6 | 35 min: escalera 1'-2'-3'-2'-1' |
| 10–11 | 40 min: 8×40" fuerte / 20" suave | 35–40 min RPE 6 | 40 min: 2×10' tempo |
| 12 | **Test:** 12 min a ritmo constante + 15 min suave | 30 min suave | 45 min continuo + celebración |

**Progresión:** duración +5 min cada 2 semanas; intensidad por RPE (escala del 1 al 10), no por vatios, para que funcione en cualquier bici. Calentamiento y vuelta a la calma obligatorios. Dos días de fuerza/movilidad opcionales (sentadilla a silla, puente, plancha, movilidad de cadera).

**Cada sesión en video debe incluir:** objetivo, calentamiento, bloque principal con temporizador en pantalla, vuelta a la calma y "cómo debe sentirse" (RPE).

### Calendario de contenido (semanal)
| Día | Formato | Pilar |
|---|---|---|
| Lunes | Reel 30–45 s | Rutina de la semana |
| Miércoles | Reel / TikTok | Hábito o mito ("no necesitas 2 horas") |
| Viernes | Reel / Short | Historia o testimonio |
| Domingo | Email | Recap + tip + CTA suave |
| 2×/mes | Blog SEO | "Rutina bici estática para principiantes", "Cuánto tiempo para ver resultados" |
| 1×/mes | YouTube largo | Sesión completa de 20–30 min |

**Pilares de contenido:** historia y mentalidad, rutinas, hábitos y comida real, mitos y educación, testimonios.

---

## 9. Adquisición y SEO

- **Keywords iniciales:** "ejercicios en bicicleta estática para bajar de peso", "rutina bicicleta estática principiantes", "plan 12 semanas bici estática", "bici estática en casa", "cómo empezar a hacer ejercicio sin gym".
- **SEO local:** "bici estática México", "rutinas en casa para mujeres".
- **Redes:** Instagram + TikTok como motores; Pinterest para tráfico duradero (infografías de rutinas); YouTube para autoridad.
- **Colaboraciones:** microinfluencers fitness 10–50k, retos conjuntos, embajadoras.
- **Referidos:** 1 mes gratis por cada amiga que se suscriba.
- **Retargeting:** píxel de Meta solo en páginas de venta, con consentimiento de cookies.

**Embudo de email (5 correos):**
1. Día 0: entrega del plan + "así empezó todo".
2. Día 1: el error que cometí (dietas extremas).
3. Día 2: cómo usar la bici sin lastimarte.
4. Día 3: testimonio + qué incluye el programa.
5. Día 4: oferta con fecha límite y garantía.

---

## 10. Métricas (KPIs)

| Etapa | Métrica | Objetivo inicial |
|---|---|---|
| Adquisición | Visitas/mes | 5,000 al mes 3 |
| Captación | Visita → lead | 5–10% |
| Email | Apertura / clic | 35% / 3% |
| Venta | Lead → compra | 2–5% |
| Membresía | Churn mensual | < 8% |
| Negocio | MRR / LTV | Punto de equilibrio en mes 4–6 |
| Producto | Sesiones completadas/semana | > 50% de miembros |

Instrumentar: visitas, clics de CTA, inicio de checkout, compra, cancelación. Panel simple en Supabase (`/admin`).

---

## 11. Roadmap

### Fase 0 — Validación (semana 1)
- Nombre, dominio, redes, tono, 3 testimonios reales.
- Landing de una sola página + captura de correo.
- 1 video de historia y 1 rutina de muestra.
- **Entregable:** lista de espera con 100–300 correos.

### Fase 1 — MVP (semanas 2–3)
- Landing completa, blog inicial (3 artículos), páginas legales.
- Plan 7 días en PDF + 3 videos.
- Secuencia de 5 emails.
- Checkout de programa con Stripe/Mercado Pago (acceso manual o por email).
- **Entregable:** primeras ventas y validación de precio.

### Fase 2 — Producto (semanas 4–7)
- Área de miembros (Supabase Auth, magic link).
- Programa 12 semanas completo en video + calendario + registro de sesiones.
- Membresía Club Pedal y webhooks de suscripción.
- Videos protegidos con URL firmada.
- **Entregable:** ingreso recurrente.

### Fase 3 — Crecimiento (semanas 8–12)
- SEO fuerte (10–15 artículos), Pinterest, YouTube.
- Programa de referidos y afiliados.
- Panel de progreso con gráficas (sin exponer datos sensibles).
- A/B testing de titulares y precios.
- **Entregable:** embudo estable y MRR creciente.

---

## 12. Presupuesto estimado (USD/mes)

| Concepto | Costo |
|---|---|
| Dominio (.com) | ~$1–$2/mes (~$15–$20/año) |
| Hosting (Cloudflare/GitHub Pages) | $0 |
| Supabase | $0 → ~$25/mes (Pro) |
| Cloudflare Stream | ~$5–$25 según consumo |
| Email (Resend/Buttondown) | $0 → ~$20/mes |
| Stripe/Mercado Pago | 3.4–3.6% + $0.30 USD por transacción |
| Diseño/edición de video | $0 si es interno; $200–$450 si es externo |
| **Total técnico inicial** | **~$10–$60/mes** |

Producción de contenido: 8–12 videos al mes. Si se externaliza edición: $15–$30 por video.

---

## 13. Riesgos y mitigaciones

| Riesgo | Impacto | Mitigación |
|---|---|---|
| Promesas de salud / críticas | Alto | Disclaimers, lenguaje de hábitos, revisión legal |
| Baja conversión del programa | Alto | Validar con lista de espera y preventa antes de producir todo |
| Piratería de videos | Medio | URLs firmadas, marca de agua con email, términos claros |
| Churn alto en membresía | Alto | Contenido semanal nuevo, comunidad, retos mensuales |
| Dependencia de una sola persona | Medio | Documentar método, formar colaboradoras |
| Datos sensibles filtrados | Alto | RLS, minimización de datos, cifrado, auditoría |
| Estacionalidad (enero) | Medio | Ofertas y retos en septiembre/mayo |

---

## 14. Decisiones pendientes

1. **Nombre y dominio** definitivos (verificar disponibilidad).
2. **Precio** del programa y de la membresía (probar $49 vs $69).
3. **Pagos:** ¿Stripe, Mercado Pago o ambos desde el inicio?
4. **Video:** ¿YouTube no listado para el MVP o Cloudflare Stream desde el día 1?
5. **Idioma:** solo español LatAm o bilingüe.
6. **Protagonista:** ¿ella aparece en cámara y en redes, o la marca es "el método"?
7. **Producción:** ¿quién graba y edita los videos?
8. **Legal:** revisión de contratos de imagen, aviso de privacidad y términos.

---

## 15. Próximos pasos (esta semana)

1. Cerrar nombre, dominio y paleta.
2. Escribir el guion de la historia en 3 actos (300 palabras).
3. Grabar 1 video vertical de presentación y 1 rutina de 20 min.
4. Montar la landing MVP y el formulario de captura.
5. Publicar 3 reels y abrir lista de espera.
6. Definir precio y preventa del programa de 12 semanas.

---

*Documento vivo: se actualiza al cerrar cada fase.*
