-- ============================================================
-- Club Pedal — esquema inicial de Supabase
-- Ejecuta este archivo completo en el SQL Editor de tu proyecto.
-- Requiere Postgres 15+ (Supabase lo incluye).
-- ============================================================

-- ---------- Utilidades ----------

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- ============================================================
-- 1. Perfiles
-- ============================================================

create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  full_name text,
  email text,
  country text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "Perfil: leer el propio"
  on public.profiles for select
  to authenticated
  using (id = auth.uid());

create policy "Perfil: actualizar el propio"
  on public.profiles for update
  to authenticated
  using (id = auth.uid())
  with check (id = auth.uid());

create trigger profiles_updated_at
  before update on public.profiles
  for each row execute function public.set_updated_at();

-- Crea el perfil automáticamente al registrarse.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, full_name, email)
  values (
    new.id,
    new.raw_user_meta_data ->> 'full_name',
    new.email
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ============================================================
-- 2. Leads (captura de correo)
-- ============================================================

create table if not exists public.leads (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  email text not null,
  goal text,
  source text default 'web',
  consent boolean not null default false,
  created_at timestamptz not null default now()
);

create unique index if not exists leads_email_unique on public.leads (lower(email));

alter table public.leads enable row level security;

-- El formulario público puede insertar, pero nadie puede leer desde el cliente.
create policy "Leads: insertar con consentimiento"
  on public.leads for insert
  to anon, authenticated
  with check (consent = true);

-- ============================================================
-- 3. Catálogo
-- ============================================================

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  kind text not null check (kind in ('one_time', 'subscription')),
  price_cents integer not null check (price_cents >= 0),
  currency char(3) not null default 'USD',
  active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table public.products enable row level security;

create policy "Productos: leer activos"
  on public.products for select
  to anon, authenticated
  using (active = true);

insert into public.products (slug, name, kind, price_cents, currency)
values
  ('metodo-pedal-12-semanas', 'Método Pedal · 12 semanas', 'one_time', 5900, 'USD'),
  ('club-pedal-mensual', 'Club Pedal · mensual', 'subscription', 1500, 'USD'),
  ('club-pedal-anual', 'Club Pedal · anual', 'subscription', 14400, 'USD')
on conflict (slug) do nothing;

-- ============================================================
-- 4. Compras y suscripciones
-- ============================================================

create table if not exists public.purchases (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles (id) on delete cascade,
  product_id uuid references public.products (id),
  provider text not null check (provider in ('stripe', 'mercadopago', 'manual')),
  provider_ref text not null,
  status text not null default 'pending'
    check (status in ('pending', 'paid', 'refunded', 'failed')),
  amount_cents integer not null default 0,
  currency char(3) not null default 'USD',
  created_at timestamptz not null default now(),
  unique (provider, provider_ref)
);

create index if not exists purchases_profile_idx on public.purchases (profile_id);

alter table public.purchases enable row level security;

create policy "Compras: leer las propias"
  on public.purchases for select
  to authenticated
  using (profile_id = auth.uid());

create table if not exists public.subscriptions (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles (id) on delete cascade,
  plan text not null,
  status text not null default 'incomplete'
    check (status in ('incomplete', 'trialing', 'active', 'past_due', 'canceled')),
  provider text not null check (provider in ('stripe', 'mercadopago', 'manual')),
  provider_ref text not null unique,
  current_period_end timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists subscriptions_profile_idx on public.subscriptions (profile_id);

alter table public.subscriptions enable row level security;

create policy "Suscripciones: leer las propias"
  on public.subscriptions for select
  to authenticated
  using (profile_id = auth.uid());

create trigger subscriptions_updated_at
  before update on public.subscriptions
  for each row execute function public.set_updated_at();

-- Acceso activo: compra pagada o suscripción vigente.
create or replace function public.has_active_access()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select
    exists (
      select 1 from public.purchases p
      where p.profile_id = auth.uid() and p.status = 'paid'
    )
    or exists (
      select 1 from public.subscriptions s
      where s.profile_id = auth.uid()
        and s.status in ('active', 'trialing')
        and (s.current_period_end is null or s.current_period_end > now())
    );
$$;

-- ============================================================
-- 5. Programas y entrenamientos
-- ============================================================

create table if not exists public.programs (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title text not null,
  description text,
  weeks integer not null default 12 check (weeks > 0),
  is_free boolean not null default false,
  published boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.programs enable row level security;

create policy "Programas: leer publicados"
  on public.programs for select
  to anon, authenticated
  using (published = true);

create table if not exists public.workouts (
  id uuid primary key default gen_random_uuid(),
  program_id uuid not null references public.programs (id) on delete cascade,
  week integer not null check (week > 0),
  day integer not null check (day between 1 and 7),
  title text not null,
  focus text,
  duration_min integer check (duration_min > 0),
  level text check (level in ('base', 'intermedio', 'avanzado')),
  video_uid text, -- ID de Cloudflare Stream o Mux
  description text,
  published boolean not null default false,
  created_at timestamptz not null default now(),
  unique (program_id, week, day)
);

create index if not exists workouts_program_idx on public.workouts (program_id, week, day);

alter table public.workouts enable row level security;

-- Los entrenamientos gratuitos son públicos; los de pago requieren acceso.
create policy "Workouts: leer con acceso"
  on public.workouts for select
  to anon, authenticated
  using (
    published = true
    and (
      program_id in (select id from public.programs where is_free = true and published = true)
      or public.has_active_access()
    )
  );

-- ============================================================
-- 6. Registro de sesiones y progreso
-- ============================================================

create table if not exists public.workout_logs (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles (id) on delete cascade,
  workout_id uuid references public.workouts (id) on delete set null,
  completed boolean not null default true,
  rpe integer check (rpe between 1 and 10),
  notes text,
  logged_on date not null default current_date,
  created_at timestamptz not null default now()
);

create index if not exists workout_logs_profile_idx
  on public.workout_logs (profile_id, logged_on desc);

alter table public.workout_logs enable row level security;

create policy "Registro: leer el propio"
  on public.workout_logs for select
  to authenticated
  using (profile_id = auth.uid());

create policy "Registro: insertar el propio"
  on public.workout_logs for insert
  to authenticated
  with check (profile_id = auth.uid());

create policy "Registro: actualizar el propio"
  on public.workout_logs for update
  to authenticated
  using (profile_id = auth.uid())
  with check (profile_id = auth.uid());

create policy "Registro: borrar el propio"
  on public.workout_logs for delete
  to authenticated
  using (profile_id = auth.uid());

create table if not exists public.progress_entries (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles (id) on delete cascade,
  measured_on date not null default current_date,
  weight_kg numeric(5, 2) check (weight_kg > 0 and weight_kg < 400),
  waist_cm numeric(5, 1) check (waist_cm > 0 and waist_cm < 300),
  energy integer check (energy between 1 and 5),
  sleep integer check (sleep between 1 and 5),
  notes text,
  created_at timestamptz not null default now()
);

create index if not exists progress_profile_idx
  on public.progress_entries (profile_id, measured_on desc);

alter table public.progress_entries enable row level security;

-- Datos sensibles: solo la persona dueña puede verlos y escribirlos.
create policy "Progreso: leer el propio"
  on public.progress_entries for select
  to authenticated
  using (profile_id = auth.uid());

create policy "Progreso: insertar el propio"
  on public.progress_entries for insert
  to authenticated
  with check (profile_id = auth.uid());

create policy "Progreso: actualizar el propio"
  on public.progress_entries for update
  to authenticated
  using (profile_id = auth.uid())
  with check (profile_id = auth.uid());

create policy "Progreso: borrar el propio"
  on public.progress_entries for delete
  to authenticated
  using (profile_id = auth.uid());

-- ============================================================
-- 7. Blog y testimonios
-- ============================================================

create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  title text not null,
  excerpt text,
  content_md text not null,
  cover_url text,
  published boolean not null default false,
  published_at timestamptz,
  created_at timestamptz not null default now()
);

alter table public.posts enable row level security;

create policy "Blog: leer publicados"
  on public.posts for select
  to anon, authenticated
  using (published = true);

create table if not exists public.testimonials (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  quote text not null,
  photo_url text,
  result_text text,
  consent boolean not null default false,
  published boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.testimonials enable row level security;

create policy "Testimonios: leer consentidos y publicados"
  on public.testimonials for select
  to anon, authenticated
  using (consent = true and published = true);

-- ============================================================
-- 8. Datos de ejemplo mínimos
-- ============================================================

insert into public.programs (slug, title, description, weeks, is_free, published)
values (
  'plan-7-dias',
  'Plan de 7 días',
  'Tres rutinas de 20 minutos para empezar sin lastimarte.',
  1,
  true,
  true
)
on conflict (slug) do nothing;

-- Sesiones de muestra del plan gratuito (sin video todavía).
insert into public.workouts (program_id, week, day, title, focus, duration_min, level, description, published)
select p.id, 1, 1, 'Base y técnica', 'Continuo suave', 20, 'base',
       'Calentamiento 5 min, 10 min a esfuerzo 4–5, vuelta a la calma 5 min.', true
from public.programs p where p.slug = 'plan-7-dias'
on conflict (program_id, week, day) do nothing;

insert into public.workouts (program_id, week, day, title, focus, duration_min, level, description, published)
select p.id, 1, 3, 'Intervalos suaves', '4 × 1 min', 20, 'base',
       'Cuatro bloques de 1 minuto a esfuerzo 6 con 2 minutos suaves entre ellos.', true
from public.programs p where p.slug = 'plan-7-dias'
on conflict (program_id, week, day) do nothing;

insert into public.workouts (program_id, week, day, title, focus, duration_min, level, description, published)
select p.id, 1, 5, 'Tempo corto', '2 × 5 min', 20, 'base',
       'Dos bloques de 5 minutos a esfuerzo 5–6 con 3 minutos suaves.', true
from public.programs p where p.slug = 'plan-7-dias'
on conflict (program_id, week, day) do nothing;

-- ============================================================
-- 9. Notas de seguridad
-- ============================================================
-- · Las políticas RLS de este archivo son un punto de partida.
--   Revísalas y pruébalas con usuarios reales antes de producción.
-- · Los webhooks de pago deben ejecutarse con la service_role key en una
--   Edge Function, nunca desde el navegador.
-- · No guardes tarjetas, diagnósticos ni datos clínicos.
-- · Programa una copia de seguridad y revisa los logs de acceso.
