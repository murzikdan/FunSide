armor-plate-break = Ваша {$plateName} разбилась!
armor-plate-examine-with-plate = Установлена [color=yellow]{$plateName}[/color]. Прочность: [color={$durabilityColor}]{$percent}%[/color]
armor-plate-examine-with-plate-simple = Установлена [color=yellow]{$plateName}[/color].
armor-plate-examine-no-plate = Бронепластина не установлена.
armor-plate-examine-no-storage = Отсек для бронепластин отсутствует.

armor-plate-examinable-verb-text = Характеристики пластины
armor-plate-examinable-verb-message = Осмотреть защитные свойства и прочность.

armor-plate-attributes-examine = Эта бронепластина:
armor-plate-initial-durability = Рассчитана на [color=yellow]{ $durability }[/color] стандартных единиц урона.

armor-plate-speed-display =
    { $deltasign ->
        [-1] Увеличивает вашу скорость ({$gait}) на [color=yellow]{$speedPercent}%[/color].
         [0] Не влияет на вашу скорость.
         [1] Уменьшает вашу скорость ({$gait}) на [color=yellow]{$speedPercent}%[/color].
        *[other] Для этого значения скорости не должно быть такого знака!
    }

armor-plate-ratios-display =
    { $deltasign ->
        [-1] [color=cyan]Поглощает[/color] [color=yellow]{$ratioPercent}%[/color] урона типа [color=yellow]{$dmgType}[/color], получая [color=yellow]x{$multiplier}[/color] урона прочности.
         [0] Не подвержена воздействию {$dmgType}.
         [1] [color=fuchsia]Усиливает[/color] урон типа [color=yellow]{$dmgType}[/color] на [color=yellow]{$ratioPercent}%[/color], а дополнительный урон наносит [color=yellow]x{$multiplier}[/color] урона прочности.
        *[other] Для {$dmgType} не должно быть такого значения поглощения!
    }
armor-plate-stamina-value = Наносит урон выносливости в размере [color=yellow]{$multiplier}%[/color] от поглощённого урона.
