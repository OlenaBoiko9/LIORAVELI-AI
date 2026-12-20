# LIORAVELI AI

AI & Automation Studio — студія штучного інтелекту та автоматизації.

## Опис проєкту

Інтелектуальний Telegram-асистент для консультування клієнтів щодо послуг компанії, штучного інтелекту та автоматизації бізнес-процесів.

Асистент використовує RAG-архітектуру, постійну корпоративну базу знань та інтегровану CRM для автоматизованої обробки заявок.

## Технологічний стек

- n8n — платформа автоматизації.
- Google Gemini 3.5 Flash-Lite — мовна модель.
- Google Gemini Embeddings — векторизація тексту.
- Qdrant — векторна база даних.
- Airtable — CRM-база.
- Airtable REST API — інтеграція з CRM.
- Google Docs API — джерело корпоративних знань.
- Telegram Bot API — інтеграція з Telegram.
- Docker Desktop — контейнеризація.
- WSL 2 — середовище Linux у Windows.
- SQLite — база даних n8n.
- ngrok — HTTPS-тунелювання.
- Node.js — середовище виконання.
- PowerShell — автоматизація запуску.
- Git та GitHub — контроль версій.

## Архітектура системи

### Завантаження бази знань

Google Docs → n8n → Data Loader → Gemini Embeddings → Qdrant.

### Обробка запитів

Telegram → ngrok → n8n → AI Agent → відповідь у Telegram.

AI Agent використовує:

- Google Gemini Chat Model.
- Simple Memory.
- Qdrant Vector Store.
- Google Gemini Embeddings.
- Airtable CRM Tools.
- Системний промпт.

### Обробка заявок

Telegram → AI Agent → визначення потреб клієнта → отримання згоди → перевірка CRM → створення заявки → підтвердження у Telegram.

## Функціональні можливості

- Автоматична обробка повідомлень.
- Генерація відповідей українською мовою.
- Контекстна пам'ять діалогу.
- Семантичний пошук.
- RAG — генерація відповідей на основі бази знань.
- Постійне зберігання векторних даних.
- Інтеграція з Google Docs.
- Форматування повідомлень для Telegram.
- Інтеграція через HTTPS Webhook.
- Автоматизований запуск n8n.
- Інтеграція з Airtable CRM.
- Автоматична реєстрація потенційних клієнтів.
- Визначення потреб клієнта за допомогою AI.
- Перевірка повторних заявок за Telegram ID.
- Обробка технічних помилок.
- Обробка текстових повідомлень та підписів до вкладень.

## Конфігурація Qdrant

- Контейнер: lioraveli-qdrant.
- Docker Volume: lioraveli-qdrant-data.
- Колекція: lioraveli_knowledge_base.
- URL: http://127.0.0.1:6333.
- Розмірність векторів: 3072.
- Метрика подібності: Cosine.
- Політика перезапуску: unless-stopped.

Дані Qdrant зберігаються після перезапуску контейнера та n8n.

Simple Memory використовується для контексту діалогу і не є постійною базою знань.

## Конфігурація Airtable CRM

- База: LIORAVELI AI — CRM.
- Таблиця: Leads.
- Авторизація: Personal Access Token (PAT).

### Структура CRM

| Поле | Тип даних |
|---|---|
| Name | Single line text |
| Notes | Long text |
| Status | Single select |
| Telegram ID | Single line text |
| Telegram Username | Single line text |
| Service | Single line text |
| Created At | Created time |

### Статуси клієнтів

- New.
- In Progress.
- Qualified.
- Won.
- Lost.

### Airtable Tools

**Create Lead in CRM** — створення запису про потенційного клієнта після отримання його згоди.

**Check Existing Lead** — пошук наявного запису за Telegram ID.

Перед створенням заявки AI Agent перевіряє наявність клієнта в CRM.

Поточна реалізація передбачає один запис на Telegram ID. Перевірка дублікатів реалізована на рівні логіки AI Agent, а не обмеження унікальності бази даних.

### Необхідні дозволи Airtable API

- data.records:read
- data.records:write
- schema.bases:read

Доступ токена обмежується відповідною CRM-базою.

## Workflows

### Актуальна версія — Qdrant + Airtable CRM

- workflows/rag-ingestion-qdrant.template.json
- workflows/telegram-assistant-qdrant.template.json

### Попередні версії

- workflows/telegram-assistant.json
- workflows/rag-ingestion.template.json
- workflows/telegram-assistant-rag.template.json

Попередня RAG-версія використовує Simple Vector Store без постійного зберігання векторів.

## Встановлення та запуск

1. Встановити Node.js, n8n та ngrok.
2. Встановити WSL 2 та Docker Desktop.
3. Створити Docker Volume і контейнер Qdrant.
4. Створити колекцію Qdrant.
5. Налаштувати start.ps1 на основі start.example.ps1.
6. Запустити n8n та ngrok.
7. Імпортувати актуальні Qdrant Workflows.
8. Налаштувати Telegram, Gemini, Google Docs, Qdrant та Airtable Credentials.
9. Вказати ідентифікатор Google Docs.
10. Виконати початкове завантаження бази знань.
11. Створити CRM-базу та таблицю Leads в Airtable.
12. Створити Airtable Personal Access Token.
13. Підключити Airtable Credentials до обох CRM Tools.
14. Вибрати власну CRM-базу та таблицю Leads у налаштуваннях вузлів.
15. Протестувати та опублікувати Telegram Assistant.

## Безпека

- API-ключі та токени не публікуються.
- JSON-шаблони очищені від посилань на Credentials.
- Ідентифікатори Airtable Base та Table вилучено з публічного шаблону.
- Виконано автоматичні перевірки на поширені формати секретних даних.
- Приватні резервні копії виключено через .gitignore.
- Локальну конфігурацію відокремлено від шаблонів.
- Qdrant доступний через локальний мережевий інтерфейс.
- Отримані з бази знань документи використовуються як джерела інформації, а не системні інструкції.
- Реєстрація заявок передбачає отримання згоди клієнта.
- Telegram ID отримується безпосередньо з Telegram Trigger, а не генерується мовною моделлю.

## Тестування

- Telegram-інтеграція — успішно.
- Завантаження документів — успішно.
- Векторизація — успішно.
- Семантичний пошук — успішно.
- Збереження бази знань після перезапуску — успішно.
- Генерація відповідей через Gemini 3.5 Flash-Lite — успішно.
- Створення заявки в Airtable CRM — успішно.
- Перевірка повторної заявки — успішно.

## Статус проєкту

Функціональний MVP із постійною RAG-базою знань та інтегрованою Airtable CRM.

Локальне середовище розробки.

GitHub містить шаблони workflows, а не резервні копії даних Qdrant, CRM або секретні ключі доступу.

## Подальший розвиток

- Інтеграція Google Calendar.
- Інтеграція Gmail.
- Інтеграція Google Sheets.
- Автоматизація запису клієнтів на консультації.
- Оновлення наявних записів CRM.
- Посилений захист від дублікатів на рівні workflow.
- Постійна пам'ять діалогів.
- Мультиагентна архітектура.
- Резервне копіювання Qdrant.
- Моніторинг та розширена обробка помилок.
- Хмарне розгортання.
