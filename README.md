# Todo List – Flutter App

Это небольшое тестовое приложение, реализованное по готовому дизайну из Figma.  
Цель проекта — показать качество вёрстки, работу с локальной базой данных и использование архитектуры с разделением на слои.

---

##  Возможности

- Добавление новой задачи через нижний BottomSheet
- Выбор даты завершения с помощью календаря
- Разделение задач по статусам:
  - К выполнению
  - В работе
  - На проверке
  - Выполнено
- Подсветка просроченных задач
- Сохранение данных локально (Hive)
- Полное соответствие дизайну из Figma

---

##  Используемые технологии

- **Flutter**
- **Hive** — локальное хранение данных
- **flutter_bloc** — управление состоянием
- **Adaptive UI** — корректное отображение на Android и iOS
- Разделение кода на:
  - data
  - presentation
  - widgets
  - core

---

##  Структура проекта

lib/
main.dart
app.dart

core/
theme/
app_colors.dart
app_theme.dart
widgets/
app_text_field.dart

features/
todo/
data/
todo_model.dart
todo_status.dart
todo_storage.dart

presentation/
bloc/
todo_bloc.dart
todo_event.dart
todo_state.dart

widgets/
todo_section.dart
todo_section_header.dart
todo_card.dart
todo_status_badge.dart
create_todo_bottom_sheet.dart
todo_page.dart


##  Запуск проекта
Перед запуском убедитесь, что Hive и адаптеры сгенерированы:

flutter pub run build_runner build --delete-conflicting-outputs