# E-commerce Funnel | Воронка конверсии

Учебный проект на 60 синтетических сессиях. Задача — понять, на каких этапах теряются покупатели.

![Funnel](preview.svg)

| Этап | Сессии |
|---|---:|
| Посещение | 60 |
| Просмотр товара | 49 |
| Корзина | 27 |
| Покупка | 17 |

Итоговая конверсия: **28.3%**. Organic: 30%, Paid: 15%, Referral: 40%.

**Вывод:** исследовать потери между просмотром и корзиной. Не утверждать причинность и ROI: нет данных о расходах, выборка мала.

**Файлы:** data.csv (сессия × флаги), analysis.sql, analysis.ipynb (2 графика), preview.svg.

На интервью: объяснить знаменатели, отличие сессии от пользователя и последовательность этапов. В реальном проекте нужны события с timestamp. Подготовлено с помощью ИИ для самостоятельной практики.


## Reviewer guide / Как проверить проект

**English overview:** E-commerce BI demo: a sequential session-level purchase funnel with channel conversion and step conversion. Synthetic data, not an attribution or ROI model.

**Grain:** One row per unique session_id; sequential binary stage flags.

1. Open `analysis.ipynb` from the repository folder. Each meaningful Python step is commented in English.
2. Run the dependency installation and all notebook cells in order (Python 3 with Jupyter):
   ```bash
   python -m pip install -r requirements.txt
   jupyter notebook analysis.ipynb
   ```
3. The assertions reject inconsistent input and verify the baseline KPI counts. Executing `analysis.sql` inside the notebook returns the SQL summary.
4. Compare the charts and interpretation with the synthetic CSV.

**Data dictionary / Поля источника `data.csv`**

| Field | Meaning |
|---|---|
| session_id | Unique session identifier |
| channel | Acquisition channel |
| visited | Visit flag |
| viewed_product | Viewed a product flag |
| added_to_cart | Added to cart flag |
| purchased | Purchase flag |

**Business interpretation:** Investigate the view-to-cart drop. Channel-level rates are descriptive; the fixture has no spend, revenue or event timestamps.

The CSV and notebook are machine-readable; comments are inside code cells and SQL rather than embedded in raw data. The original computations have not been changed. The project is an AI-assisted educational example, not a commercial result.
