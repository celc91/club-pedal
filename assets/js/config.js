/**
 * Configuración pública del sitio.
 * Rellena estos valores antes de publicar. No pongas aquí secretos:
 * la clave "anon" de Supabase es pública por diseño (protegida por RLS).
 */
window.APP_CONFIG = {
  brand: "Club Pedal",
  email: "hola@clubpedal.com",
  instagram: "https://instagram.com/",
  tiktok: "https://tiktok.com/",

  // WhatsApp en formato internacional sin "+" ni espacios. Ej: "5215512345678"
  whatsapp: "",

  // Supabase → Project Settings → API
  supabaseUrl: "",
  supabaseAnonKey: "",

  // Links de pago (Stripe Payment Links o Mercado Pago). Vacío = pendiente.
  checkout: {
    program: "",
    membership: "",
    coaching: "",
  },
};
