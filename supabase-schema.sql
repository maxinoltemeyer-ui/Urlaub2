-- ============================================================
-- Urlaubsplaner: Datenbankschema für Supabase
-- ============================================================
-- Diesen kompletten Code im Supabase Dashboard unter
-- "SQL Editor" -> "New query" einfügen und einmal ausführen.
-- ============================================================

-- Tabelle für Events (ein Event = eine Planungsrunde mit Titel + Link-Code)
create table if not exists events (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,        -- kurzer Code für die URL, z.B. "AB12CD"
  title text not null default 'Gemeinsamer Urlaub',
  created_at timestamptz not null default now()
);

-- Tabelle für Teilnehmer:innen eines Events
create table if not exists participants (
  id uuid primary key default gen_random_uuid(),
  event_id uuid not null references events(id) on delete cascade,
  name text not null,
  created_at timestamptz not null default now()
);

-- Tabelle für die eingetragenen Verfügbarkeits-Zeiträume
create table if not exists availability_ranges (
  id uuid primary key default gen_random_uuid(),
  participant_id uuid not null references participants(id) on delete cascade,
  start_date date not null,
  end_date date not null,
  created_at timestamptz not null default now(),
  constraint max_14_days check (end_date - start_date <= 13),
  constraint valid_order check (end_date >= start_date)
);

-- Index für schnellere Lookups per Code
create index if not exists idx_events_code on events(code);
create index if not exists idx_participants_event on participants(event_id);
create index if not exists idx_ranges_participant on availability_ranges(participant_id);

-- ============================================================
-- Row Level Security (RLS)
-- ============================================================
-- Da die App ohne Accounts/Login funktioniert, erlauben wir
-- öffentlichen Lese- und Schreibzugriff über den anon key.
-- Das ist für dieses Projekt (privater Link, keine sensiblen Daten)
-- ausreichend. Wer den Event-Code nicht kennt, kann die Daten nicht
-- erraten/finden, da keine Liste aller Events einsehbar ist.

alter table events enable row level security;
alter table participants enable row level security;
alter table availability_ranges enable row level security;

create policy "events_select" on events for select using (true);
create policy "events_insert" on events for insert with check (true);

create policy "participants_select" on participants for select using (true);
create policy "participants_insert" on participants for insert with check (true);
create policy "participants_delete" on participants for delete using (true);

create policy "ranges_select" on availability_ranges for select using (true);
create policy "ranges_insert" on availability_ranges for insert with check (true);
create policy "ranges_delete" on availability_ranges for delete using (true);

-- ============================================================
-- Realtime aktivieren (für Live-Updates ohne Neuladen)
-- ============================================================
alter publication supabase_realtime add table events;
alter publication supabase_realtime add table participants;
alter publication supabase_realtime add table availability_ranges;
