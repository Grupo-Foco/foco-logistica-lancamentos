create table if not exists frete_observacoes (
  id bigserial primary key,
  frete_id bigint not null references fretes(id) on delete cascade,
  texto text not null,
  usuario text,
  created_at timestamptz default now()
);
create index if not exists frete_observacoes_frete_idx on frete_observacoes(frete_id);

grant select, insert, update, delete on frete_observacoes to anon, authenticated;
grant usage, select on sequence frete_observacoes_id_seq to anon, authenticated;

alter table frete_observacoes enable row level security;
drop policy if exists p_anon_all_fobs on frete_observacoes;
create policy p_anon_all_fobs on frete_observacoes for all to anon, authenticated using (true) with check (true);

notify pgrst, 'reload schema';
