# Mobile App (Flutter)

## MVP incluído

- seleção de cidade na primeira abertura
- home com banner e atalhos
- mini player persistente no rodapé
- tela de rádio com formulário de pedido de música
- guias base (comercial e tour)
- troca de cidade em configurações

## Rodar localmente

```bash
cp .env.example .env
flutter pub get
flutter run
```

## Próximas evoluções

- repositories/usecases por feature
- integração total das listagens via Supabase
- cache offline das cidades e conteúdos
- background audio avançado com audio_service
