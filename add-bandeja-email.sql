alter table public.despesas add column if not exists titulo text;
alter table public.despesas add column if not exists origem text;

create table if not exists public.lancamentos_pendentes (
  id            bigint generated always as identity primary key,
  message_id    text,
  origem        text,
  remetente     text,
  titulo        text,
  data_email    timestamptz,
  arquivos      jsonb default '[]'::jsonb,
  tipo          text,
  chave_nf      text,
  hash          text,
  status        text default 'pendente',
  lancamento_id bigint,
  criado_em     timestamptz default now()
);
create index if not exists lancamentos_pendentes_status_idx on public.lancamentos_pendentes (status);
create unique index if not exists lancamentos_pendentes_msg_uidx on public.lancamentos_pendentes (message_id) where message_id is not null;

alter table public.lancamentos_pendentes enable row level security;
drop policy if exists pend_all on public.lancamentos_pendentes;
create policy pend_all on public.lancamentos_pendentes
  for all to anon, authenticated using (true) with check (true);
grant select, insert, update, delete on public.lancamentos_pendentes to anon, authenticated;

create or replace function public.gf_inbox_add(p jsonb)
returns bigint language plpgsql security definer set search_path = public, extensions as $$
declare novo bigint;
begin
  if exists (select 1 from public.lancamentos_pendentes lp
    where (nullif(p->>'message_id','') is not null and lp.message_id = p->>'message_id')
       or (nullif(p->>'chave_nf','')   is not null and lp.chave_nf   = p->>'chave_nf')
       or (nullif(p->>'hash','')       is not null and lp.hash       = p->>'hash')) then
    return null;
  end if;
  insert into public.lancamentos_pendentes
    (message_id, origem, remetente, titulo, data_email, arquivos, tipo, chave_nf, hash)
  values
    (nullif(p->>'message_id',''), nullif(p->>'origem',''), nullif(p->>'remetente',''),
     nullif(p->>'titulo',''), (nullif(p->>'data_email',''))::timestamptz,
     coalesce(p->'arquivos','[]'::jsonb),
     nullif(p->>'tipo',''), nullif(p->>'chave_nf',''), nullif(p->>'hash',''))
  returning id into novo;
  return novo;
end; $$;
grant execute on function public.gf_inbox_add(jsonb) to anon, authenticated;

notify pgrst, 'reload schema';

select 'despesas.titulo' as item, count(*) as ok from information_schema.columns where table_schema='public' and table_name='despesas' and column_name='titulo'
union all select 'despesas.origem', count(*) from information_schema.columns where table_schema='public' and table_name='despesas' and column_name='origem'
union all select 'tabela pendentes', count(*) from information_schema.tables where table_schema='public' and table_name='lancamentos_pendentes'
union all select 'rpc gf_inbox_add', count(*) from pg_proc where proname='gf_inbox_add';
