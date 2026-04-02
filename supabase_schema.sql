-- Profiles table
create table public.profiles (
  id uuid references auth.users on delete cascade not null primary key,
  email text unique not null,
  role text check (role in ('SuperAdmin', 'Trainer', 'QA', 'SME', 'TL', 'AM', 'Agent', 'RTM')) default 'Agent',
  has_transfer_access boolean default false,
  legacy_id text,
  full_name text,
  created_at timestamptz default now()
);

-- Legacy ID ↔ Auth UID mapping (Option B Migration)
create table if not exists public.user_id_map (
  legacy_id text primary key,
  auth_uid uuid unique not null references auth.users(id),
  created_at timestamptz default now()
);

-- Assessments table (PKT Engine)
create table public.assessments (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  created_by uuid references public.profiles(id),
  duration_mins integer not null default 10,
  live_duration_days integer not null default 3,
  questions jsonb not null, -- Array of MCQs
  status text check (status in ('draft', 'deployed')) default 'deployed',
  assigned_to text check (assigned_to in ('none', 'pkt', 'update', 'training')) default 'none',
  target_id uuid, -- ID of the linked update or training video
  created_at timestamptz default now(),
  expires_at timestamptz
);

-- Updates table (News & Directives)
create table public.updates (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  content text,
  status text check (status in ('draft', 'published')) default 'published',
  linked_pkt_id uuid references public.assessments(id),
  created_at timestamptz default now()
);

-- Training Modules table (Videos)
create table public.training_modules (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  url text not null,
  duration text, -- e.g. '14:20'
  status text check (status in ('draft', 'published')) default 'published',
  linked_pkt_id uuid references public.assessments(id),
  created_at timestamptz default now()
);

-- Acknowledgments & Results table
create table public.acknowledgments (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references public.profiles(id),
  item_id uuid not null,
  type text check (type in ('update', 'assessment')) not null,
  status text check (status in ('completed', 'failed', 'acknowledged')),
  score integer,
  created_at timestamptz default now()
);

-- Enable RLS
alter table public.profiles enable row level security;
alter table public.user_id_map enable row level security;
alter table public.assessments enable row level security;
alter table public.updates enable row level security;
alter table public.training_modules enable row level security;
alter table public.acknowledgments enable row level security;

-- Policies
create policy "Public profiles are viewable by everyone." on public.profiles for select using (true);
create policy "Users can update own profile." on public.profiles for update using (auth.uid() = id);
create policy "User id map viewable by own user." on public.user_id_map for select using (auth.uid() = auth_uid);
create policy "User id map insertable by own user." on public.user_id_map for insert with check (auth.uid() = auth_uid);
create policy "Assessments viewable by all authenticated users." on public.assessments for select using (auth.role() = 'authenticated');
create policy "Updates viewable by all authenticated users." on public.updates for select using (auth.role() = 'authenticated');
create policy "Training viewable by all authenticated users." on public.training_modules for select using (auth.role() = 'authenticated');
create policy "Acknowledgments viewable/insertable by own user." on public.acknowledgments for select using (auth.uid() = user_id);
create policy "Acknowledgments insertable by own user." on public.acknowledgments for insert with check (auth.uid() = user_id);

-- Trainer/Admin Policies for content management
create policy "Trainers can manage assessments." on public.assessments for all using (
  exists (select 1 from public.profiles where id = auth.uid() and role in ('SuperAdmin', 'Trainer'))
);

create policy "Trainers can manage updates." on public.updates for all using (
  exists (select 1 from public.profiles where id = auth.uid() and role in ('SuperAdmin', 'Trainer'))
);

create policy "Trainers can manage training modules." on public.training_modules for all using (
  exists (select 1 from public.profiles where id = auth.uid() and role in ('SuperAdmin', 'Trainer'))
);

-- NOTE: profiles.email is NOT NULL. If you manually insert profiles rows, you must include email.

-- Function to handle user creation
create function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, email, full_name)
  values (new.id, new.email, new.raw_user_meta_data->>'full_name');
  return new;
end;
$$ language plpgsql security definer;

-- Trigger for profile creation
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();
