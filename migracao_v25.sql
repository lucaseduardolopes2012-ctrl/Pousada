-- v25: descrição do quarto editável no painel (máx. 500 letras)
alter table public.quartos drop constraint if exists quartos_descricao_ok;
alter table public.quartos add constraint quartos_descricao_ok check (descricao is null or length(descricao) <= 500);
