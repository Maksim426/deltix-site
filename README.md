# Deltix — сайт-заглушка

Статический сайт проекта Deltix: тёмная тема, кнопки-заглушки загрузок для Windows, Linux, Termux и APK.

- Сайт: https://maksim426.github.io/deltix-site/
- Репозиторий: https://github.com/Maksim426/deltix-site
- Хостинг: GitHub Pages (бесплатно, HTTPS, авто-деплой через GitHub Actions)

## Структура

```
deltix-site/
├── index.html                  # главная страница (тексты и ссылки редактируются здесь)
├── style.css                   # оформление
├── .nojekyll                   # отключить обработку Jekyll
├── deploy.sh                   # обновление сайта одной командой
└── .github/workflows/pages.yml # авто-деплой на GitHub Pages при push в main
```

## Как обновить сайт

Отредактируй `index.html` / `style.css`, затем:

```bash
cd "/home/maksim/Documents/Default Project/deltix-site"
./deploy.sh "обновил контент"
```

Или без скрипта:

```bash
git add -A && git commit -m "update" && git push origin main
```

После push GitHub Actions сам пересоберёт и опубликует сайт (~30–60 секунд).

## Как вставить ссылки на скачивание

Сейчас кнопки — заглушки с `href="#download"` и `aria-disabled="true"`.
Замени в `index.html` у нужной кнопки:

```html
<a class="btn btn-download" href="#" data-platform="windows" aria-disabled="true">Скоро</a>
```

на:

```html
<a class="btn btn-download" href="https://github.com/Maksim426/deltix-site/releases/latest/download/Deltix-Setup.exe" data-platform="windows">Скачать</a>
```

(убрать `aria-disabled`, поменять текст и `href`).

## Тяжёлые файлы (релизы)

Сам сайт лёгкий, а бинарники лучше хранить в **GitHub Releases**, а не в репозитории:

1. Создай релиз: `gh release create v0.1.0 ./Deltix-Setup.exe ./Deltix-linux.tar.gz -t "Deltix v0.1.0" -n "Первый релиз"`
2. Постоянные ссылки вида:
   `https://github.com/Maksim426/deltix-site/releases/latest/download/<имя-файла>`
3. Лимит GitHub: до 2 ГБ на один файл релиза (рекомендуется меньше).

Альтернатива для больших объёмов — **Cloudflare R2** (бесплатно 10 ГБ хранения, без платы за исходящий трафик). Публичный доступ через custom domain, ссылки вида `https://files.твойдомен.ru/Deltix-Setup.exe`. Аккаунт Cloudflare не подключён, поэтому сейчас не настроено.

## Свой домен

### Вариант A. GitHub Pages

1. Репозиторий → **Settings → Pages → Custom domain** → впиши домен (например `deltix.example.com` или `deltix.example.ru`) → **Save**.
2. У регистратора / в DNS:

   **Поддомен** (`deltix.example.ru`, `www.example.ru`):
   ```
   CNAME  deltix  Maksim426.github.io
   ```

   **Корневой домен** (`example.ru`):
   ```
   A     @  185.199.108.153
   A     @  185.199.109.153
   A     @  185.199.110.153
   A     @  185.199.111.153
   AAAA  @  2606:50c0:8000::153
   AAAA  @  2606:50c0:8001::153
   AAAA  @  2606:50c0:8002::153
   AAAA  @  2606:50c0:8003::153
   ```

   Если домен в Cloudflare DNS — на первом этапе включи «DNS only» (серое облако), чтобы GitHub выпустил сертификат.
3. Дождись проверки DNS в Settings → Pages, затем включи **Enforce HTTPS**.
4. При желании добавь `www` → apex редирект через Cloudflare Redirect Rules.

### Вариант B. Cloudflare Pages (если позже захочешь)

1. `npx wrangler login`
2. `npx wrangler pages deploy . --project-name=deltix-site`
3. Cloudflare Dashboard → **Workers & Pages → deltix-site → Custom domains → Set up a domain**.
4. Деплой из Git: Connect to Git → репозиторий `deltix-site`, build command пустой, output directory `/`.

Бесплатный тариф Cloudflare Pages: 500 сборок/мес, неограниченный трафик и запросы для статики.

## Локальный просмотр

```bash
cd "/home/maksim/Documents/Default Project/deltix-site"
python3 -m http.server 8080
# открыть http://localhost:8080
```
