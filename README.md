# 18xx.games

## Клубный форк

Эта ветка собирает полный каталог движка для игры по приглашениям. При создании партии доступны также прототипы, их стадия разработки указана в списке. Подробности об исходном проекте и правах на игровые названия приведены ниже.

Для сборки клубного образа передайте `--build-arg SOURCE_REVISION="$(git rev-parse HEAD)"` при вызове `docker build` или `podman build`. Для запуска нужны PostgreSQL, Redis и переменные `DATABASE_URL`, `REDIS_URL`, `PLAYTEST_INVITE` (случайная строка от 24 символов). Перед первым запуском выполните `bundle exec rake prod_up`. Веб-сервис и очередь запускаются командами `bundle exec unicorn -c config/unicorn.rb` и `bundle exec ruby queue.rb`.

## About

[18xx.games](https://18xx.games) is a free, open-source website for playing [18xx](https://boardgamegeek.com/boardgamefamily/19/series-18xx) games. All titles are published on 18xx.Games with permission from their respective designers and/or publishers. If you intend to use any title for your own use or on a different website, please contact the applicable designer and/or publisher for any necessary permissions.

## Contributors

Special thanks to all the [contributors](https://github.com/tobymao/18xx/graphs/contributors) who help make this project what it is!

## Development

Please submit [issues](https://github.com/tobymao/18xx/issues) and [pull requests](https://github.com/tobymao/18xx/pulls). Most discussion about development happens on the [18xx Slack](https://18xxgames.slack.com/join/shared_invite/zt-2evbzlz86-fSip9Zr9W~OSQW_EbP4DGw#/shared-invite/email) in the #18xxgames and #18xxgamesdev channels.  If you would like to add your game to the site, please contact us on Slack. For more information, see [`DEVELOPMENT.md`](DEVELOPMENT.md).
