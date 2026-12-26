### Сообщения о взаимодействии

# Отображается, когда игрок пытается заменить лампу, но ламп больше не осталось
comp-light-replacer-missing-light = В {$light-replacer} больше нет ламп.

# Отображается, когда игрок вставляет лампу в устройство для замены ламп
comp-light-replacer-insert-light = Вы вставляете {$bulb} в {THE($light-replacer)}.

# Отображается, когда игрок пытается вставить в устройство разбитую лампу
comp-light-replacer-insert-broken-light = Нельзя вставлять разбитые лампы!

# Отображается, когда игрок пополняет запас ламп из коробки
comp-light-replacer-refill-from-storage = Вы пополняете запас {$light-replacer}.

### Осмотр

comp-light-replacer-no-lights = Пусто.
comp-light-replacer-has-lights = Внутри находится:
comp-light-replacer-light-listing = {$amount ->
    [one] [color=yellow]{$amount}[/color] [color=gray]{$name}[/color]
    *[other] [color=yellow]{$amount}[/color] [color=gray]{$name}[/color]
}
