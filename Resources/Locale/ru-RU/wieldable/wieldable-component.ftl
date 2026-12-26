### Локализация двуручного использования предметов

wieldable-verb-text-wield = Взять двумя руками
wieldable-verb-text-unwield = Отпустить одну руку

wieldable-component-successful-wield = Вы берёте { THE($item) } двумя руками.
wieldable-component-failed-wield = Вы перестаёте держать { THE($item) } двумя руками.
wieldable-component-successful-wield-other = { THE($user) } берёт { THE($item) } двумя руками.
wieldable-component-failed-wield-other = { THE($user) } перестаёт держать { THE($item) } двумя руками.

wieldable-component-no-hands = У вас недостаточно рук!
wieldable-component-not-enough-free-hands = {$number ->
    [one] Чтобы держать { THE($item) } двумя руками, вам нужна свободная рука.
    *[other] Чтобы держать { THE($item) } двумя руками, вам нужно свободных рук: {$number}.
}
wieldable-component-not-in-hands = { CAPITALIZE(THE($item)) } не у вас в руках!

wieldable-component-requires = { CAPITALIZE(THE($item))} необходимо держать двумя руками!

gunwieldbonus-component-examine = При удержании двумя руками это оружие становится точнее.

gunrequireswield-component-examine = Из этого оружия можно стрелять, только держа его двумя руками.
