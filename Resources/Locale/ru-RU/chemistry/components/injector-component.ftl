## Интерфейс

injector-draw-text = Набрать
injector-inject-text = Ввести
injector-spent-text = Пусто
injector-invalid-injector-toggle-mode = Недопустимо
injector-volume-label = Объём: [color=white]{$currentVolume}/{$totalVolume}[/color]
    Режим: [color=white]{$modeString}[/color] ([color=white]{$transferVolume} ед.[/color])

onetime-injector-simple-volume-label = Объём: [color=white]{$currentVolume}[/color]
    Режим: [color=white]{$modeString}[/color]

## Сущность

injector-component-drawing-text = Набор реагента
injector-component-injecting-text = Введение реагента
injector-component-injecting-locked-text = Заблокировано для введения
injector-component-cannot-transfer-message = Вы не можете перенести реагент в {$target}!
injector-component-cannot-draw-message = Вы не можете набрать реагент из {$target}!
injector-component-cannot-inject-message = Вы не можете ввести реагент в {$target}!
injector-component-inject-success-message = Вы вводите {$amount} ед. в {$target}!
injector-component-transfer-success-message = Вы переносите {$amount} ед. в {$target}.
injector-component-draw-success-message = Вы набираете {$amount} ед. из {$target}.
injector-component-target-already-full-message = {$target} уже заполнен!
injector-component-target-is-empty-message = {$target} пуст!
injector-component-cannot-toggle-draw-message = Недостаточно места для набора!
injector-component-cannot-toggle-inject-message = Нечего вводить!

## Сообщения задержки при введении мобам

injector-component-drawing-user = Вы начинаете набирать реагент иглой.
injector-component-injecting-user = Вы начинаете вводить реагент иглой.
injector-component-drawing-target = {CAPITALIZE(THE($user))} пытается набрать у вас реагент иглой!
injector-component-injecting-target = {CAPITALIZE(THE($user))} пытается ввести вам иглу!
injector-component-deny-chitinid = Экзоскелет {CAPITALIZE(THE($target))} слишком толстый, чтобы игла могла его проколоть.
