# Распоред за испити

Flutter апликација за распоред на испити (Лабораториска вежба 1 – Мобилни информациски системи).
Индекс: **236010**

## Функционалности
- Листа од 12 испити, подредени хронолошки по датум
- За секој испит: предмет, датум, време и простории (Card дизајн со икони)
- Различни бои за поминати (сиво-виолетова) и идни (сино-зелена) испити
- Беџ најдолу со вкупниот број испити
- Детален преглед со преостанато време во формат „X дена, Y часа“
- Статички (hardcoded) податоци, named параметри во конструкторите

## Структура
```
lib/
├── main.dart
├── models/exam.dart            # класа Exam
├── data/exam_data.dart         # статичка листа и сортирање
├── theme/app_colors.dart
├── utils/date_formatter.dart
├── screens/
│   ├── exam_list_screen.dart
│   └── exam_details_screen.dart
└── widgets/
    ├── exam_card.dart
    ├── exam_status_chip.dart
    └── exam_count_badge.dart
```

## Стартување
```bash
flutter pub get
flutter run
```

## Screenshots

| Листа на испити | Листа (идни испити) |
|---|---|
| ![Листа](screenshots/01_lista.png) | ![Скролирана листа](screenshots/02_lista_skrolirana.png) |

| Детали – иден испит | Детали – поминат испит |
|---|---|
| ![Детали](screenshots/03_detali.png) | ![Детали поминат](screenshots/04_detali_pominat.png) |
