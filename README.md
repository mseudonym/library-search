# Поиск по библиотеке Центра

Классификационный поиск по 10 книгам из фонда центра. FastAPI + SQLite на бэкенде, HTML/JS без фреймворков — на фронтенде.

## Запуск локально

```
python3 -m venv venv
source venv/bin/activate          # Windows: venv\Scripts\activate
pip install -r requirements.txt
uvicorn backend.main:app --reload --port 8000
```

Открыть http://localhost:8000. База `library.db` создастся автоматически при первом запуске из `schema.sql` — отдельно ничего прогонять не нужно.