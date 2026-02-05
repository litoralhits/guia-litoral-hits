# Tour Guiado do Projeto (objetivo)

## Estrutura de pastas

- `mobile/` → app Flutter para usuários finais.
- `admin/` → painel web (Next.js) para operação interna.
- `backend/supabase/` → schema SQL, políticas RLS, seeds e storage.

## Onde está cada parte

- Mobile: `mobile/lib/...`
- Admin: `admin/src/...`
- Backend: `backend/supabase/schema.sql` e `backend/supabase/seed.sql`

## Como rodar o admin localmente

```bash
cd admin
cp .env.example .env.local
npm install
npm run dev
```

Abra: `http://localhost:3000`

## Como conectar ao Supabase

1. Crie projeto no Supabase.
2. Execute `backend/supabase/schema.sql`.
3. (Opcional) Execute `backend/supabase/seed.sql`.
4. Preencha `admin/.env.local` com URL e ANON KEY.
5. Faça login em `/login` com email/senha (Supabase Auth).
6. Defina admin no profile (`public.profiles.role = 'admin'`).
7. As rotas `/admin/*` são protegidas por middleware e redirecionam para `/login` se não autenticado/admin.
