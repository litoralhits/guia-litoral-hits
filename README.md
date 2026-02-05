# Guia Litoral Hits - Plataforma Regional (Base Profissional)

Monorepo com base escalável para o ecossistema **Guia Litoral Hits**:

- `mobile/`: app Flutter para usuário final (rádio + guia comercial + tour)
- `admin/`: painel administrativo em Next.js + Supabase
- `backend/supabase/`: schema SQL, RLS inicial e seeds
- `docs/`: decisões arquiteturais e roadmap de produto

## Visão do Produto

Plataforma regional SaaS para cidades do litoral focada em:

1. monetização com lojistas (planos e destaque)
2. retenção via rádio online com player persistente
3. expansão por cidades sem refatoração estrutural

## Requisitos

- Flutter 3.24+
- Dart 3.5+
- Node 20+
- npm 10+
- Projeto Supabase

## Quick Start

### 1) Backend (Supabase)

1. Criar projeto no Supabase.
2. Executar `backend/supabase/schema.sql` no SQL Editor.
3. (Opcional) Executar `backend/supabase/seed.sql`.
4. Configurar bucket público `media` para logos e imagens.

### 2) Admin Web

```bash
cd admin
cp .env.example .env.local
npm install
npm run dev
```

Acessar: `http://localhost:3000`

### 3) Mobile

```bash
cd mobile
cp .env.example .env
flutter pub get
flutter run
```

## Estrutura

```txt
.
├─ mobile/                 # Flutter app
├─ admin/                  # Next.js admin panel
├─ backend/supabase/       # SQL schema + seeds + notes
└─ docs/                   # arquitetura e decisões de produto
```

## Roadmap já preparado

- autenticação de usuários do app
- chat ao vivo
- sorteios
- push notifications
- cobrança/planos avançados


## Tour rápido do projeto

Consulte `docs/project-tour.md` para um guia objetivo de estrutura e setup.
