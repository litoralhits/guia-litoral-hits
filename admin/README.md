# Admin Web (Next.js)

## O que já está pronto

- Login por email/senha com Supabase Auth (`/login`)
- Rotas protegidas por middleware em `/admin/*`
- Apenas usuários com `profiles.role = 'admin'` acessam o painel
- Dashboard com métricas
- CRUD de cidades, categorias e lojistas
- CRUD completo de pontos turísticos com upload de imagem no Storage (`media`)

## Rodar localmente

```bash
cp .env.example .env.local
npm install
npm run dev
```

Acesso:
- Login: `http://localhost:3000/login`
- Painel: `http://localhost:3000/admin`

## Conectar ao Supabase

1. Crie um projeto no Supabase.
2. Execute `backend/supabase/schema.sql` no SQL Editor.
3. (Opcional) Execute `backend/supabase/seed.sql`.
4. Em `admin/.env.local`, informe:

```env
NEXT_PUBLIC_SUPABASE_URL=...
NEXT_PUBLIC_SUPABASE_ANON_KEY=...
```

## Criar admin

Após criar o usuário no Supabase Auth, rode:

```sql
update public.profiles
set role = 'admin'
where id = 'UUID_DO_USUARIO';
```
