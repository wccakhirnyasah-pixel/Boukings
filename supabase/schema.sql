-- Skema Multi-Vendor Akhirnya Sah! (Supabase PostgreSQL + RLS)
create table if not exists workspaces (
  id text primary key,
  owner_id uuid references auth.users(id) on delete cascade,
  slug text unique not null,
  studio_name text not null,
  logo_url text,
  primary_color text not null default '#112250',
  gradient_color text not null default '#1E3A8A',
  whatsapp text,
  email text,
  bank_instruction text,
  invoice_header_title text default 'INVOICE RESMI',
  invoice_footer_note text,
  client_greeting text,
  created_at timestamptz default now()
);

create table if not exists bookings (
  id text primary key,
  workspace_id text references workspaces(id) on delete cascade,
  code text not null,
  cpw text not null,
  cpp text not null,
  couple_name text not null,
  phone text not null,
  client_email text,
  event_date date not null,
  start_time text default '08:00',
  end_time text default '16:00',
  venue text not null,
  maps_url text,
  vendors jsonb default '[]'::jsonb,
  package_name text not null,
  total_contract numeric not null,
  payment_scheme text not null,
  dp_amount numeric not null,
  status text default 'Terkonfirmasi',
  payment_status text default 'Belum Bayar',
  created_at timestamptz default now()
);

create table if not exists invoices (
  id text primary key,
  workspace_id text references workspaces(id) on delete cascade,
  number text not null,
  booking_id text references bookings(id) on delete set null,
  client_name text not null,
  type text not null,
  amount numeric not null,
  custom_items jsonb default '[]'::jsonb,
  discount numeric default 0,
  status text default 'TERBIT',
  payments jsonb default '[]'::jsonb,
  created_at timestamptz default now()
);

create table if not exists team_availability (
  id text primary key,
  workspace_id text references workspaces(id) on delete cascade,
  member_name text not null,
  month text not null,
  available_dates jsonb default '[]'::jsonb,
  unavailable_dates jsonb default '[]'::jsonb,
  created_at timestamptz default now()
);

create table if not exists team_applications (
  id text primary key,
  workspace_id text references workspaces(id) on delete cascade,
  name text not null,
  type text not null,
  phone text,
  device text,
  address text,
  maps_url text,
  portfolio_url text,
  created_at timestamptz default now()
);

create table if not exists notifications (
  id text primary key,
  workspace_id text references workspaces(id) on delete cascade,
  type text not null,
  title text not null,
  description text,
  read boolean default false,
  created_at timestamptz default now()
);

alter table workspaces enable row level security;
alter table bookings enable row level security;
alter table invoices enable row level security;
alter table team_availability enable row level security;
alter table team_applications enable row level security;
alter table notifications enable row level security;

create policy "Owner manages own workspace" on workspaces
  for all using (auth.uid() = owner_id);

create policy "Owner manages own bookings" on bookings
  for all using (workspace_id in (select id from workspaces where owner_id = auth.uid()));

create policy "Owner manages own invoices" on invoices
  for all using (workspace_id in (select id from workspaces where owner_id = auth.uid()));

create policy "Owner manages own team availability" on team_availability
  for all using (workspace_id in (select id from workspaces where owner_id = auth.uid()))
  with check (workspace_id in (select id from workspaces where owner_id = auth.uid()));

create policy "Owner manages own team applications" on team_applications
  for all using (workspace_id in (select id from workspaces where owner_id = auth.uid()))
  with check (workspace_id in (select id from workspaces where owner_id = auth.uid()));

create policy "Owner manages own notifications" on notifications
  for all using (workspace_id in (select id from workspaces where owner_id = auth.uid()))
  with check (workspace_id in (select id from workspaces where owner_id = auth.uid()));

-- Tabel sinkronisasi cepat seluruh workspace (PC & Handphone)
create table if not exists boukings_sync (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state_json jsonb not null,
  updated_at timestamptz default now()
);

alter table boukings_sync enable row level security;

create policy "User syncs own workspace state" on boukings_sync
  for all using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
