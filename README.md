# Кототиндер

Приложение для свайпа котиков: лайк/дизлайк, детали породы, список пород.

## Что есть
- случайный кот с тайлами и счётчиком;
- экран деталей с описанием и характеристиками;
- вкладка "Породы" с поиском;
- диалог ошибок и кнопка "Проверить ошибку";
- кастомная тема и иконка.

## Стек
Flutter 3.9, http, cached_network_image, provider, shared_preferences, flutter_lints, flutter_launcher_icons.

## Запуск
1. Получить ключ на thecatapi.com.
2. Команды:
   `
   flutter pub get
   flutter run --dart-define=CAT_API_KEY=ВАШ_КЛЮЧ
   `

## APK
`
flutter build apk --release --dart-define=CAT_API_KEY=ВАШ_КЛЮЧ
`
Файл: build/app/outputs/flutter-apk/app-release.apk (копия в release/app-release.apk).

## Скриншоты
| Главный экран | Детали |
| --- | --- |
| ![Tinder](screenshots/1.png) | ![Details](screenshots/2.png) |

| Диалог ошибки | Свайпы|
| --- | --- |
| ![Tinder wide](screenshots/3.png) | ![Breeds list](screenshots/4.png) |

| Список пород | Поиск                              |
| --- |------------------------------------|
| ![Search](screenshots/5.png) | ![Error dialog](screenshots/6.png) |

Дополнительно: ![More UI](screenshots/7.png)
