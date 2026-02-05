# Arquitetura - Guia Litoral Hits

## 1. Estratégia de produto (visão startup)

- **North Star**: reter audiência diária na rádio e converter lojistas em recorrência mensal.
- **Modelo SaaS regional**: mesma plataforma, múltiplas cidades, com segmentação por `cidade_id`.
- **Monetização embutida no domínio**: `plano`, `destaque`, `prioridade` e `ordem_exibicao` já no schema.

## 2. Arquitetura técnica

### Monorepo

- `mobile/` Flutter (app de consumo)
- `admin/` Next.js (operação e vendas)
- `backend/supabase/` banco, regras e políticas

### Camadas

- **Apresentação**: telas e componentes reutilizáveis
- **Serviços**: player de rádio persistente, cliente Supabase
- **Dados**: PostgreSQL + Storage no Supabase

## 3. Decisões críticas

1. **Flutter + provider + go_router**: entrega rápida, organização por feature e escala para novos módulos.
2. **Player singleton em provider global**: evita restart ao trocar de rota.
3. **Supabase**: acelera backend com auth, storage e SQL relacional.
4. **Painel com CRUD genérico**: reduz custo inicial de manutenção e acelera operação comercial.

## 4. Escalabilidade prevista

- Multi-cidade via filtro por `cidade_id`
- Módulos futuros: login app, push, chat, sorteios
- Ranking comercial por plano sem refatoração de query
- Possibilidade de multi-tenant por região em evolução futura

## 5. UX e operação

- Primeira abertura pede cidade (contexto local imediato)
- Home com atalhos para reduzir atrito
- Painel com métricas simples para decisão de negócio diária
