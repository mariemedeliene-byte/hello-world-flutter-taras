# hello-world-flutter-taras

Практична робота 3 «Hello World в Flutter» - «Програмування для мобільних платформ».
Автор: Тарас Денис Миколайович (alk43).

## Що зроблено

- Застосунок з одним екраном: привітання змінюється за кнопкою
  (Hello, World! / Привіт, світе! / Hallo, Welt!).
- `HelloPage` - `StatefulWidget`; стан (`_index`) змінюється через `setState`.
- Логування життєвого циклу `State`: `initState`, `didChangeDependencies`, `dispose`.
- Кольори беруться з `Theme.of(context)`, тема Material 3 (`ColorScheme.fromSeed`).
- Код розділено на файли: `main.dart`, `app.dart`, `hello_page.dart`.
- Віджет-тест перевіряє зміну привітання після натискання кнопки.

## Структура

```
lib/
  main.dart        - точка входу
  app.dart         - HelloApp (MaterialApp, тема)
  hello_page.dart  - HelloPage (екран зі станом)
test/
  widget_test.dart
docs/              - скриншоти
```

## Як запустити

```
flutter pub get
flutter analyze
flutter test
flutter run
```

## Скриншоти

Скриншоти лежать у каталозі `docs/`. Знімки зроблено на Windows-ПК: `flutter doctor -v` у консолі, застосунок запущено командою `flutter run -d chrome` і знято вікно Chrome. Android-емулятора й фізичного пристрою на цьому ПК немає, тому знімків з емулятора чи пристрою тут немає.

| flutter doctor -v | Застосунок (Chrome) | Після натискання кнопки |
|---|---|---|
| ![flutter doctor](docs/flutter-doctor.png) | ![застосунок](docs/app-chrome.png) | ![після натискання](docs/app-chrome-after-click.png) |

## Труднощі та їх розв'язання

> TODO: описати власні труднощі під час налаштування середовища (SDK, емулятор тощо).

## Декларація використання ШІ

Відповідно до принципів академічної доброчесності зазначаю, що під час виконання роботи використовувався ШІ-асистент Claude (Anthropic) для: налагодження коду, пошуку довідкової інформації та форматування звітів і документації.

- Інструмент: Claude (Anthropic).
- Мета: допомога зі структуруванням коду (поділ на файли), підготовка README та віджет-тесту.
- Промпт: > TODO: вставити текст запиту, який подавався.
- Фрагменти, що увійшли до роботи: `lib/*.dart`, `test/widget_test.dart`, текст `README.md`.
- Власне доопрацювання: > TODO: описати, що перевірено й змінено самостійно (запуск, `flutter analyze`, `flutter test`).
