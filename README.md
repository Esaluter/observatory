# NASA Observatory

Публичный сайт: [NASA Observatory](https://esaluter.github.io/observatory/).

## Обновление данных и публикация (Windows)

1. Запустите `start_collector.bat` в NASA Collector. Скачайте обновления через пункт `[1]`, затем в пункте `[3]` проверьте целевой путь `observatory/public/data` и подтвердите перенос словом `ПЕРЕНЕСТИ`. Запишите идентификатор релиза и число записей из отчёта.
2. В каталоге Observatory выполните `.\build_observatory.bat`. Скрипт соберёт `dist`, сверит его manifest с `public/data/manifest.json` и проверит SHA-256 файлов активного релиза.
3. Добавьте в коммит обновлённые файлы `public/data` и отправьте коммит в `main`. Каталог `dist` исключён из Git. Push в `main` сохраняет новый релиз в репозитории.
4. Выполните `npm.cmd run publish:gh-pages`, чтобы отправить проверенный `dist` в ветку `gh-pages`. Если нужно заново собрать и сразу опубликовать сайт, выполните `.\build_observatory.bat --publish`.
5. Дождитесь окончания развёртывания GitHub Pages и проверьте, что [публичный manifest](https://esaluter.github.io/observatory/data/manifest.json) содержит ожидаемые `releaseId` и `records`. Откройте обновлённые разделы сайта и проверьте последние даты.

В GitHub → Settings → Pages источником служит ветка `gh-pages`, папка `/ (root)`. Храните предыдущие релизы в `public/data/releases`.
