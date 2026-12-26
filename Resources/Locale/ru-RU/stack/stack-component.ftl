### Интерфейс

# Показывается при подробном осмотре стопки
comp-stack-examine-detail-count = {$count ->
    [one] В стопке [color={$markupCountColor}]{$count}[/color] предмет.
    *[other] В стопке предметов: [color={$markupCountColor}]{$count}[/color].
}

# Состояние стопки
comp-stack-status = Количество: [color=white]{$count}[/color]

### Сообщения о взаимодействии

# При попытке добавить предмет в заполненную стопку
comp-stack-already-full = Стопка уже заполнена.

# Когда стопка становится полной
comp-stack-becomes-full = Стопка заполнена.

# Разделение стопки
comp-stack-split = Вы разделяете стопку.
comp-stack-split-halve = Разделить пополам
comp-stack-split-custom = Указать количество...
comp-stack-split-too-small = Стопка слишком мала для разделения.

# Перевод из space-station-14#32938
comp-stack-split-size = Максимум: {$size}

ui-custom-stack-split-title = Разделить стопку
ui-custom-stack-split-line-edit-placeholder = Количество
ui-custom-stack-split-apply = Разделить
# Конец переноса из ss14#32938
