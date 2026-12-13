-- BORRADOR · BP-cal en Supabase · NO EJECUTAR TODAVÍA
-- Al integrarlo, renumerarlo como la migración siguiente de prevision-datos/supabase/
-- y reemplazar app.mi_empresa_ids() por la función real del esquema que devuelve
-- las empresas del usuario con sesión (ver 001_esquema y 009_seguridad).
-- Se puede ejecutar de nuevo sin romper nada.

create table if not exists app.bpcal_remolcadores (
  id uuid primary key default gen_random_uuid(),
  empresa_id uuid not null references app.empresas(id) on delete cascade,
  nombre text not null check (length(nombre) between 1 and 80),
  tipo text not null default 'ASD',
  bp numeric(6,1) not null check (bp > 0),
  matricula text,
  eslora numeric(6,1),
  fecha date,
  vence date,
  notas text,
  cert_ruta text,           -- <empresa_id>/<id>/<archivo> en el bucket bpcal-certificados
  cert_nombre text,
  cert_tipo text check (cert_tipo is null or cert_tipo ~ '^(application/pdf|image/)'),
  cert_tam integer check (cert_tam is null or cert_tam <= 15728640),
  actualizado timestamptz not null default now()
);

create table if not exists app.bpcal_calculos (
  id uuid primary key default gen_random_uuid(),
  empresa_id uuid not null references app.empresas(id) on delete cascade,
  creado_por uuid not null default auth.uid(),
  nombre text not null,
  modo text not null check (modo in ('mar','rio','puerto')),
  datos jsonb not null,     -- v, cvs y te, igual que hoy en IndexedDB
  bp numeric(7,1),
  version text,
  fecha timestamptz not null default now()
);

create table if not exists app.bpcal_config (
  usuario uuid not null default auth.uid(),
  clave text not null,
  valor jsonb,
  primary key (usuario, clave)
);

alter table app.bpcal_remolcadores enable row level security;
alter table app.bpcal_calculos enable row level security;
alter table app.bpcal_config enable row level security;

-- Doble factor obligatorio, como el resto del esquema
drop policy if exists mfa_obligatorio on app.bpcal_remolcadores;
create policy mfa_obligatorio on app.bpcal_remolcadores as restrictive to authenticated using ((auth.jwt()->>'aal') = 'aal2');
drop policy if exists mfa_obligatorio on app.bpcal_calculos;
create policy mfa_obligatorio on app.bpcal_calculos as restrictive to authenticated using ((auth.jwt()->>'aal') = 'aal2');
drop policy if exists mfa_obligatorio on app.bpcal_config;
create policy mfa_obligatorio on app.bpcal_config as restrictive to authenticated using ((auth.jwt()->>'aal') = 'aal2');

-- Cada empresa ve y edita solo lo suyo
drop policy if exists empresa on app.bpcal_remolcadores;
create policy empresa on app.bpcal_remolcadores to authenticated
  using (empresa_id in (select app.mi_empresa_ids())) with check (empresa_id in (select app.mi_empresa_ids()));
drop policy if exists empresa on app.bpcal_calculos;
create policy empresa on app.bpcal_calculos to authenticated
  using (empresa_id in (select app.mi_empresa_ids())) with check (empresa_id in (select app.mi_empresa_ids()));
drop policy if exists propio on app.bpcal_config;
create policy propio on app.bpcal_config to authenticated using (usuario = auth.uid()) with check (usuario = auth.uid());

revoke all on app.bpcal_remolcadores, app.bpcal_calculos, app.bpcal_config from anon, public;
grant select, insert, update, delete on app.bpcal_remolcadores, app.bpcal_calculos, app.bpcal_config to authenticated;

-- Bucket privado de certificados
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('bpcal-certificados','bpcal-certificados',false,15728640,array['application/pdf','image/png','image/jpeg','image/webp'])
on conflict (id) do nothing;

drop policy if exists bpcal_cert_empresa on storage.objects;
create policy bpcal_cert_empresa on storage.objects to authenticated
  using (bucket_id = 'bpcal-certificados' and (auth.jwt()->>'aal') = 'aal2'
         and (storage.foldername(name))[1]::uuid in (select app.mi_empresa_ids()))
  with check (bucket_id = 'bpcal-certificados' and (auth.jwt()->>'aal') = 'aal2'
         and (storage.foldername(name))[1]::uuid in (select app.mi_empresa_ids()));

-- Al integrarlo: select app.esquema_marcar(NN, 'NNN_bpcal');
