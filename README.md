# Coffee House — тема для Omarchy

Светлая «кофейная» тема: кремовый фон, тёмно-зелёный текст, терракотовый акцент и шалфейные приглушённые тона.
<img width="1920" height="1080" alt="screenshot-2026-12-27_18-24-30-folio" src="https://github.com/user-attachments/assets/b6f38947-d293-4200-b329-33a28ebf0eae" />

## Установка

### Вариант 1 — штатной командой Omarchy (из git-репозитория)

Опубликуй папку как git-репозиторий, например `omarchy-coffee-house-theme`, и человек ставит тему одной командой:

```bash
omarchy theme install https://github.com/aleksandrgrizzly/omarchy-coffee-house-theme.git
```

Команда сама склонирует тему в `~/.config/omarchy/themes/coffee-house` и сразу применит её. Omarchy отрезает у имени репозитория префикс `omarchy-` и суффикс `-theme`, поэтому репозиторий должен называться `omarchy-coffee-house-theme` (или `coffee-house`, или `coffee-house-theme`) — тогда тема получит имя `coffee-house`.

### Вариант 2 — скриптом из этой папки

Если папка уже скопирована или скачана (zip-архивом, `git clone`):

```bash
cd coffee-house
./install.sh
```

Скрипт скопирует `colors.toml` и `backgrounds/` в `~/.config/omarchy/themes/coffee-house` и применит тему. Флаг `--no-apply` — только установить, не переключать.

### Вариант 3 — вручную

```bash
cp -r coffee-house ~/.config/omarchy/themes/
omarchy theme set "Coffee House"
```

Нужен установленный Omarchy; внешних зависимостей у темы нет.

## Что в теме

- `colors.toml` — палитра в формате Omarchy:

| Роль | Цвет |
| --- | --- |
| Фон (`background`) | `#F7F1E4` кремовый |
| Текст (`foreground`) | `#263022` тёмно-зелёный |
| Акцент (`accent`) | `#BC622A` терракота |
| Выделение (`selection`) | `#C8CCBA` шалфей |
| Приглушённый (`muted`) | `#7E8F7A` шалфей тёмный |
| Слои фона | `#EFE8DA`, `#E4DBC9`, `#EBE8DC` |

- `backgrounds/` — четыре обоя 16:10/16:9, минимум 1920×1080:
  1. `1-cream-morning-coffee.jpg` — чашка на кремовом фоне
  2. `2-coffee-on-linen.jpg` — чашка с зёрнами на льняной скатерти
  3. `3-latte-garden.jpg` — латте-сетка сверху с чашкой матчи
  4. `4-warm-cappuccino.jpg` — тёплый капучино крупным планом

## Благодарности

Обои взяты с [Wallhaven](https://wallhaven.cc):

- https://wallhaven.cc/w/qdkrxq
- https://wallhaven.cc/w/eyeewr
- https://wallhaven.cc/w/eodpkr
- https://wallhaven.cc/w/4gmz5e
