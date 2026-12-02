# Dashboard de Saúde — App mobile (Flutter)

Versão mobile do dashboard do TCC. Usa **o mesmo backend** do front web
(Node + Express + MariaDB) e a mesma paleta de cores.

## Estrutura (espelha o front web)

```
lib/
  main.dart            -> ponto de entrada, tema e AuthGate (login x dashboard)
  config.dart          -> endereço da API
  components/          -> cards, gráficos, menu lateral, campos de formulário
    charts/            -> sparkline, anéis, barras, linha (CustomPainter)
  context/             -> estado: auth, tema, perfil, dados de saúde
  data/                -> categorias e dados fictícios das telas de categoria
  pages/               -> login, dashboard, perfil, categoria, compartilhamento
  services/api.dart    -> chamadas ao backend
  styles/              -> paleta clara/escura e ThemeData
  utils/               -> formatação e cálculo das tendências
assets/images/logo.png -> logo da tela de login
```

## Como rodar

1. Instale o Flutter (versão 3.22 ou mais nova) e rode `flutter doctor`.
2. Na pasta do projeto, gere as pastas `android/` e `ios/`:
   ```
   flutter create --platforms=android,ios --project-name saude_mobile .
   ```
   Depois **apague** o arquivo `test/widget_test.dart` que ele cria
   (ele referencia um app de exemplo que não existe aqui).
3. Android — abra `android/app/src/main/AndroidManifest.xml` e:
   - antes de `<application ...>`, acrescente:
     `<uses-permission android:name="android.permission.INTERNET"/>`
   - dentro da tag `<application ...>`, acrescente:
     `android:usesCleartextTraffic="true"`
     (o backend local usa http, sem https)
4. Instale as dependências: `flutter pub get`
5. Deixe o **backend rodando** na porta 3001 (com `DB_PASSWORD` preenchido).
6. Rode o app:
   - Emulador Android (padrão, usa 10.0.2.2):
     `flutter run`
   - Celular físico (mesmo Wi-Fi do PC; use o IP do seu computador):
     `flutter run --dart-define=API_URL=http://192.168.0.10:3001/api`
     (se não conectar, libere a porta 3001 no firewall do Windows)

Conta de demonstração: `adriana@demo.com` / `demo1234`
(botão "Usar conta de demonstração" na tela de login).

## Testar sem o backend (modo demonstração)

Com o servidor indisponível, rode com dados fictícios (qualquer e-mail e senha entram):

```
flutter create --platforms=web .
flutter pub get
flutter run -d chrome --dart-define=MOCK_API=true
```

O modo vem **desligado** por padrão; sem essa opção o app usa o backend normalmente.

## Perfil

Nome de exibição, foto, nascimento, tipo sanguíneo, altura, peso, objetivo e
contato de emergência ficam salvos **neste aparelho** (por usuário). O backend
atual não tem rota para atualizar usuário, então o e-mail é somente leitura.
