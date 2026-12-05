-- Skema Database Akhirnya Sah! (Supabase PostgreSQL)
create table if not exists packages (
  id text primary key,
  name text not null,
  category text not null default 'Paket Utama',
  price numeric not null,
  dp_percent integer not null default 50,
  duration_hours integer not null default 8,
  creator_count integer not null default 1,
  turnaround_days integer not null default 3,
  active boolean not null default true,
  deliverables jsonb not null default '[]'::jsonb,
  created_at timestamptz default now()
);

create table if not exists bookings (
  id text primary key,
  code text unique not null,
  cpw text not null,
  cpp text not null,
  couple_name text not null,
  phone text not null,
  event_date date not null,
  start_time text not null default '08:00',
  end_time text not null default '16:00',
  venue text not null,
  maps_url text,
  vendors jsonb default '[]'::jsonb,
  package_id text references packages(id),
  package_name text not null,
  total_contract numeric not null,
  payment_scheme text not null,
  dp_amount numeric not null,
  status text not null default 'Terkonfirmasi',
  payment_status text not null default 'Belum Bayar',
  created_at timestamptz default now()
);

create table if not exists invoices (
  id text primary key,
  number text unique not null,
  booking_id text references bookings(id) on delete set null,
  client_name text not null,
  type text not null,
  due_date date not null,
  amount numeric not null,
  discount numeric not null default 0,
  status text not null default 'TERBIT',
  payments jsonb not null default '[]'::jsonb,
  created_at timestamptz default now()
);

create table if not exists deliverables (
  id text primary key,
  booking_id text references bookings(id) on delete cascade,
  title text not null,
  drive_url text,
  status text not null default 'Direncanakan',
  assignee_id text,
  created_at timestamptz default now()
);

create table if not exists expenses (
  id text primary key,
  booking_id text references bookings(id) on delete set null,
  category text not null,
  amount numeric not null,
  note text not null,
  date date not null,
  created_at timestamptz default now()
);

create table if not exists ratings (
  id text primary key,
  booking_id text references bookings(id) on delete set null,
  client_name text not null,
  score integer not null check (score >= 1 and score <= 5),
  comment text not null,
  created_at timestamptz default now()
);

create table if not exists team_members (
  id text primary key,
  name text not null,
  role text not null,
  phone text,
  created_at timestamptz default now()
);

create table if not exists portfolio_items (
  id text primary key,
  title text not null,
  media_url text not null,
  media_type text not null,
  caption text,
  consent boolean default true,
  published boolean default true,
  created_at timestamptz default now()
);
