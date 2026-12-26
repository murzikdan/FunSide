character-requirement-desc = Требования:

## Должность
character-job-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} занимать одну из следующих должностей: {$jobs}

character-department-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} состоять в одном из следующих отделов: {$departments}

character-antagonist-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} быть антагонистом

character-mindshield-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} иметь защиту разума

character-timer-department-insufficient = Вам требуется ещё [color=yellow]{TOSTRING($time, "0")}[/color] минут игрового времени в отделе [color={$departmentColor}]{$department}[/color].
character-timer-department-too-high = Вам требуется на [color=yellow]{TOSTRING($time, "0")}[/color] минут меньше игрового времени в отделе [color={$departmentColor}]{$department}[/color].

character-timer-overall-insufficient = Вам требуется ещё [color=yellow]{TOSTRING($time, "0")}[/color] минут игрового времени.
character-timer-overall-too-high = Вам требуется на [color=yellow]{TOSTRING($time, "0")}[/color] минут меньше игрового времени.

character-timer-role-insufficient = Вам требуется ещё [color=yellow]{TOSTRING($time, "0")}[/color] минут игры за [color={$departmentColor}]{$job}[/color].
character-timer-role-too-high = Вам требуется на [color=yellow]{TOSTRING($time, "0")}[/color] минут меньше игры за [color={$departmentColor}]{$job}[/color].

## Логика
character-logic-and-requirement-listprefix = {""}
    {$indent}[color=gray]&[/color]{" "}
character-logic-and-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} соответствовать [color=red]всем[/color] [color=gray]этим[/color] требованиям: {$options}

character-logic-or-requirement-listprefix = {""}
    {$indent}[color=white]O[/color]{" "}
character-logic-or-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} соответствовать [color=red]хотя бы одному[/color] из [color=white]этих[/color] требований: {$options}

character-logic-xor-requirement-listprefix = {""}
    {$indent}[color=white]X[/color]{" "}
character-logic-xor-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} соответствовать [color=red]только одному[/color] из [color=white]этих[/color] требований: {$options}

## Профиль
character-age-requirement-range = Вам должно быть{$inverted ->
    [true]{" "}не
    *[other]{""}
} от [color=yellow]{$min}[/color] до [color=yellow]{$max}[/color] лет.

character-age-requirement-minimum-only = Вам должно быть{$inverted ->
    [true]{" "}не
    *[other]{""}
} меньше [color=yellow]{$min}[/color] лет.

character-age-requirement-maximum-only = Вам должно быть{$inverted ->
    [true]{""}
    *[other]{" "}не
} больше [color=yellow]{$max}[/color] лет.

character-backpack-type-requirement = Вы должны {$inverted ->
    [true] не использовать
    *[other] использовать
} [color=brown]{$type}[/color] в качестве сумки.

character-clothing-preference-requirement = Вы должны {$inverted ->
    [true] не носить
    *[other] носить
} [color=white]{$type}[/color].

character-gender-requirement = Вы должны {$inverted ->
    [true] не использовать
    *[other] использовать
} местоимения [color=white]{$gender}[/color].

character-sex-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} иметь пол [color=white]{$sex ->
    [None] бесполый
    *[other] {$sex}
}[/color].
character-species-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} быть представителем вида {$species}.

character-height-requirement = Ваш рост должен быть{$inverted ->
    [true]{" "}не
    *[other]{""}
} {$min ->
    [-2147483648]{$max ->
        [2147483648]{""}
        *[other] меньше [color={$color}]{$max}[/color] см
    }
    *[other]{$max ->
        [2147483648] больше [color={$color}]{$min}[/color] см
        *[other] от [color={$color}]{$min}[/color] до [color={$color}]{$max}[/color] см
    }
}.

character-width-requirement = Ваша комплекция должна быть{$inverted ->
    [true]{" "}не
    *[other]{""}
} {$min ->
    [-2147483648]{$max ->
        [2147483648]{""}
        *[other] уже [color={$color}]{$max}[/color] см
    }
    *[other]{$max ->
        [2147483648] шире [color={$color}]{$min}[/color] см
        *[other] от [color={$color}]{$min}[/color] до [color={$color}]{$max}[/color] см
    }
}.

character-weight-requirement = Ваш вес должен быть{$inverted ->
    [true]{" "}не
    *[other]{""}
} {$min ->
    [-2147483648]{$max ->
        [2147483648]{""}
        *[other] меньше [color={$color}]{$max}[/color] кг
    }
    *[other]{$max ->
        [2147483648] больше [color={$color}]{$min}[/color] кг
        *[other] от [color={$color}]{$min}[/color] до [color={$color}]{$max}[/color] кг
    }
}.

character-trait-requirement = Вы должны {$inverted ->
    [true] не иметь
    *[other] иметь
} одну из следующих особенностей: {$traits}

character-loadout-requirement = Вы должны {$inverted ->
    [true] не иметь
    *[other] иметь
} один из следующих комплектов: {$loadouts}

character-item-group-requirement = Вы должны {$inverted ->
    [true] иметь не менее {$max}
    *[other] иметь не более {$max}
} предметов из группы [color=white]{$group}[/color].

## Белый список
character-whitelist-requirement = Вы должны{$inverted ->
    [true]{" "}не
    *[other]{""}
} находиться в белом списке.

## CVar
character-cvar-requirement =
    На сервере{$inverted ->
    [true]{" "}не
    *[other]{""}
} должно быть установлено значение [color={$color}]{$value}[/color] для параметра [color={$color}]{$cvar}[/color].
