# Field Ops

Demo Flutter de **vistorias de campo** (foco em endemias / saúde pública) com **Clean Architecture + BLoC**.

Projeto público de portfólio — não contém código de cliente. Mostra a mesma disciplina de arquitetura usada em apps mobile de produção.

## Stack

- Flutter / Dart
- `flutter_bloc` + `equatable`
- `get_it` (injeção de dependências)
- Camadas: `domain` → `data` → `presentation`

## Arquitetura

```
lib/
  domain/          # entidades, contratos, use cases
  data/            # models, datasource local (mock), repository impl
  presentation/    # BLoC, pages, widgets
  core/            # DI
```

Fluxo: UI → BLoC → UseCase → Repository → DataSource.

## Como rodar

```sh
flutter pub get
flutter test
flutter run -d chrome   # ou android/ios
```

## O que o demo cobre

- Lista de vistorias com nível de risco
- Conclusão de vistoria via evento de BLoC
- Testes de use case e BLoC (`bloc_test` + `mocktail`)

## Autor

João Felipe — [GitHub](https://github.com/JoaoFelipeDev) · [Portfólio](https://github.com/JoaoFelipeDev/portfolio)
