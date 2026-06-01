# Task Planner

Flutter-приложение для учебного задания: чистая архитектура и управление состоянием через Bloc.

## Что реализовано

- `data` слой: локальный источник данных, модель и реализация репозитория.
- `domain` слой: сущность `Task`, абстрактный репозиторий и use cases.
- `presentation` слой: экран, виджеты и `TasksBloc`.
- Добавление, удаление и отметка задач как выполненных.
- Widget test для основного пользовательского сценария.

## Структура

```text
lib/src/
  core/
  features/tasks/
    data/
    domain/
    presentation/
```

## Запуск

```bash
flutter pub get
flutter run
```

## Проверка

```bash
flutter analyze
flutter test
```
