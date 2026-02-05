insert into public.cidades (nome)
values ('Bertioga'), ('Santos'), ('Guarujá'), ('Praia Grande')
on conflict do nothing;

insert into public.categorias (nome)
values ('Mercado'), ('Restaurante'), ('Oficina'), ('Loja'), ('Serviços')
on conflict do nothing;
