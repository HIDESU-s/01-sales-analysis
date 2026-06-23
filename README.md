[English](#project-1--sales-and-stock-analysis) | [Русский](#проект-1--анализ-продаж-и-складских-остатков)

# Project 1 — Sales and Stock Analysis

## Overview

A learning analytics project focused on sales and inventory analysis for a small online store.

The project covers a full analytical pipeline:

**SQL → Excel → Power Query → Power BI**

Synthetic data is used, simulating a small e-commerce business: products, customers, orders, order line items and warehouse stock.

---

## Goal

Build a flat analytical table from multiple source tables, calculate key metrics and create an interactive dashboard.

Tasks completed:

- Join data from products, customers, orders, order items and stock tables
- Calculate revenue for completed orders
- Break down revenue by category and product
- Analyse monthly sales dynamics
- Identify products with the lowest stock level
- Build reports in Excel and Power BI

---

## Source Data

Five source tables are used:

| File | Description |
|---|---|
| `products.csv` | Product catalogue |
| `customers.csv` | Customer list |
| `orders.csv` | Customer orders |
| `order_items.csv` | Order line items |
| `stock.csv` | Current warehouse stock |

**Data relationships:**
- One customer → many orders
- One order → many products
- One product → many orders
- Stock is stored per product

---

## Tools

| Tool | Purpose |
|---|---|
| SQLite / DBeaver | Database creation, SQL queries, analytical view |
| Excel | RAW sheets, formulas, pivot tables, charts, dashboard |
| Power Query | Table joins, data type checks, view preparation |
| Power BI | Data model, DAX measures, KPI cards, interactive filters |

---

## Key Metrics

| Metric | Value |
|---|---|
| Total revenue (completed orders) | 30 700 ₽ |
| Completed orders | 4 |
| Average order value | 7 675 ₽ |
| Top product by revenue | Hoodie — 10 500 ₽ |
| Product with lowest stock | T-shirt — 0 pcs |

---

## Findings

- **Clothes** is the top-performing category by revenue
- **Hoodie** leads all products by total revenue
- **T-shirt** has zero stock and requires restocking attention
- Cancelled orders are excluded from all revenue calculations
- Stock data reflects current levels only — no movement history available

---

## Limitations

Project uses synthetic data. The following are not included:

- Returns and cancellation reasons
- Stock movement history
- Multi-city geography
- Suppliers and inter-warehouse transfers
- Cost of goods and profit margin

These limitations are planned to be addressed in Project 2.

---

## How to Reproduce

**SQL:**
1. Open DBeaver (or any SQLite client)
2. Create a new SQLite database
3. Import all CSV files from `/data` as tables (names must match file names)
4. Run `/sql/sales_analysis_project.sql`

**Excel:**
1. Open `/excel/sales_analysis_portfolio_v1.xlsx`
2. All formulas and pivot tables reference the RAW sheets — no additional setup needed

**Power BI:**
1. Open `/power_bi/sales_analysis_powerbi_v1.pbix`
2. If prompted, update the data source path to your local `/data` folder
3. Click Refresh

---

## Project Structure

```text
01_sales_analysis
│
├── data
│   ├── customers.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── products.csv
│   ├── stock.csv
│   └── sales_raw.csv
│
├── sql
│   └── sales_analysis_project.sql
│
├── excel
│   └── sales_analysis_portfolio_v1.xlsx
│
├── power_bi
│   └── sales_analysis_powerbi_v1.pbix
│
├── screenshots
│   ├── excel_dashboard.png
│   └── powerbi_dashboard.png
│
└── README.md
```

### Dashboards

![Excel Dashboard](screenshots/excel_dashboard.png)

![Power BI Dashboard](screenshots/powerbi_dashboard.png)

---

## What I Learned

- Table relationships and JOIN logic
- SQL aggregations and filtering
- Revenue calculation and cancelled order exclusion
- Excel pivot tables and dashboards
- Power Query for automated data preparation
- Power BI data modelling and DAX measures
- Formulating conclusions from data

---

## Next Project

Project 2 will be based on 1C trading logic using fully synthetic data.

Planned topic: order analysis, price checks, warehouse transfers, rejections and returns in a trading company.

Planned tools: SQL, Excel, Power Query, Power BI.

---

# Проект 1 — Анализ продаж и складских остатков

## Описание

Учебный аналитический проект по анализу продаж и складских остатков небольшого интернет-магазина.

Проект охватывает полную аналитическую цепочку:

**SQL → Excel → Power Query → Power BI**

Используются синтетические данные, имитирующие работу небольшого интернет-магазина: товары, клиенты, заказы, состав заказов и складские остатки.

---

## Цель

Собрать плоскую аналитическую таблицу из нескольких источников, рассчитать ключевые показатели и построить интерактивный дашборд.

Задачи:

- Объединить данные о товарах, клиентах, заказах, позициях заказов и остатках
- Рассчитать выручку по завершённым заказам
- Определить выручку по категориям и товарам
- Оценить динамику продаж по месяцам
- Выявить товар с минимальным остатком
- Построить отчёты в Excel и Power BI

---

## Исходные данные

| Файл | Описание |
|---|---|
| `products.csv` | Справочник товаров |
| `customers.csv` | Справочник клиентов |
| `orders.csv` | Заказы покупателей |
| `order_items.csv` | Состав заказов |
| `stock.csv` | Складские остатки |

**Связи между таблицами:**
- Один клиент → много заказов
- Один заказ → много товаров
- Один товар → много заказов
- Остатки хранятся отдельно по каждому товару

---

## Инструменты

| Инструмент | Назначение |
|---|---|
| SQLite / DBeaver | База данных, SQL-запросы, аналитическое представление |
| Excel | RAW-листы, формулы, сводные таблицы, дашборд |
| Power Query | Объединение таблиц, проверка типов, подготовка витрины |
| Power BI | Модель данных, DAX-меры, KPI-карточки, фильтры |

---

## Ключевые показатели

| Показатель | Значение |
|---|---|
| Общая выручка (завершённые заказы) | 30 700 ₽ |
| Количество завершённых заказов | 4 |
| Средний чек | 7 675 ₽ |
| Лидер по выручке | Hoodie — 10 500 ₽ |
| Товар с минимальным остатком | T-shirt — 0 шт. |

---

## Выводы

- **Clothes** — лидирующая категория по выручке
- **Hoodie** — лидирующий товар по выручке
- **T-shirt** имеет нулевой остаток и требует пополнения
- Отменённые заказы исключены из расчёта выручки
- Складские остатки представлены как текущие значения без истории движения

---

## Ограничения

Проект выполнен на синтетических данных. Не включены:

- Возвраты и причины отмен
- История движения складских остатков
- География клиентов
- Поставщики и перемещения между складами
- Себестоимость и прибыль

Эти ограничения планируется учесть во втором проекте.

---

##  Структура проекта

```text
01_sales_analysis
│
├── data
│   ├── customers.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── products.csv
│   ├── stock.csv
│   └── sales_raw.csv
│
├── sql
│   └── sales_analysis_project.sql
│
├── excel
│   └── sales_analysis_portfolio_v1.xlsx
│
├── power_bi
│   └── sales_analysis_powerbi_v1.pbix
│
├── screenshots
│   ├── excel_dashboard.png
│   └── powerbi_dashboard.png
│
└── README.md
```
---

### Дашборды

![Excel Dashboard](screenshots/excel_dashboard.png)

![Power BI Dashboard](screenshots/powerbi_dashboard.png)

## Как воспроизвести

**SQL:**
1. Открыть DBeaver (или любой SQLite-клиент)
2. Создать новую SQLite-базу
3. Импортировать все CSV из папки `/data` как таблицы (имена должны совпадать с именами файлов)
4. Запустить `/sql/sales_analysis_project.sql`

**Excel:**
1. Открыть `/excel/sales_analysis_portfolio_v1.xlsx`
2. Все формулы и сводные таблицы ссылаются на RAW-листы — дополнительная настройка не нужна

**Power BI:**
1. Открыть `/power_bi/sales_analysis_powerbi_v1.pbix`
2. При запросе обновить путь к источнику данных на локальную папку `/data`
3. Нажать Обновить

---

## Чему научил проект

- Связи между таблицами и логика JOIN
- SQL-агрегации и фильтрация
- Расчёт выручки и исключение отменённых заказов
- Сводные таблицы и дашборды в Excel
- Power Query для автоматической подготовки данных
- Моделирование данных и DAX-меры в Power BI
- Формулирование выводов по данным

---

## Следующий проект

Проект 2 будет построен на торговой логике 1С на полностью синтетических данных.

Тема: анализ заказов, сверка цен, складские перемещения, отказы и возвраты в торговой компании.

Инструменты: SQL, Excel, Power Query, Power BI.