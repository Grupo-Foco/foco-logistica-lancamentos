alter table receita_parcelas add column if not exists valor_recebido numeric(14,2);
notify pgrst, 'reload schema';
