alter table endividamento add column if not exists saldo_quitacao numeric(14,2);
alter table endividamento add column if not exists data_quitacao date;
notify pgrst, 'reload schema';

with alvo as (
  select id from endividamento where credor ilike 'paccar%' and regexp_replace(coalesce(observacao,''),'[^0-9]','','g') like '%520700007%' and coalesce(qtd_parcelas,0) <> 60 order by id limit 1
), upd as (
  update endividamento e set descricao = 'PACCAR CDC 520700007', credor = 'PACCAR Financial', placa = coalesce(e.placa, 'SDD5J67'), valor_total = 1060578.00, qtd_parcelas = 60,
    taxa_juros = 1.09, data_inicio = '2023-12-01', status = 'ATIVO', saldo_quitacao = 358145.05, data_quitacao = '2026-12-03',
    observacao = 'Contrato 520700007. CDC Veículos (tabela Price), contrato de 01/11/2023, convênio DAF Somafertil Rio Verde. Entrada R$ 84.500,00; financiado R$ 775.484,31 com IOF e TAC. Caminhão DAF SDD5J67. Parcelas 1 a 37 importadas como pagas, com data de pagamento = vencimento. Conferir: pagamento de R$ 17.676,30 em 02/05/2024 (parcela 7) foi estornado e refeito em 05/06/2024; verificar se o valor voltou para a conta. Saldo para quitação: simulação da PACCAR para 03/12/2026 (vencida; pedir valor atualizado).' || E'\nCadastro anterior: ' || coalesce(e.observacao,'')
  from alvo where e.id = alvo.id returning e.id
), del as (
  delete from endividamento_parcelas p using upd where p.divida_id = upd.id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select upd.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from upd, (values
  (1,17676.30,'2023-12-01','2023-12-01','PAGO'),
  (2,17676.30,'2024-01-01','2024-01-01','PAGO'),
  (3,17676.30,'2024-02-01','2024-02-01','PAGO'),
  (4,17676.30,'2024-03-01','2024-03-01','PAGO'),
  (5,17676.30,'2024-04-01','2024-04-01','PAGO'),
  (6,17676.30,'2024-05-01','2024-05-01','PAGO'),
  (7,17676.30,'2024-06-01','2024-06-01','PAGO'),
  (8,17676.30,'2024-07-01','2024-07-01','PAGO'),
  (9,17676.30,'2024-08-01','2024-08-01','PAGO'),
  (10,17676.30,'2024-09-01','2024-09-01','PAGO'),
  (11,17676.30,'2024-10-01','2024-10-01','PAGO'),
  (12,17676.30,'2024-11-01','2024-11-01','PAGO'),
  (13,17676.30,'2024-12-01','2024-12-01','PAGO'),
  (14,17676.30,'2025-01-01','2025-01-01','PAGO'),
  (15,17676.30,'2025-02-01','2025-02-01','PAGO'),
  (16,17676.30,'2025-03-01','2025-03-01','PAGO'),
  (17,17676.30,'2025-04-01','2025-04-01','PAGO'),
  (18,17676.30,'2025-05-01','2025-05-01','PAGO'),
  (19,17676.30,'2025-06-01','2025-06-01','PAGO'),
  (20,17676.30,'2025-07-01','2025-07-01','PAGO'),
  (21,17676.30,'2025-08-01','2025-08-01','PAGO'),
  (22,17676.30,'2025-09-01','2025-09-01','PAGO'),
  (23,17676.30,'2025-10-01','2025-10-01','PAGO'),
  (24,17676.30,'2025-11-01','2025-11-01','PAGO'),
  (25,17676.30,'2025-12-01','2025-12-01','PAGO'),
  (26,17676.30,'2026-01-01','2026-01-01','PAGO'),
  (27,17676.30,'2026-02-01','2026-02-01','PAGO'),
  (28,17676.30,'2026-03-01','2026-03-01','PAGO'),
  (29,17676.30,'2026-04-01','2026-04-01','PAGO'),
  (30,17676.30,'2026-05-01','2026-05-01','PAGO'),
  (31,17676.30,'2026-06-01','2026-06-01','PAGO'),
  (32,17676.30,'2026-07-01','2026-07-01','PAGO'),
  (33,17676.30,'2026-08-01','2026-08-01','PAGO'),
  (34,17676.30,'2026-09-01','2026-09-01','PAGO'),
  (35,17676.30,'2026-10-01','2026-10-01','PAGO'),
  (36,17676.30,'2026-11-01','2026-11-01','PAGO'),
  (37,17676.30,'2026-12-01','2026-12-01','PAGO'),
  (38,17676.30,'2027-01-01',null,'A_PAGAR'),
  (39,17676.30,'2027-02-01',null,'A_PAGAR'),
  (40,17676.30,'2027-03-01',null,'A_PAGAR'),
  (41,17676.30,'2027-04-01',null,'A_PAGAR'),
  (42,17676.30,'2027-05-01',null,'A_PAGAR'),
  (43,17676.30,'2027-06-01',null,'A_PAGAR'),
  (44,17676.30,'2027-07-01',null,'A_PAGAR'),
  (45,17676.30,'2027-08-01',null,'A_PAGAR'),
  (46,17676.30,'2027-09-01',null,'A_PAGAR'),
  (47,17676.30,'2027-10-01',null,'A_PAGAR'),
  (48,17676.30,'2027-11-01',null,'A_PAGAR'),
  (49,17676.30,'2027-12-01',null,'A_PAGAR'),
  (50,17676.30,'2028-01-01',null,'A_PAGAR'),
  (51,17676.30,'2028-02-01',null,'A_PAGAR'),
  (52,17676.30,'2028-03-01',null,'A_PAGAR'),
  (53,17676.30,'2028-04-01',null,'A_PAGAR'),
  (54,17676.30,'2028-05-01',null,'A_PAGAR'),
  (55,17676.30,'2028-06-01',null,'A_PAGAR'),
  (56,17676.30,'2028-07-01',null,'A_PAGAR'),
  (57,17676.30,'2028-08-01',null,'A_PAGAR'),
  (58,17676.30,'2028-09-01',null,'A_PAGAR'),
  (59,17676.30,'2028-10-01',null,'A_PAGAR'),
  (60,17676.30,'2028-11-01',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'PACCAR CDC 520700007', 'PACCAR Financial', 'SDD5J67', 1060578.00, 60, 1.09, '2023-12-01', 'ATIVO', 'Contrato 520700007. CDC Veículos (tabela Price), contrato de 01/11/2023, convênio DAF Somafertil Rio Verde. Entrada R$ 84.500,00; financiado R$ 775.484,31 com IOF e TAC. Caminhão DAF SDD5J67. Parcelas 1 a 37 importadas como pagas, com data de pagamento = vencimento. Conferir: pagamento de R$ 17.676,30 em 02/05/2024 (parcela 7) foi estornado e refeito em 05/06/2024; verificar se o valor voltou para a conta. Saldo para quitação: simulação da PACCAR para 03/12/2026 (vencida; pedir valor atualizado).', 'Importação', 358145.05, '2026-12-03'
  where not exists (select 1 from endividamento where credor ilike 'paccar%' and regexp_replace(coalesce(observacao,''),'[^0-9]','','g') like '%520700007%')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,17676.30,'2023-12-01','2023-12-01','PAGO'),
  (2,17676.30,'2024-01-01','2024-01-01','PAGO'),
  (3,17676.30,'2024-02-01','2024-02-01','PAGO'),
  (4,17676.30,'2024-03-01','2024-03-01','PAGO'),
  (5,17676.30,'2024-04-01','2024-04-01','PAGO'),
  (6,17676.30,'2024-05-01','2024-05-01','PAGO'),
  (7,17676.30,'2024-06-01','2024-06-01','PAGO'),
  (8,17676.30,'2024-07-01','2024-07-01','PAGO'),
  (9,17676.30,'2024-08-01','2024-08-01','PAGO'),
  (10,17676.30,'2024-09-01','2024-09-01','PAGO'),
  (11,17676.30,'2024-10-01','2024-10-01','PAGO'),
  (12,17676.30,'2024-11-01','2024-11-01','PAGO'),
  (13,17676.30,'2024-12-01','2024-12-01','PAGO'),
  (14,17676.30,'2025-01-01','2025-01-01','PAGO'),
  (15,17676.30,'2025-02-01','2025-02-01','PAGO'),
  (16,17676.30,'2025-03-01','2025-03-01','PAGO'),
  (17,17676.30,'2025-04-01','2025-04-01','PAGO'),
  (18,17676.30,'2025-05-01','2025-05-01','PAGO'),
  (19,17676.30,'2025-06-01','2025-06-01','PAGO'),
  (20,17676.30,'2025-07-01','2025-07-01','PAGO'),
  (21,17676.30,'2025-08-01','2025-08-01','PAGO'),
  (22,17676.30,'2025-09-01','2025-09-01','PAGO'),
  (23,17676.30,'2025-10-01','2025-10-01','PAGO'),
  (24,17676.30,'2025-11-01','2025-11-01','PAGO'),
  (25,17676.30,'2025-12-01','2025-12-01','PAGO'),
  (26,17676.30,'2026-01-01','2026-01-01','PAGO'),
  (27,17676.30,'2026-02-01','2026-02-01','PAGO'),
  (28,17676.30,'2026-03-01','2026-03-01','PAGO'),
  (29,17676.30,'2026-04-01','2026-04-01','PAGO'),
  (30,17676.30,'2026-05-01','2026-05-01','PAGO'),
  (31,17676.30,'2026-06-01','2026-06-01','PAGO'),
  (32,17676.30,'2026-07-01','2026-07-01','PAGO'),
  (33,17676.30,'2026-08-01','2026-08-01','PAGO'),
  (34,17676.30,'2026-09-01','2026-09-01','PAGO'),
  (35,17676.30,'2026-10-01','2026-10-01','PAGO'),
  (36,17676.30,'2026-11-01','2026-11-01','PAGO'),
  (37,17676.30,'2026-12-01','2026-12-01','PAGO'),
  (38,17676.30,'2027-01-01',null,'A_PAGAR'),
  (39,17676.30,'2027-02-01',null,'A_PAGAR'),
  (40,17676.30,'2027-03-01',null,'A_PAGAR'),
  (41,17676.30,'2027-04-01',null,'A_PAGAR'),
  (42,17676.30,'2027-05-01',null,'A_PAGAR'),
  (43,17676.30,'2027-06-01',null,'A_PAGAR'),
  (44,17676.30,'2027-07-01',null,'A_PAGAR'),
  (45,17676.30,'2027-08-01',null,'A_PAGAR'),
  (46,17676.30,'2027-09-01',null,'A_PAGAR'),
  (47,17676.30,'2027-10-01',null,'A_PAGAR'),
  (48,17676.30,'2027-11-01',null,'A_PAGAR'),
  (49,17676.30,'2027-12-01',null,'A_PAGAR'),
  (50,17676.30,'2028-01-01',null,'A_PAGAR'),
  (51,17676.30,'2028-02-01',null,'A_PAGAR'),
  (52,17676.30,'2028-03-01',null,'A_PAGAR'),
  (53,17676.30,'2028-04-01',null,'A_PAGAR'),
  (54,17676.30,'2028-05-01',null,'A_PAGAR'),
  (55,17676.30,'2028-06-01',null,'A_PAGAR'),
  (56,17676.30,'2028-07-01',null,'A_PAGAR'),
  (57,17676.30,'2028-08-01',null,'A_PAGAR'),
  (58,17676.30,'2028-09-01',null,'A_PAGAR'),
  (59,17676.30,'2028-10-01',null,'A_PAGAR'),
  (60,17676.30,'2028-11-01',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

with alvo as (
  select id from endividamento where credor ilike 'paccar%' and regexp_replace(coalesce(observacao,''),'[^0-9]','','g') like '%521630002%' and coalesce(qtd_parcelas,0) <> 60 order by id limit 1
), upd as (
  update endividamento e set descricao = 'PACCAR CDC 521630002', credor = 'PACCAR Financial', placa = coalesce(e.placa, 'SDD5J07'), valor_total = 1060578.00, qtd_parcelas = 60,
    taxa_juros = 1.09, data_inicio = '2023-12-01', status = 'ATIVO', saldo_quitacao = 358145.05, data_quitacao = '2026-12-03',
    observacao = 'Contrato 521630002. CDC Veículos (tabela Price), contrato de 01/11/2023, convênio DAF Somafertil Rio Verde. Entrada R$ 84.500,00; financiado R$ 775.484,31 com IOF e TAC. Caminhão DAF SDD5J07. Parcelas 1 a 37 importadas como pagas, com data de pagamento = vencimento. Saldo para quitação: simulação da PACCAR para 03/12/2026 (vencida; pedir valor atualizado).' || E'\nCadastro anterior: ' || coalesce(e.observacao,'')
  from alvo where e.id = alvo.id returning e.id
), del as (
  delete from endividamento_parcelas p using upd where p.divida_id = upd.id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select upd.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from upd, (values
  (1,17676.30,'2023-12-01','2023-12-01','PAGO'),
  (2,17676.30,'2024-01-01','2024-01-01','PAGO'),
  (3,17676.30,'2024-02-01','2024-02-01','PAGO'),
  (4,17676.30,'2024-03-01','2024-03-01','PAGO'),
  (5,17676.30,'2024-04-01','2024-04-01','PAGO'),
  (6,17676.30,'2024-05-01','2024-05-01','PAGO'),
  (7,17676.30,'2024-06-01','2024-06-01','PAGO'),
  (8,17676.30,'2024-07-01','2024-07-01','PAGO'),
  (9,17676.30,'2024-08-01','2024-08-01','PAGO'),
  (10,17676.30,'2024-09-01','2024-09-01','PAGO'),
  (11,17676.30,'2024-10-01','2024-10-01','PAGO'),
  (12,17676.30,'2024-11-01','2024-11-01','PAGO'),
  (13,17676.30,'2024-12-01','2024-12-01','PAGO'),
  (14,17676.30,'2025-01-01','2025-01-01','PAGO'),
  (15,17676.30,'2025-02-01','2025-02-01','PAGO'),
  (16,17676.30,'2025-03-01','2025-03-01','PAGO'),
  (17,17676.30,'2025-04-01','2025-04-01','PAGO'),
  (18,17676.30,'2025-05-01','2025-05-01','PAGO'),
  (19,17676.30,'2025-06-01','2025-06-01','PAGO'),
  (20,17676.30,'2025-07-01','2025-07-01','PAGO'),
  (21,17676.30,'2025-08-01','2025-08-01','PAGO'),
  (22,17676.30,'2025-09-01','2025-09-01','PAGO'),
  (23,17676.30,'2025-10-01','2025-10-01','PAGO'),
  (24,17676.30,'2025-11-01','2025-11-01','PAGO'),
  (25,17676.30,'2025-12-01','2025-12-01','PAGO'),
  (26,17676.30,'2026-01-01','2026-01-01','PAGO'),
  (27,17676.30,'2026-02-01','2026-02-01','PAGO'),
  (28,17676.30,'2026-03-01','2026-03-01','PAGO'),
  (29,17676.30,'2026-04-01','2026-04-01','PAGO'),
  (30,17676.30,'2026-05-01','2026-05-01','PAGO'),
  (31,17676.30,'2026-06-01','2026-06-01','PAGO'),
  (32,17676.30,'2026-07-01','2026-07-01','PAGO'),
  (33,17676.30,'2026-08-01','2026-08-01','PAGO'),
  (34,17676.30,'2026-09-01','2026-09-01','PAGO'),
  (35,17676.30,'2026-10-01','2026-10-01','PAGO'),
  (36,17676.30,'2026-11-01','2026-11-01','PAGO'),
  (37,17676.30,'2026-12-01','2026-12-01','PAGO'),
  (38,17676.30,'2027-01-01',null,'A_PAGAR'),
  (39,17676.30,'2027-02-01',null,'A_PAGAR'),
  (40,17676.30,'2027-03-01',null,'A_PAGAR'),
  (41,17676.30,'2027-04-01',null,'A_PAGAR'),
  (42,17676.30,'2027-05-01',null,'A_PAGAR'),
  (43,17676.30,'2027-06-01',null,'A_PAGAR'),
  (44,17676.30,'2027-07-01',null,'A_PAGAR'),
  (45,17676.30,'2027-08-01',null,'A_PAGAR'),
  (46,17676.30,'2027-09-01',null,'A_PAGAR'),
  (47,17676.30,'2027-10-01',null,'A_PAGAR'),
  (48,17676.30,'2027-11-01',null,'A_PAGAR'),
  (49,17676.30,'2027-12-01',null,'A_PAGAR'),
  (50,17676.30,'2028-01-01',null,'A_PAGAR'),
  (51,17676.30,'2028-02-01',null,'A_PAGAR'),
  (52,17676.30,'2028-03-01',null,'A_PAGAR'),
  (53,17676.30,'2028-04-01',null,'A_PAGAR'),
  (54,17676.30,'2028-05-01',null,'A_PAGAR'),
  (55,17676.30,'2028-06-01',null,'A_PAGAR'),
  (56,17676.30,'2028-07-01',null,'A_PAGAR'),
  (57,17676.30,'2028-08-01',null,'A_PAGAR'),
  (58,17676.30,'2028-09-01',null,'A_PAGAR'),
  (59,17676.30,'2028-10-01',null,'A_PAGAR'),
  (60,17676.30,'2028-11-01',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'PACCAR CDC 521630002', 'PACCAR Financial', 'SDD5J07', 1060578.00, 60, 1.09, '2023-12-01', 'ATIVO', 'Contrato 521630002. CDC Veículos (tabela Price), contrato de 01/11/2023, convênio DAF Somafertil Rio Verde. Entrada R$ 84.500,00; financiado R$ 775.484,31 com IOF e TAC. Caminhão DAF SDD5J07. Parcelas 1 a 37 importadas como pagas, com data de pagamento = vencimento. Saldo para quitação: simulação da PACCAR para 03/12/2026 (vencida; pedir valor atualizado).', 'Importação', 358145.05, '2026-12-03'
  where not exists (select 1 from endividamento where credor ilike 'paccar%' and regexp_replace(coalesce(observacao,''),'[^0-9]','','g') like '%521630002%')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,17676.30,'2023-12-01','2023-12-01','PAGO'),
  (2,17676.30,'2024-01-01','2024-01-01','PAGO'),
  (3,17676.30,'2024-02-01','2024-02-01','PAGO'),
  (4,17676.30,'2024-03-01','2024-03-01','PAGO'),
  (5,17676.30,'2024-04-01','2024-04-01','PAGO'),
  (6,17676.30,'2024-05-01','2024-05-01','PAGO'),
  (7,17676.30,'2024-06-01','2024-06-01','PAGO'),
  (8,17676.30,'2024-07-01','2024-07-01','PAGO'),
  (9,17676.30,'2024-08-01','2024-08-01','PAGO'),
  (10,17676.30,'2024-09-01','2024-09-01','PAGO'),
  (11,17676.30,'2024-10-01','2024-10-01','PAGO'),
  (12,17676.30,'2024-11-01','2024-11-01','PAGO'),
  (13,17676.30,'2024-12-01','2024-12-01','PAGO'),
  (14,17676.30,'2025-01-01','2025-01-01','PAGO'),
  (15,17676.30,'2025-02-01','2025-02-01','PAGO'),
  (16,17676.30,'2025-03-01','2025-03-01','PAGO'),
  (17,17676.30,'2025-04-01','2025-04-01','PAGO'),
  (18,17676.30,'2025-05-01','2025-05-01','PAGO'),
  (19,17676.30,'2025-06-01','2025-06-01','PAGO'),
  (20,17676.30,'2025-07-01','2025-07-01','PAGO'),
  (21,17676.30,'2025-08-01','2025-08-01','PAGO'),
  (22,17676.30,'2025-09-01','2025-09-01','PAGO'),
  (23,17676.30,'2025-10-01','2025-10-01','PAGO'),
  (24,17676.30,'2025-11-01','2025-11-01','PAGO'),
  (25,17676.30,'2025-12-01','2025-12-01','PAGO'),
  (26,17676.30,'2026-01-01','2026-01-01','PAGO'),
  (27,17676.30,'2026-02-01','2026-02-01','PAGO'),
  (28,17676.30,'2026-03-01','2026-03-01','PAGO'),
  (29,17676.30,'2026-04-01','2026-04-01','PAGO'),
  (30,17676.30,'2026-05-01','2026-05-01','PAGO'),
  (31,17676.30,'2026-06-01','2026-06-01','PAGO'),
  (32,17676.30,'2026-07-01','2026-07-01','PAGO'),
  (33,17676.30,'2026-08-01','2026-08-01','PAGO'),
  (34,17676.30,'2026-09-01','2026-09-01','PAGO'),
  (35,17676.30,'2026-10-01','2026-10-01','PAGO'),
  (36,17676.30,'2026-11-01','2026-11-01','PAGO'),
  (37,17676.30,'2026-12-01','2026-12-01','PAGO'),
  (38,17676.30,'2027-01-01',null,'A_PAGAR'),
  (39,17676.30,'2027-02-01',null,'A_PAGAR'),
  (40,17676.30,'2027-03-01',null,'A_PAGAR'),
  (41,17676.30,'2027-04-01',null,'A_PAGAR'),
  (42,17676.30,'2027-05-01',null,'A_PAGAR'),
  (43,17676.30,'2027-06-01',null,'A_PAGAR'),
  (44,17676.30,'2027-07-01',null,'A_PAGAR'),
  (45,17676.30,'2027-08-01',null,'A_PAGAR'),
  (46,17676.30,'2027-09-01',null,'A_PAGAR'),
  (47,17676.30,'2027-10-01',null,'A_PAGAR'),
  (48,17676.30,'2027-11-01',null,'A_PAGAR'),
  (49,17676.30,'2027-12-01',null,'A_PAGAR'),
  (50,17676.30,'2028-01-01',null,'A_PAGAR'),
  (51,17676.30,'2028-02-01',null,'A_PAGAR'),
  (52,17676.30,'2028-03-01',null,'A_PAGAR'),
  (53,17676.30,'2028-04-01',null,'A_PAGAR'),
  (54,17676.30,'2028-05-01',null,'A_PAGAR'),
  (55,17676.30,'2028-06-01',null,'A_PAGAR'),
  (56,17676.30,'2028-07-01',null,'A_PAGAR'),
  (57,17676.30,'2028-08-01',null,'A_PAGAR'),
  (58,17676.30,'2028-09-01',null,'A_PAGAR'),
  (59,17676.30,'2028-10-01',null,'A_PAGAR'),
  (60,17676.30,'2028-11-01',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

with alvo as (
  select id from endividamento where credor ilike 'paccar%' and regexp_replace(coalesce(observacao,''),'[^0-9]','','g') like '%522720005%' and coalesce(qtd_parcelas,0) <> 60 order by id limit 1
), upd as (
  update endividamento e set descricao = 'PACCAR CDC 522720005', credor = 'PACCAR Financial', placa = coalesce(e.placa, 'SDD5J27'), valor_total = 1060578.00, qtd_parcelas = 60,
    taxa_juros = 1.09, data_inicio = '2023-12-01', status = 'ATIVO', saldo_quitacao = 358145.05, data_quitacao = '2026-12-03',
    observacao = 'Contrato 522720005. CDC Veículos (tabela Price), contrato de 01/11/2023, convênio DAF Somafertil Rio Verde. Entrada R$ 84.500,00; financiado R$ 775.484,31 com IOF e TAC. Caminhão DAF SDD5J27. Parcelas 1 a 37 importadas como pagas, com data de pagamento = vencimento. Conferir: pagamento de R$ 17.676,30 em 02/05/2024 (parcela 7) foi estornado e refeito em 05/06/2024; verificar se o valor voltou para a conta. Saldo para quitação: simulação da PACCAR para 03/12/2026 (vencida; pedir valor atualizado).' || E'\nCadastro anterior: ' || coalesce(e.observacao,'')
  from alvo where e.id = alvo.id returning e.id
), del as (
  delete from endividamento_parcelas p using upd where p.divida_id = upd.id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select upd.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from upd, (values
  (1,17676.30,'2023-12-01','2023-12-01','PAGO'),
  (2,17676.30,'2024-01-01','2024-01-01','PAGO'),
  (3,17676.30,'2024-02-01','2024-02-01','PAGO'),
  (4,17676.30,'2024-03-01','2024-03-01','PAGO'),
  (5,17676.30,'2024-04-01','2024-04-01','PAGO'),
  (6,17676.30,'2024-05-01','2024-05-01','PAGO'),
  (7,17676.30,'2024-06-01','2024-06-01','PAGO'),
  (8,17676.30,'2024-07-01','2024-07-01','PAGO'),
  (9,17676.30,'2024-08-01','2024-08-01','PAGO'),
  (10,17676.30,'2024-09-01','2024-09-01','PAGO'),
  (11,17676.30,'2024-10-01','2024-10-01','PAGO'),
  (12,17676.30,'2024-11-01','2024-11-01','PAGO'),
  (13,17676.30,'2024-12-01','2024-12-01','PAGO'),
  (14,17676.30,'2025-01-01','2025-01-01','PAGO'),
  (15,17676.30,'2025-02-01','2025-02-01','PAGO'),
  (16,17676.30,'2025-03-01','2025-03-01','PAGO'),
  (17,17676.30,'2025-04-01','2025-04-01','PAGO'),
  (18,17676.30,'2025-05-01','2025-05-01','PAGO'),
  (19,17676.30,'2025-06-01','2025-06-01','PAGO'),
  (20,17676.30,'2025-07-01','2025-07-01','PAGO'),
  (21,17676.30,'2025-08-01','2025-08-01','PAGO'),
  (22,17676.30,'2025-09-01','2025-09-01','PAGO'),
  (23,17676.30,'2025-10-01','2025-10-01','PAGO'),
  (24,17676.30,'2025-11-01','2025-11-01','PAGO'),
  (25,17676.30,'2025-12-01','2025-12-01','PAGO'),
  (26,17676.30,'2026-01-01','2026-01-01','PAGO'),
  (27,17676.30,'2026-02-01','2026-02-01','PAGO'),
  (28,17676.30,'2026-03-01','2026-03-01','PAGO'),
  (29,17676.30,'2026-04-01','2026-04-01','PAGO'),
  (30,17676.30,'2026-05-01','2026-05-01','PAGO'),
  (31,17676.30,'2026-06-01','2026-06-01','PAGO'),
  (32,17676.30,'2026-07-01','2026-07-01','PAGO'),
  (33,17676.30,'2026-08-01','2026-08-01','PAGO'),
  (34,17676.30,'2026-09-01','2026-09-01','PAGO'),
  (35,17676.30,'2026-10-01','2026-10-01','PAGO'),
  (36,17676.30,'2026-11-01','2026-11-01','PAGO'),
  (37,17676.30,'2026-12-01','2026-12-01','PAGO'),
  (38,17676.30,'2027-01-01',null,'A_PAGAR'),
  (39,17676.30,'2027-02-01',null,'A_PAGAR'),
  (40,17676.30,'2027-03-01',null,'A_PAGAR'),
  (41,17676.30,'2027-04-01',null,'A_PAGAR'),
  (42,17676.30,'2027-05-01',null,'A_PAGAR'),
  (43,17676.30,'2027-06-01',null,'A_PAGAR'),
  (44,17676.30,'2027-07-01',null,'A_PAGAR'),
  (45,17676.30,'2027-08-01',null,'A_PAGAR'),
  (46,17676.30,'2027-09-01',null,'A_PAGAR'),
  (47,17676.30,'2027-10-01',null,'A_PAGAR'),
  (48,17676.30,'2027-11-01',null,'A_PAGAR'),
  (49,17676.30,'2027-12-01',null,'A_PAGAR'),
  (50,17676.30,'2028-01-01',null,'A_PAGAR'),
  (51,17676.30,'2028-02-01',null,'A_PAGAR'),
  (52,17676.30,'2028-03-01',null,'A_PAGAR'),
  (53,17676.30,'2028-04-01',null,'A_PAGAR'),
  (54,17676.30,'2028-05-01',null,'A_PAGAR'),
  (55,17676.30,'2028-06-01',null,'A_PAGAR'),
  (56,17676.30,'2028-07-01',null,'A_PAGAR'),
  (57,17676.30,'2028-08-01',null,'A_PAGAR'),
  (58,17676.30,'2028-09-01',null,'A_PAGAR'),
  (59,17676.30,'2028-10-01',null,'A_PAGAR'),
  (60,17676.30,'2028-11-01',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'PACCAR CDC 522720005', 'PACCAR Financial', 'SDD5J27', 1060578.00, 60, 1.09, '2023-12-01', 'ATIVO', 'Contrato 522720005. CDC Veículos (tabela Price), contrato de 01/11/2023, convênio DAF Somafertil Rio Verde. Entrada R$ 84.500,00; financiado R$ 775.484,31 com IOF e TAC. Caminhão DAF SDD5J27. Parcelas 1 a 37 importadas como pagas, com data de pagamento = vencimento. Conferir: pagamento de R$ 17.676,30 em 02/05/2024 (parcela 7) foi estornado e refeito em 05/06/2024; verificar se o valor voltou para a conta. Saldo para quitação: simulação da PACCAR para 03/12/2026 (vencida; pedir valor atualizado).', 'Importação', 358145.05, '2026-12-03'
  where not exists (select 1 from endividamento where credor ilike 'paccar%' and regexp_replace(coalesce(observacao,''),'[^0-9]','','g') like '%522720005%')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,17676.30,'2023-12-01','2023-12-01','PAGO'),
  (2,17676.30,'2024-01-01','2024-01-01','PAGO'),
  (3,17676.30,'2024-02-01','2024-02-01','PAGO'),
  (4,17676.30,'2024-03-01','2024-03-01','PAGO'),
  (5,17676.30,'2024-04-01','2024-04-01','PAGO'),
  (6,17676.30,'2024-05-01','2024-05-01','PAGO'),
  (7,17676.30,'2024-06-01','2024-06-01','PAGO'),
  (8,17676.30,'2024-07-01','2024-07-01','PAGO'),
  (9,17676.30,'2024-08-01','2024-08-01','PAGO'),
  (10,17676.30,'2024-09-01','2024-09-01','PAGO'),
  (11,17676.30,'2024-10-01','2024-10-01','PAGO'),
  (12,17676.30,'2024-11-01','2024-11-01','PAGO'),
  (13,17676.30,'2024-12-01','2024-12-01','PAGO'),
  (14,17676.30,'2025-01-01','2025-01-01','PAGO'),
  (15,17676.30,'2025-02-01','2025-02-01','PAGO'),
  (16,17676.30,'2025-03-01','2025-03-01','PAGO'),
  (17,17676.30,'2025-04-01','2025-04-01','PAGO'),
  (18,17676.30,'2025-05-01','2025-05-01','PAGO'),
  (19,17676.30,'2025-06-01','2025-06-01','PAGO'),
  (20,17676.30,'2025-07-01','2025-07-01','PAGO'),
  (21,17676.30,'2025-08-01','2025-08-01','PAGO'),
  (22,17676.30,'2025-09-01','2025-09-01','PAGO'),
  (23,17676.30,'2025-10-01','2025-10-01','PAGO'),
  (24,17676.30,'2025-11-01','2025-11-01','PAGO'),
  (25,17676.30,'2025-12-01','2025-12-01','PAGO'),
  (26,17676.30,'2026-01-01','2026-01-01','PAGO'),
  (27,17676.30,'2026-02-01','2026-02-01','PAGO'),
  (28,17676.30,'2026-03-01','2026-03-01','PAGO'),
  (29,17676.30,'2026-04-01','2026-04-01','PAGO'),
  (30,17676.30,'2026-05-01','2026-05-01','PAGO'),
  (31,17676.30,'2026-06-01','2026-06-01','PAGO'),
  (32,17676.30,'2026-07-01','2026-07-01','PAGO'),
  (33,17676.30,'2026-08-01','2026-08-01','PAGO'),
  (34,17676.30,'2026-09-01','2026-09-01','PAGO'),
  (35,17676.30,'2026-10-01','2026-10-01','PAGO'),
  (36,17676.30,'2026-11-01','2026-11-01','PAGO'),
  (37,17676.30,'2026-12-01','2026-12-01','PAGO'),
  (38,17676.30,'2027-01-01',null,'A_PAGAR'),
  (39,17676.30,'2027-02-01',null,'A_PAGAR'),
  (40,17676.30,'2027-03-01',null,'A_PAGAR'),
  (41,17676.30,'2027-04-01',null,'A_PAGAR'),
  (42,17676.30,'2027-05-01',null,'A_PAGAR'),
  (43,17676.30,'2027-06-01',null,'A_PAGAR'),
  (44,17676.30,'2027-07-01',null,'A_PAGAR'),
  (45,17676.30,'2027-08-01',null,'A_PAGAR'),
  (46,17676.30,'2027-09-01',null,'A_PAGAR'),
  (47,17676.30,'2027-10-01',null,'A_PAGAR'),
  (48,17676.30,'2027-11-01',null,'A_PAGAR'),
  (49,17676.30,'2027-12-01',null,'A_PAGAR'),
  (50,17676.30,'2028-01-01',null,'A_PAGAR'),
  (51,17676.30,'2028-02-01',null,'A_PAGAR'),
  (52,17676.30,'2028-03-01',null,'A_PAGAR'),
  (53,17676.30,'2028-04-01',null,'A_PAGAR'),
  (54,17676.30,'2028-05-01',null,'A_PAGAR'),
  (55,17676.30,'2028-06-01',null,'A_PAGAR'),
  (56,17676.30,'2028-07-01',null,'A_PAGAR'),
  (57,17676.30,'2028-08-01',null,'A_PAGAR'),
  (58,17676.30,'2028-09-01',null,'A_PAGAR'),
  (59,17676.30,'2028-10-01',null,'A_PAGAR'),
  (60,17676.30,'2028-11-01',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Financiamento Bradesco 291470565', 'Bradesco', null, 1229838.60, 60, 1.33, '2023-12-07', 'ATIVO', 'Valor financiado R$ 845.000,00. Taxa ~1,33% a.m. estimada (o extrato não separa juros). Veículo não informado. Parcelas 1 a 37 importadas como pagas, com data de pagamento = vencimento; vencimento no dia 07. Saldo para quitação: valor para antecipar todas as parcelas na posição de 10/12/2026.', 'Importação', 408009.19, '2026-12-10'
  where not exists (select 1 from endividamento where descricao = 'Financiamento Bradesco 291470565')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,20497.31,'2023-12-07','2023-12-07','PAGO'),
  (2,20497.31,'2024-01-07','2024-01-07','PAGO'),
  (3,20497.31,'2024-02-07','2024-02-07','PAGO'),
  (4,20497.31,'2024-03-07','2024-03-07','PAGO'),
  (5,20497.31,'2024-04-07','2024-04-07','PAGO'),
  (6,20497.31,'2024-05-07','2024-05-07','PAGO'),
  (7,20497.31,'2024-06-07','2024-06-07','PAGO'),
  (8,20497.31,'2024-07-07','2024-07-07','PAGO'),
  (9,20497.31,'2024-08-07','2024-08-07','PAGO'),
  (10,20497.31,'2024-09-07','2024-09-07','PAGO'),
  (11,20497.31,'2024-10-07','2024-10-07','PAGO'),
  (12,20497.31,'2024-11-07','2024-11-07','PAGO'),
  (13,20497.31,'2024-12-07','2024-12-07','PAGO'),
  (14,20497.31,'2025-01-07','2025-01-07','PAGO'),
  (15,20497.31,'2025-02-07','2025-02-07','PAGO'),
  (16,20497.31,'2025-03-07','2025-03-07','PAGO'),
  (17,20497.31,'2025-04-07','2025-04-07','PAGO'),
  (18,20497.31,'2025-05-07','2025-05-07','PAGO'),
  (19,20497.31,'2025-06-07','2025-06-07','PAGO'),
  (20,20497.31,'2025-07-07','2025-07-07','PAGO'),
  (21,20497.31,'2025-08-07','2025-08-07','PAGO'),
  (22,20497.31,'2025-09-07','2025-09-07','PAGO'),
  (23,20497.31,'2025-10-07','2025-10-07','PAGO'),
  (24,20497.31,'2025-11-07','2025-11-07','PAGO'),
  (25,20497.31,'2025-12-07','2025-12-07','PAGO'),
  (26,20497.31,'2026-01-07','2026-01-07','PAGO'),
  (27,20497.31,'2026-02-07','2026-02-07','PAGO'),
  (28,20497.31,'2026-03-07','2026-03-07','PAGO'),
  (29,20497.31,'2026-04-07','2026-04-07','PAGO'),
  (30,20497.31,'2026-05-07','2026-05-07','PAGO'),
  (31,20497.31,'2026-06-07','2026-06-07','PAGO'),
  (32,20497.31,'2026-07-07','2026-07-07','PAGO'),
  (33,20497.31,'2026-08-07','2026-08-07','PAGO'),
  (34,20497.31,'2026-09-07','2026-09-07','PAGO'),
  (35,20497.31,'2026-10-07','2026-10-07','PAGO'),
  (36,20497.31,'2026-11-07','2026-11-07','PAGO'),
  (37,20497.31,'2026-12-07','2026-12-07','PAGO'),
  (38,20497.31,'2027-01-07',null,'A_PAGAR'),
  (39,20497.31,'2027-02-07',null,'A_PAGAR'),
  (40,20497.31,'2027-03-07',null,'A_PAGAR'),
  (41,20497.31,'2027-04-07',null,'A_PAGAR'),
  (42,20497.31,'2027-05-07',null,'A_PAGAR'),
  (43,20497.31,'2027-06-07',null,'A_PAGAR'),
  (44,20497.31,'2027-07-07',null,'A_PAGAR'),
  (45,20497.31,'2027-08-07',null,'A_PAGAR'),
  (46,20497.31,'2027-09-07',null,'A_PAGAR'),
  (47,20497.31,'2027-10-07',null,'A_PAGAR'),
  (48,20497.31,'2027-11-07',null,'A_PAGAR'),
  (49,20497.31,'2027-12-07',null,'A_PAGAR'),
  (50,20497.31,'2028-01-07',null,'A_PAGAR'),
  (51,20497.31,'2028-02-07',null,'A_PAGAR'),
  (52,20497.31,'2028-03-07',null,'A_PAGAR'),
  (53,20497.31,'2028-04-07',null,'A_PAGAR'),
  (54,20497.31,'2028-05-07',null,'A_PAGAR'),
  (55,20497.31,'2028-06-07',null,'A_PAGAR'),
  (56,20497.31,'2028-07-07',null,'A_PAGAR'),
  (57,20497.31,'2028-08-07',null,'A_PAGAR'),
  (58,20497.31,'2028-09-07',null,'A_PAGAR'),
  (59,20497.31,'2028-10-07',null,'A_PAGAR'),
  (60,20497.31,'2028-11-07',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

update endividamento set saldo_quitacao = 408009.19, data_quitacao = '2026-12-10' where descricao = 'Financiamento Bradesco 291470565' and saldo_quitacao is null;

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Financiamento Bradesco 291461150', 'Bradesco', null, 1229838.60, 60, 1.33, '2023-12-07', 'ATIVO', 'Valor financiado R$ 845.000,00. Taxa ~1,33% a.m. estimada (o extrato não separa juros). Veículo não informado. Parcelas 1 a 37 importadas como pagas, com data de pagamento = vencimento; vencimento no dia 07. Saldo para quitação: valor para antecipar todas as parcelas na posição de 10/12/2026.', 'Importação', 408009.19, '2026-12-10'
  where not exists (select 1 from endividamento where descricao = 'Financiamento Bradesco 291461150')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,20497.31,'2023-12-07','2023-12-07','PAGO'),
  (2,20497.31,'2024-01-07','2024-01-07','PAGO'),
  (3,20497.31,'2024-02-07','2024-02-07','PAGO'),
  (4,20497.31,'2024-03-07','2024-03-07','PAGO'),
  (5,20497.31,'2024-04-07','2024-04-07','PAGO'),
  (6,20497.31,'2024-05-07','2024-05-07','PAGO'),
  (7,20497.31,'2024-06-07','2024-06-07','PAGO'),
  (8,20497.31,'2024-07-07','2024-07-07','PAGO'),
  (9,20497.31,'2024-08-07','2024-08-07','PAGO'),
  (10,20497.31,'2024-09-07','2024-09-07','PAGO'),
  (11,20497.31,'2024-10-07','2024-10-07','PAGO'),
  (12,20497.31,'2024-11-07','2024-11-07','PAGO'),
  (13,20497.31,'2024-12-07','2024-12-07','PAGO'),
  (14,20497.31,'2025-01-07','2025-01-07','PAGO'),
  (15,20497.31,'2025-02-07','2025-02-07','PAGO'),
  (16,20497.31,'2025-03-07','2025-03-07','PAGO'),
  (17,20497.31,'2025-04-07','2025-04-07','PAGO'),
  (18,20497.31,'2025-05-07','2025-05-07','PAGO'),
  (19,20497.31,'2025-06-07','2025-06-07','PAGO'),
  (20,20497.31,'2025-07-07','2025-07-07','PAGO'),
  (21,20497.31,'2025-08-07','2025-08-07','PAGO'),
  (22,20497.31,'2025-09-07','2025-09-07','PAGO'),
  (23,20497.31,'2025-10-07','2025-10-07','PAGO'),
  (24,20497.31,'2025-11-07','2025-11-07','PAGO'),
  (25,20497.31,'2025-12-07','2025-12-07','PAGO'),
  (26,20497.31,'2026-01-07','2026-01-07','PAGO'),
  (27,20497.31,'2026-02-07','2026-02-07','PAGO'),
  (28,20497.31,'2026-03-07','2026-03-07','PAGO'),
  (29,20497.31,'2026-04-07','2026-04-07','PAGO'),
  (30,20497.31,'2026-05-07','2026-05-07','PAGO'),
  (31,20497.31,'2026-06-07','2026-06-07','PAGO'),
  (32,20497.31,'2026-07-07','2026-07-07','PAGO'),
  (33,20497.31,'2026-08-07','2026-08-07','PAGO'),
  (34,20497.31,'2026-09-07','2026-09-07','PAGO'),
  (35,20497.31,'2026-10-07','2026-10-07','PAGO'),
  (36,20497.31,'2026-11-07','2026-11-07','PAGO'),
  (37,20497.31,'2026-12-07','2026-12-07','PAGO'),
  (38,20497.31,'2027-01-07',null,'A_PAGAR'),
  (39,20497.31,'2027-02-07',null,'A_PAGAR'),
  (40,20497.31,'2027-03-07',null,'A_PAGAR'),
  (41,20497.31,'2027-04-07',null,'A_PAGAR'),
  (42,20497.31,'2027-05-07',null,'A_PAGAR'),
  (43,20497.31,'2027-06-07',null,'A_PAGAR'),
  (44,20497.31,'2027-07-07',null,'A_PAGAR'),
  (45,20497.31,'2027-08-07',null,'A_PAGAR'),
  (46,20497.31,'2027-09-07',null,'A_PAGAR'),
  (47,20497.31,'2027-10-07',null,'A_PAGAR'),
  (48,20497.31,'2027-11-07',null,'A_PAGAR'),
  (49,20497.31,'2027-12-07',null,'A_PAGAR'),
  (50,20497.31,'2028-01-07',null,'A_PAGAR'),
  (51,20497.31,'2028-02-07',null,'A_PAGAR'),
  (52,20497.31,'2028-03-07',null,'A_PAGAR'),
  (53,20497.31,'2028-04-07',null,'A_PAGAR'),
  (54,20497.31,'2028-05-07',null,'A_PAGAR'),
  (55,20497.31,'2028-06-07',null,'A_PAGAR'),
  (56,20497.31,'2028-07-07',null,'A_PAGAR'),
  (57,20497.31,'2028-08-07',null,'A_PAGAR'),
  (58,20497.31,'2028-09-07',null,'A_PAGAR'),
  (59,20497.31,'2028-10-07',null,'A_PAGAR'),
  (60,20497.31,'2028-11-07',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

update endividamento set saldo_quitacao = 408009.19, data_quitacao = '2026-12-10' where descricao = 'Financiamento Bradesco 291461150' and saldo_quitacao is null;

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Consórcio Bradesco – Rodotrem basculante (…022388)', 'Bradesco Consórcios', null, 33884.32, 18, null, '2027-01-12', 'ATIVO', 'Consórcio Bradesco em nome de Ivan Alves Silva. Cotas em aberto: 2733/488, 2755/580. Chassi 9ADB0902PRA022388. Valor da parcela estimado (saldo devedor ÷ parcelas que faltam, relatório de 07/12/2026); conferir pelo boleto. Só as parcelas que faltam foram importadas; as cotas de máquinas (pessoa física) ficaram de fora.', 'Importação', 33884.32, '2026-12-07'
  where not exists (select 1 from endividamento where descricao = 'Consórcio Bradesco – Rodotrem basculante (…022388)')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,1935.67,'2027-01-12',null,'A_PAGAR'),
  (2,1935.67,'2027-02-12',null,'A_PAGAR'),
  (3,1935.67,'2027-03-12',null,'A_PAGAR'),
  (4,1935.67,'2027-04-12',null,'A_PAGAR'),
  (5,1935.67,'2027-05-12',null,'A_PAGAR'),
  (6,1935.67,'2027-06-12',null,'A_PAGAR'),
  (7,1935.67,'2027-07-12',null,'A_PAGAR'),
  (8,1935.67,'2027-08-12',null,'A_PAGAR'),
  (9,1935.67,'2027-09-12',null,'A_PAGAR'),
  (10,1935.67,'2027-10-12',null,'A_PAGAR'),
  (11,1935.67,'2027-11-12',null,'A_PAGAR'),
  (12,1935.67,'2027-12-12',null,'A_PAGAR'),
  (13,1935.67,'2028-01-12',null,'A_PAGAR'),
  (14,1935.67,'2028-02-12',null,'A_PAGAR'),
  (15,1935.67,'2028-03-12',null,'A_PAGAR'),
  (16,1935.67,'2028-04-12',null,'A_PAGAR'),
  (17,1935.74,'2028-05-12',null,'A_PAGAR'),
  (18,977.86,'2028-06-14',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

update endividamento set saldo_quitacao = 33884.32, data_quitacao = '2026-12-07' where descricao = 'Consórcio Bradesco – Rodotrem basculante (…022388)' and saldo_quitacao is null;

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Consórcio Bradesco – Rodotrem basculante (…022387)', 'Bradesco Consórcios', null, 34985.97, 18, null, '2027-01-14', 'ATIVO', 'Consórcio Bradesco em nome de Ivan Alves Silva. Cotas em aberto: 2773/69, 2776/353. Chassi 9ADB0902PRA022387. Valor da parcela estimado (saldo devedor ÷ parcelas que faltam, relatório de 07/12/2026); conferir pelo boleto. Só as parcelas que faltam foram importadas; as cotas de máquinas (pessoa física) ficaram de fora.', 'Importação', 34985.97, '2026-12-07'
  where not exists (select 1 from endividamento where descricao = 'Consórcio Bradesco – Rodotrem basculante (…022387)')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,1943.67,'2027-01-14',null,'A_PAGAR'),
  (2,1943.67,'2027-02-14',null,'A_PAGAR'),
  (3,1943.67,'2027-03-14',null,'A_PAGAR'),
  (4,1943.67,'2027-04-14',null,'A_PAGAR'),
  (5,1943.67,'2027-05-14',null,'A_PAGAR'),
  (6,1943.67,'2027-06-14',null,'A_PAGAR'),
  (7,1943.67,'2027-07-14',null,'A_PAGAR'),
  (8,1943.67,'2027-08-14',null,'A_PAGAR'),
  (9,1943.67,'2027-09-14',null,'A_PAGAR'),
  (10,1943.67,'2027-10-14',null,'A_PAGAR'),
  (11,1943.67,'2027-11-14',null,'A_PAGAR'),
  (12,1943.67,'2027-12-14',null,'A_PAGAR'),
  (13,1943.67,'2028-01-14',null,'A_PAGAR'),
  (14,1943.67,'2028-02-14',null,'A_PAGAR'),
  (15,1943.67,'2028-03-14',null,'A_PAGAR'),
  (16,1943.67,'2028-04-14',null,'A_PAGAR'),
  (17,1943.67,'2028-05-14',null,'A_PAGAR'),
  (18,1943.58,'2028-06-14',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

update endividamento set saldo_quitacao = 34985.97, data_quitacao = '2026-12-07' where descricao = 'Consórcio Bradesco – Rodotrem basculante (…022387)' and saldo_quitacao is null;

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Consórcio Bradesco – Dolly (…022386)', 'Bradesco Consórcios', null, 17316.95, 18, null, '2027-01-14', 'ATIVO', 'Consórcio Bradesco em nome de Ivan Alves Silva. Cotas em aberto: 2779/43. Chassi 9ADM0452PRA022386. Valor da parcela estimado (saldo devedor ÷ parcelas que faltam, relatório de 07/12/2026); conferir pelo boleto. Só as parcelas que faltam foram importadas; as cotas de máquinas (pessoa física) ficaram de fora.', 'Importação', 17316.95, '2026-12-07'
  where not exists (select 1 from endividamento where descricao = 'Consórcio Bradesco – Dolly (…022386)')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,962.05,'2027-01-14',null,'A_PAGAR'),
  (2,962.05,'2027-02-14',null,'A_PAGAR'),
  (3,962.05,'2027-03-14',null,'A_PAGAR'),
  (4,962.05,'2027-04-14',null,'A_PAGAR'),
  (5,962.05,'2027-05-14',null,'A_PAGAR'),
  (6,962.05,'2027-06-14',null,'A_PAGAR'),
  (7,962.05,'2027-07-14',null,'A_PAGAR'),
  (8,962.05,'2027-08-14',null,'A_PAGAR'),
  (9,962.05,'2027-09-14',null,'A_PAGAR'),
  (10,962.05,'2027-10-14',null,'A_PAGAR'),
  (11,962.05,'2027-11-14',null,'A_PAGAR'),
  (12,962.05,'2027-12-14',null,'A_PAGAR'),
  (13,962.05,'2028-01-14',null,'A_PAGAR'),
  (14,962.05,'2028-02-14',null,'A_PAGAR'),
  (15,962.05,'2028-03-14',null,'A_PAGAR'),
  (16,962.05,'2028-04-14',null,'A_PAGAR'),
  (17,962.05,'2028-05-14',null,'A_PAGAR'),
  (18,962.10,'2028-06-14',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

update endividamento set saldo_quitacao = 17316.95, data_quitacao = '2026-12-07' where descricao = 'Consórcio Bradesco – Dolly (…022386)' and saldo_quitacao is null;

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Consórcio Bradesco – Rodotrem basculante (…023407)', 'Bradesco Consórcios', null, 35449.14, 19, null, '2027-01-12', 'ATIVO', 'Consórcio Bradesco em nome de Ivan Alves Silva. Cotas em aberto: 2780/297, 2786/724. Chassi 9ADB0902PRA023407. Cota quitada: 2785/471. Valor da parcela estimado (saldo devedor ÷ parcelas que faltam, relatório de 07/12/2026); conferir pelo boleto. Só as parcelas que faltam foram importadas; as cotas de máquinas (pessoa física) ficaram de fora.', 'Importação', 35449.14, '2026-12-07'
  where not exists (select 1 from endividamento where descricao = 'Consórcio Bradesco – Rodotrem basculante (…023407)')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,1917.79,'2027-01-12',null,'A_PAGAR'),
  (2,1917.79,'2027-02-12',null,'A_PAGAR'),
  (3,1917.79,'2027-03-12',null,'A_PAGAR'),
  (4,1917.79,'2027-04-12',null,'A_PAGAR'),
  (5,1917.79,'2027-05-12',null,'A_PAGAR'),
  (6,1917.79,'2027-06-12',null,'A_PAGAR'),
  (7,1917.79,'2027-07-12',null,'A_PAGAR'),
  (8,1917.79,'2027-08-12',null,'A_PAGAR'),
  (9,1917.79,'2027-09-12',null,'A_PAGAR'),
  (10,1917.79,'2027-10-12',null,'A_PAGAR'),
  (11,1917.79,'2027-11-12',null,'A_PAGAR'),
  (12,1917.79,'2027-12-12',null,'A_PAGAR'),
  (13,1917.79,'2028-01-12',null,'A_PAGAR'),
  (14,1917.79,'2028-02-12',null,'A_PAGAR'),
  (15,1917.79,'2028-03-12',null,'A_PAGAR'),
  (16,1917.79,'2028-04-12',null,'A_PAGAR'),
  (17,1917.79,'2028-05-12',null,'A_PAGAR'),
  (18,1917.86,'2028-06-12',null,'A_PAGAR'),
  (19,928.85,'2028-07-12',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

update endividamento set saldo_quitacao = 35449.14, data_quitacao = '2026-12-07' where descricao = 'Consórcio Bradesco – Rodotrem basculante (…023407)' and saldo_quitacao is null;

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Consórcio Bradesco – Graneleiro Randon 3E (…541509)', 'Bradesco Consórcios', null, 1793.85, 1, null, '2026-12-10', 'QUITADO', 'Consórcio Bradesco em nome de Ivan Alves Silva. Cotas em aberto: 2795/295. Chassi 9ADG0942RRM541509. Cota quitada: 2791/147. Valor da parcela estimado (saldo devedor ÷ parcelas que faltam, relatório de 07/12/2026); conferir pelo boleto. Só as parcelas que faltam foram importadas; as cotas de máquinas (pessoa física) ficaram de fora.', 'Importação', null, null
  where not exists (select 1 from endividamento where descricao = 'Consórcio Bradesco – Graneleiro Randon 3E (…541509)')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,1793.85,'2026-12-10','2026-12-10','PAGO')
) as v(numero, valor, venc, pag, st);

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Consórcio Bradesco – Dolly (…023409)', 'Bradesco Consórcios', null, 18648.99, 19, null, '2027-01-12', 'ATIVO', 'Consórcio Bradesco em nome de Ivan Alves Silva. Cotas em aberto: 2804/573. Chassi 9ADM0452PRA023409. Cota quitada: 2801/386. Valor da parcela estimado (saldo devedor ÷ parcelas que faltam, relatório de 07/12/2026); conferir pelo boleto. Só as parcelas que faltam foram importadas; as cotas de máquinas (pessoa física) ficaram de fora.', 'Importação', 18648.99, '2026-12-07'
  where not exists (select 1 from endividamento where descricao = 'Consórcio Bradesco – Dolly (…023409)')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,981.53,'2027-01-12',null,'A_PAGAR'),
  (2,981.53,'2027-02-12',null,'A_PAGAR'),
  (3,981.53,'2027-03-12',null,'A_PAGAR'),
  (4,981.53,'2027-04-12',null,'A_PAGAR'),
  (5,981.53,'2027-05-12',null,'A_PAGAR'),
  (6,981.53,'2027-06-12',null,'A_PAGAR'),
  (7,981.53,'2027-07-12',null,'A_PAGAR'),
  (8,981.53,'2027-08-12',null,'A_PAGAR'),
  (9,981.53,'2027-09-12',null,'A_PAGAR'),
  (10,981.53,'2027-10-12',null,'A_PAGAR'),
  (11,981.53,'2027-11-12',null,'A_PAGAR'),
  (12,981.53,'2027-12-12',null,'A_PAGAR'),
  (13,981.53,'2028-01-12',null,'A_PAGAR'),
  (14,981.53,'2028-02-12',null,'A_PAGAR'),
  (15,981.53,'2028-03-12',null,'A_PAGAR'),
  (16,981.53,'2028-04-12',null,'A_PAGAR'),
  (17,981.53,'2028-05-12',null,'A_PAGAR'),
  (18,981.53,'2028-06-12',null,'A_PAGAR'),
  (19,981.45,'2028-07-12',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

update endividamento set saldo_quitacao = 18648.99, data_quitacao = '2026-12-07' where descricao = 'Consórcio Bradesco – Dolly (…023409)' and saldo_quitacao is null;

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Consórcio Bradesco – Cotas sem bem vinculado', 'Bradesco Consórcios', null, 72125.16, 19, null, '2027-01-12', 'ATIVO', 'Consórcio Bradesco em nome de Ivan Alves Silva. Cotas em aberto: 2808/459, 3660/141, 3672/94. Valor da parcela estimado (saldo devedor ÷ parcelas que faltam, relatório de 07/12/2026); conferir pelo boleto. Só as parcelas que faltam foram importadas; as cotas de máquinas (pessoa física) ficaram de fora. 2808/459 e 3672/94 ainda não contempladas. 3660/141 contemplada em 12/08/2026 (lance R$ 15.800) com crédito de R$ 76.693,35 ainda não usado. Fora desta dívida: canceladas 3105/301 e 3109/564 (R$ 31.676,71 cada, devolução até mar/2027) e 10535/138 (R$ 27.949,90 de devolução a receber).', 'Importação', 72125.16, '2026-12-07'
  where not exists (select 1 from endividamento where descricao = 'Consórcio Bradesco – Cotas sem bem vinculado')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,3966.37,'2027-01-12',null,'A_PAGAR'),
  (2,3966.37,'2027-02-12',null,'A_PAGAR'),
  (3,3966.37,'2027-03-12',null,'A_PAGAR'),
  (4,3966.37,'2027-04-12',null,'A_PAGAR'),
  (5,3966.37,'2027-05-12',null,'A_PAGAR'),
  (6,3966.37,'2027-06-12',null,'A_PAGAR'),
  (7,3966.37,'2027-07-12',null,'A_PAGAR'),
  (8,3966.37,'2027-08-12',null,'A_PAGAR'),
  (9,3966.37,'2027-09-12',null,'A_PAGAR'),
  (10,3966.37,'2027-10-12',null,'A_PAGAR'),
  (11,3966.37,'2027-11-12',null,'A_PAGAR'),
  (12,3966.37,'2027-12-12',null,'A_PAGAR'),
  (13,3966.37,'2028-01-12',null,'A_PAGAR'),
  (14,3966.37,'2028-02-12',null,'A_PAGAR'),
  (15,3966.37,'2028-03-12',null,'A_PAGAR'),
  (16,3966.37,'2028-04-12',null,'A_PAGAR'),
  (17,3966.37,'2028-05-12',null,'A_PAGAR'),
  (18,3141.97,'2028-06-12',null,'A_PAGAR'),
  (19,1554.90,'2028-07-12',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

update endividamento set saldo_quitacao = 72125.16, data_quitacao = '2026-12-07' where descricao = 'Consórcio Bradesco – Cotas sem bem vinculado' and saldo_quitacao is null;

with h as (
  insert into endividamento (descricao, credor, placa, valor_total, qtd_parcelas, taxa_juros, data_inicio, status, observacao, lancador, saldo_quitacao, data_quitacao)
  select 'Consórcio Bradesco – Rodotrem basculante (…023408)', 'Bradesco Consórcios', null, 34969.34, 20, null, '2027-01-14', 'ATIVO', 'Consórcio Bradesco em nome de Ivan Alves Silva. Cotas em aberto: 2809/221, 3673/270. Chassi 9ADB0902PRA023408. Cota quitada: 2806/528. Valor da parcela estimado (saldo devedor ÷ parcelas que faltam, relatório de 07/12/2026); conferir pelo boleto. Só as parcelas que faltam foram importadas; as cotas de máquinas (pessoa física) ficaram de fora.', 'Importação', 34969.34, '2026-12-07'
  where not exists (select 1 from endividamento where descricao = 'Consórcio Bradesco – Rodotrem basculante (…023408)')
  returning id
)
insert into endividamento_parcelas (divida_id, numero, valor, vencimento, pagamento, status)
select h.id, v.numero, v.valor, v.venc::date, v.pag::date, v.st
from h, (values
  (1,1842.87,'2027-01-14',null,'A_PAGAR'),
  (2,1842.87,'2027-02-14',null,'A_PAGAR'),
  (3,1842.87,'2027-03-14',null,'A_PAGAR'),
  (4,1842.87,'2027-04-14',null,'A_PAGAR'),
  (5,1842.87,'2027-05-14',null,'A_PAGAR'),
  (6,1842.87,'2027-06-14',null,'A_PAGAR'),
  (7,1842.87,'2027-07-14',null,'A_PAGAR'),
  (8,1842.87,'2027-08-14',null,'A_PAGAR'),
  (9,1842.87,'2027-09-14',null,'A_PAGAR'),
  (10,1842.87,'2027-10-14',null,'A_PAGAR'),
  (11,1842.87,'2027-11-14',null,'A_PAGAR'),
  (12,1842.87,'2027-12-14',null,'A_PAGAR'),
  (13,1842.87,'2028-01-14',null,'A_PAGAR'),
  (14,1842.87,'2028-02-14',null,'A_PAGAR'),
  (15,1842.87,'2028-03-14',null,'A_PAGAR'),
  (16,1842.87,'2028-04-14',null,'A_PAGAR'),
  (17,1842.87,'2028-05-14',null,'A_PAGAR'),
  (18,1842.83,'2028-06-14',null,'A_PAGAR'),
  (19,898.88,'2028-07-14',null,'A_PAGAR'),
  (20,898.84,'2028-08-14',null,'A_PAGAR')
) as v(numero, valor, venc, pag, st);

update endividamento set saldo_quitacao = 34969.34, data_quitacao = '2026-12-07' where descricao = 'Consórcio Bradesco – Rodotrem basculante (…023408)' and saldo_quitacao is null;

select id, descricao, valor_total, qtd_parcelas, saldo_quitacao, data_quitacao from endividamento where lancador = 'Importação' order by id;
