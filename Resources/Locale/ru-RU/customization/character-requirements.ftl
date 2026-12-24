character-requirement-desc = Требования:

## Должность
character-job-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} занимать одну из должностей: {$jobs}

character-department-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} состоять в одном из отделов: {$departments}

character-antagonist-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} быть антагонистом

character-mindshield-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} иметь защиту разума

character-timer-department-insufficient = Вам требуется ещё [color=yellow]{TOSTRING($time, "0")}[/color] минут игрового времени в отделе [color={$departmentColor}]{$department}[/color]
character-timer-department-too-high = Вам нужно провести на [color=yellow]{TOSTRING($time, "0")}[/color] минут меньше в отделе [color={$departmentColor}]{$department}[/color]

character-timer-overall-insufficient = Вам требуется ещё [color=yellow]{TOSTRING($time, "0")}[/color] минут игрового времени
character-timer-overall-too-high = Вам нужно провести в игре на [color=yellow]{TOSTRING($time, "0")}[/color] минут меньше

character-timer-role-insufficient = Вам требуется ещё [color=yellow]{TOSTRING($time, "0")}[/color] минут на должности [color={$departmentColor}]{$job}[/color]
character-timer-role-too-high = Вам нужно провести на должности [color={$departmentColor}]{$job}[/color] на [color=yellow]{TOSTRING($time, "0")}[/color] минут меньше

## Логика
character-logic-and-requirement-listprefix = {""}
    {$indent}[color=gray]&[/color]{" "}
character-logic-and-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} соответствовать [color=red]всем[/color] условиям [color=gray]из списка[/color]: {$options}

character-logic-or-requirement-listprefix = {""}
    {$indent}[color=white]O[/color]{" "}
character-logic-or-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} соответствовать [color=red]хотя бы одному[/color] условию [color=white]из списка[/color]: {$options}

character-logic-xor-requirement-listprefix = {""}
    {$indent}[color=white]X[/color]{" "}
character-logic-xor-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} соответствовать [color=red]только одному[/color] условию [color=white]из списка[/color]: {$options}

## Профиль
character-age-requirement-range = Вам должно быть от [color=yellow]{$min}[/color] до [color=yellow]{$max}[/color] лет
character-age-requirement-minimum-only = Вам должно быть не менее [color=yellow]{$min}[/color] лет
character-age-requirement-maximum-only = Вам должно быть не более [color=yellow]{$max}[/color] лет

character-backpack-type-requirement = Вы должны {$inverted ->
    [true] не использовать
    *[other] использовать
} [color=brown]{$type}[/color] в качестве сумки

character-clothing-preference-requirement = Вы должны {$inverted ->
    [true] не носить
    *[other] носить
} [color=white]{$type}[/color]

character-gender-requirement = У вас должны {$inverted ->
    [true] отсутствовать
    *[other] быть
} местоимения [color=white]{$gender}[/color]

character-sex-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} иметь пол [color=white]{$sex ->
    [None] отсутствует
    *[other] {$sex}
}[/color]
character-species-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} быть представителем вида {$species}

character-height-requirement = Ваш рост должен быть {$min ->
    [-2147483648]{$max ->
        [2147483648]{""}
        *[other] меньше [color={$color}]{$max}[/color] см
    }
    *[other]{$max ->
        [2147483648] больше [color={$color}]{$min}[/color] см
        *[other] от [color={$color}]{$min}[/color] до [color={$color}]{$max}[/color] см
    }
}

character-width-requirement = Ваша ширина должна быть {$min ->
    [-2147483648]{$max ->
        [2147483648]{""}
        *[other] меньше [color={$color}]{$max}[/color] см
    }
    *[other]{$max ->
        [2147483648] больше [color={$color}]{$min}[/color] см
        *[other] от [color={$color}]{$min}[/color] до [color={$color}]{$max}[/color] см
    }
}

character-weight-requirement = Ваш вес должен быть {$min ->
    [-2147483648]{$max ->
        [2147483648]{""}
        *[other] меньше [color={$color}]{$max}[/color] кг
    }
    *[other]{$max ->
        [2147483648] больше [color={$color}]{$min}[/color] кг
        *[other] от [color={$color}]{$min}[/color] до [color={$color}]{$max}[/color] кг
    }
}

character-trait-requirement = Вы должны {$inverted ->
    [true] не иметь
    *[other] иметь
} одну из следующих черт: {$traits}

character-loadout-requirement = Вы должны {$inverted ->
    [true] не иметь
    *[other] иметь
} одну из следующих комплектов снаряжения: {$loadouts}

character-item-group-requirement = Вы должны {$inverted ->
    [true] иметь не менее {$max}
    *[other] иметь не более {$max}
} предметов из группы [color=white]{$group}[/color]

## Белый список
character-whitelist-requirement = Вы должны{$inverted ->
    [true] не
    *[other] {""}
} находиться в белом списке

## Переменная сервера
character-cvar-requirement =
    Сервер должен{$inverted ->
    [true] не
    *[other] {""}
} иметь параметр [color={$color}]{$cvar}[/color], установленный в [color={$color}]{$value}[/color].
