// https://typst-gost.ru/
// https://github.com/typst-gost/modern-g7-32

#import "@preview/modern-g7-32:0.2.0": appendix-heading, appendixes, enum-numbering, gost

#set enum(numbering: enum-numbering)
#show: gost.with(
  organization: "Название организации",
  report-type: "Отчёт",
  about: "О лабораторной работе",
  subject: "Название работы",
  manager: (name: "Иванов И. И.", position: "Должность", title: "Руководитель,"),
  performers: ((name: "Петров П. П.", position: "Студент"),),
  city: "Санкт-Петербург",
  year: auto,
)
#set text(font: ("Times New Roman", "Liberation Serif"))
#set raw(theme: none)
#show table.cell.where(y: 0): set align(center)
#show table.cell.where(y: 0): strong

#outline()

= Введение

Текст введения.

= Теоретическая часть

Текст раздела @example-source. Пример вставки изображения указан на рисунке @example-figure.

#figure(
  rect(width: 70%, height: 4cm, stroke: 0.5pt, align(center + horizon)[Место для рисунка]),
  caption: [Пример рисунка],
) <example-figure>

Пример списка:

- первый пункт;
- второй пункт:
  + подпункт а;
  + подпункт б.

= Практическая часть

Пример формулы @example-formula:

$ E = N_"ошибок" / N = 1 - "accuracy" $ <example-formula>

Пример таблицы показан на таблице @example-table:

#figure(
  table(
    columns: (2fr, 1fr, 1fr),
    table.header([Параметр], [Значение 1], [Значение 2]),
    [Показатель A], [1,23 %], [4,56 %],
    [Показатель B], [7,89 %], [0,12 %],
  ),
  caption: [Пример таблицы],
) <example-table>

Листинг программы приведён в приложении @appendix-listing.

= Заключение

Текст заключения.

#bibliography(bytes("
@online{example-source,
  title = {Typst Documentation},
  url = {https://typst.app/docs/},
  year = {2026},
}
"))

#show: appendixes

#appendix-heading("справочное")[Листинг программы] <appendix-listing>

```python
def main():
    print("Hello, world!")

if __name__ == "__main__":
    main()
```
