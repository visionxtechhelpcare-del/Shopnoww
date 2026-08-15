create extension if not exists pgcrypto;
create table if not exists products(
 id uuid primary key default gen_random_uuid(),
 name text not null,
 description text default '',
 price numeric(10,2) not null,
 old_price numeric(10,2),
 category text not null,
 sizes text[] default '{}',
 colors text[] default '{}',
 stock integer not null default 0,
 image_urls text[] default '{}',
 active boolean default true,
 created_at timestamptz default now()
);
create table if not exists orders(
 id uuid primary key default gen_random_uuid(),
 customer_name text not null,
 phone text not null,
 house text not null,
 area text not null,
 city text not null,
 state text not null,
 pincode text not null,
 landmark text default '',
 total numeric(10,2) not null,
 payment_status text not null default 'pending',
 order_status text not null default 'processing',
 created_at timestamptz default now()
);
create table if not exists order_items(
 id uuid primary key default gen_random_uuid(),
 order_id uuid references orders(id) on delete cascade,
 product_id uuid references products(id),
 product_name text not null,
 size text,
 color text,
 quantity integer not null default 1,
 price numeric(10,2) not null
);
create table if not exists payments(
 id uuid primary key default gen_random_uuid(),
 order_id uuid references orders(id) on delete cascade,
 method text default 'upi',
 transaction_reference text,
 screenshot_url text,
 status text default 'pending',
 verified_at timestamptz
);