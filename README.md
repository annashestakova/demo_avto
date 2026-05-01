# TowTruck24 — Демо-шаблон сайта эвакуатора

Готовый шаблон лендинга для бизнеса (эвакуатор / СТО / автосервис) с AI-чатом.

## Быстрый старт

```bash
# 1. Распаковать
tar -xzf tow-truck-demo-src.tar.gz
cd tow-truck-demo

# 2. Установить зависимости
npm install

# 3. Запустить локально
npm run dev
```

## Деплой на Vercel

### Способ 1 — Через GitHub (рекомендуется)
1. Создай репозиторий на GitHub
2. Залей код:
```bash
git init
git add .
git commit -m "initial commit"
git remote add origin https://github.com/ТВОЙ_ЮЗЕРНЕЙМ/towtruck24-demo.git
git push -u origin main
```
3. Зайди на [vercel.com](https://vercel.com) → New Project → Import Git Repository
4. Vercel автоматически определит Vite и задеплоит

### Способ 2 — Через Vercel CLI
```bash
npm i -g vercel
vercel login
vercel --prod
```

### Способ 3 — Drag & Drop
1. `npm run build`
2. Зайди на [vercel.com](https://vercel.com) → New Project
3. Перетащи папку `dist/` в браузер

## Структура

```
src/
├── main.tsx           # Точка входа
├── App.tsx            # Роутер (/ и 404)
├── index.css          # Глобальные стили
├── components/
│   ├── AIChatBot.tsx  # AI-чат виджет
│   └── Section.tsx    # Анимированная секция
└── pages/
    ├── HomePage.tsx    # Главная (лендинг)
    └── NotFoundPage.tsx # 404 с дракончиком
```

## Кастомизация под клиента

- **Тексты и цены** → `src/pages/HomePage.tsx` (массивы `services`, `reviews`, `faqData`)
- **Цвета** → объект `C` в начале `HomePage.tsx`
- **Телефон** → поиск `+375 29 000-00-00` → замена
- **AI-чат ответы** → `src/components/AIChatBot.tsx` → функция `respond()`
- **Тематика** → меняешь иконки, тексты, название → новый шаблон

## Стек

React 18 + Vite + TypeScript + Framer Motion + React Router 6
