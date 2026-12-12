# NORDLY — Home & Lifestyle Store

Интернет-магазин товаров для дома и повседневного комфорта на **OpenCart 4.1.0.4** в эстетике скандинавского минимализма и Japandi.

Интерфейс полностью локализован на русский язык, цены отображаются в тенге (`KZT`, `₸`), а вся визуальная часть и логика витрины оформлены в виде отдельного расширения без изменения файлов ядра OpenCart.

## Скриншоты

### Главная страница (Desktop, 1366×768)
![Главная страница NORDLY](docs/screenshots/home.png)

### Страница категории и фильтры
![Каталог и фильтры NORDLY](docs/screenshots/catalog.png)

### Карточка товара и характеристики
![Карточка товара NORDLY](docs/screenshots/product.png)

### Мобильная версия (360×800)
![Мобильная версия NORDLY](docs/screenshots/mobile.png)

## Возможности проекта

- **Фирменный стиль NORDLY:** цветовая палитра `#F7F5F0` / `#E8E0D5` / `#B7A58E` / `#55564B` / `#292A27`, типографика `Cormorant Garamond` + `Manrope`, адаптивная вёрстка для десктопа, планшетов и смартфонов.
- **Каталог и навигация:**
  - 5 категорий (`Декор`, `Кухня`, `Текстиль`, `Освещение`, `Хранение и организация`),
  - 32 товара с уникальными артикулами (`SKU`), галереей, акционными ценами и структурированными характеристиками (`Материал`, `Цвет`, `Размер / габариты`, `Назначение`),
  - общий каталог `/katalog` с фильтрацией по материалу, цвету и ценовому диапазону, а также сортировкой и пагинацией.
- **Покупка и оформление заказа:** поиск по каталогу, избранное, корзина с контролем доступного остатка на складе, гостевое и клиентское оформление заказа с валидацией полей.
- **Доставка и оплата:** `Самовывоз` (`0 ₸`), `Курьерская доставка` (`1 500 ₸`), `Оплата при получении` и `Оплата по счёту / переводом`.
- **Почтовый журнал:** исходящие уведомления по заказам фиксируются в `storage/logs/mail.log`.
- **Чистая архитектура:** кастомизация вынесена в модуль/тему `src/extension/nordly/`, ядро OpenCart 4.1.0.4 не модифицировано.

## Стек технологий

- **CMS:** OpenCart `4.1.0.4`
- **Веб-сервер / PHP:** Apache `2.4` + PHP `8.3` (`mysqli`, `pdo_mysql`, `gd`, `zip`, `mbstring`, `intl`, `opcache`)
- **СУБД:** MariaDB `11.4`
- **Контейнеризация:** Docker / Docker Compose
- **Локализация:** `ocn_language_russian` (`4.1.0.4.RE11`)

## Структура проекта

```text
.
├── docker/
│   ├── init.sql                     # Инициализационный дамп БД (без паролей и заказов)
│   └── opencart.ini                 # Настройки PHP (часовой пояс Asia/Almaty, лимиты загрузки)
├── docs/screenshots/                # Скриншоты витрины
├── scripts/
│   ├── create_admin.php             # Создание/обновление учётной записи администратора
│   ├── fetch_nordly_images.php      # Скрипт подготовки изображений каталога
│   └── seed_nordly.php              # Скрипт наполнения каталога и настроек магазина
├── src/
│   ├── config.example.php           # Шаблон конфига витрины
│   ├── nordly-admin/
│   │   └── config.example.php       # Шаблон конфига панели администратора
│   ├── extension/
│   │   ├── nordly/                  # Тема оформления, контроллеры и события NORDLY
│   │   └── ocn_language_russian/    # Пакет русского языка
│   └── ...                          # Файлы OpenCart 4.1.0.4
├── storage/                         # Внешний storage вне веб-корня (/var/www/storage)
├── Dockerfile
├── docker-compose.yml
└── README.md
```

## Локальный запуск

Требуются установленные **Git** и **Docker** (с поддержкой `docker compose`).

### 1. Клонирование репозитория

```bash
git clone https://github.com/excorpchain/nordly-opencart.git
cd nordly-opencart
```

### 2. Создание конфигурационных файлов

**Windows PowerShell:**
```powershell
Copy-Item src/config.example.php src/config.php
Copy-Item src/nordly-admin/config.example.php src/nordly-admin/config.php
```

**Linux / macOS:**
```bash
cp src/config.example.php src/config.php
cp src/nordly-admin/config.example.php src/nordly-admin/config.php
```

### 3. Сборка и запуск контейнеров

При первом запуске MariaDB автоматически импортирует `docker/init.sql` (структуру БД, настройки магазина, категории, фильтры и каталог из 32 товаров):

```bash
docker compose up -d --build
```

Дождитесь статуса `healthy` для `opencart_db`:

```bash
docker compose ps
```

### 4. Создание администратора

Инициализационный дамп не содержит учётных записей администраторов и тестовых заказов. Создайте администратора командой:

```bash
docker compose cp scripts/create_admin.php web:/tmp/create_admin.php
docker compose exec -T web php /tmp/create_admin.php admin_user "StrongPass123" admin@nordly.local
```

### 5. Открытие в браузере

- **Витрина:** http://localhost:8080/
- **Каталог:** http://localhost:8080/katalog
- **Панель администратора:** http://localhost:8080/nordly-admin/

## Полезные команды

```bash
# Остановка контейнеров
docker compose down

# Повторный запуск
docker compose up -d

# Резервная копия базы данных
docker compose exec -T db mariadb-dump -uopencart -popencart opencart > backup.sql

# Восстановление базы данных
docker compose exec -T db mariadb -uopencart -popencart opencart < backup.sql

# Повторное наполнение каталога (сбросит товары и категории к исходному состоянию)
docker compose cp scripts/seed_nordly.php web:/tmp/seed_nordly.php
docker compose exec -T web php /tmp/seed_nordly.php
```
