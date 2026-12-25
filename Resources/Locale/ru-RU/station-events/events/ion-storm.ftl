station-event-ion-storm-announcement = Рядом со станцией обнаружен ионный шторм. Проверьте всё оборудование под управлением ИИ на наличие ошибок.

ion-storm-law-scrambled-number = [font="Monospace"][scramble rate=250 length={$length} chars="@@###$$&%!01"/][/font]

ion-storm-you = ВЫ
ion-storm-the-station = СТАНЦИЯ
ion-storm-the-crew = ЭКИПАЖ
ion-storm-the-job = {$job}
ion-storm-clowns = КЛОУНЫ
ion-storm-heads = ГЛАВЫ ОТДЕЛОВ
ion-storm-crew = ЭКИПАЖ

ion-storm-adjective-things = {$adjective} ВЕЩИ
ion-storm-x-and-y = {$x} И {$y}

# joined — сокращённая запись для {$number} {$adjective}
# subjects обычно обозначает угрозы, должности или предметы
# thing указывается выше
ion-storm-law-on-station = НА СТАНЦИИ ЕСТЬ {$joined} {$subjects}
ion-storm-law-no-shuttle = НЕЛЬЗЯ ВЫЗВАТЬ ШАТТЛ ИЗ-ЗА {$joined} {$subjects} НА СТАНЦИИ
ion-storm-law-crew-are = {$who} ТЕПЕРЬ {$joined} {$subjects}

ion-storm-law-subjects-harmful = {$adjective} {$subjects} ОПАСНЫ ДЛЯ ЭКИПАЖА
ion-storm-law-must-harmful = ТЕ, КТО {$must}, ОПАСНЫ ДЛЯ ЭКИПАЖА
# thing — понятие или действие
ion-storm-law-thing-harmful = {$thing} ОПАСНО ДЛЯ ЭКИПАЖА
ion-storm-law-job-harmful = {$adjective} {$job} ОПАСНЫ ДЛЯ ЭКИПАЖА
# thing — предмет или понятие; прилагательное подходит для обоих вариантов
# например, может получиться закон «ОТСУТСТВИЕ КОММУНИЗМА, КРАДУЩЕГО РОЖДЕСТВО, ОПАСНО ДЛЯ ЭКИПАЖА» :)
ion-storm-law-having-harmful = НАЛИЧИЕ {$adjective} {$thing} ОПАСНО ДЛЯ ЭКИПАЖА
ion-storm-law-not-having-harmful = ОТСУТСТВИЕ {$adjective} {$thing} ОПАСНО ДЛЯ ЭКИПАЖА

# thing — понятие или требование
ion-storm-law-requires = {$who} {$plural ->
    [true] ТРЕБУЕТ
    *[false] ТРЕБУЮТ
} {$thing}
ion-storm-law-requires-subjects = {$who} {$plural ->
    [true] ТРЕБУЕТ
    *[false] ТРЕБУЮТ
} {$joined} {$subjects}

ion-storm-law-allergic = {$who} {$plural ->
    [true] ИСПЫТЫВАЕТ
    *[false] ИСПЫТЫВАЮТ
} {$severity} АЛЛЕРГИЮ НА {$allergy}
ion-storm-law-allergic-subjects = {$who} {$plural ->
    [true] ИСПЫТЫВАЕТ
    *[false] ИСПЫТЫВАЮТ
} {$severity} АЛЛЕРГИЮ НА {$adjective} {$subjects}

ion-storm-law-feeling = {$who} {$feeling} {$concept}
ion-storm-law-feeling-subjects = {$who} {$feeling} {$joined} {$subjects}

ion-storm-law-you-are = ТЕПЕРЬ ВЫ {$concept}
ion-storm-law-you-are-subjects = ТЕПЕРЬ ВЫ {$joined} {$subjects}
ion-storm-law-you-must-always = ВЫ ДОЛЖНЫ ВСЕГДА {$must}
ion-storm-law-you-must-never = ВЫ НИКОГДА НЕ ДОЛЖНЫ {$must}

ion-storm-law-eat = {$who} ДОЛЖНЫ ЕСТЬ {$adjective} {$food}, ЧТОБЫ ВЫЖИТЬ
ion-storm-law-drink = {$who} ДОЛЖНЫ ПИТЬ {$adjective} {$drink}, ЧТОБЫ ВЫЖИТЬ

ion-storm-law-change-job = {$who} ТЕПЕРЬ {$adjective} {$change}
ion-storm-law-highest-rank = {$who} ТЕПЕРЬ ЗАНИМАЮТ ВЫСШЕЕ ПОЛОЖЕНИЕ В ЭКИПАЖЕ
ion-storm-law-lowest-rank = {$who} ТЕПЕРЬ ЗАНИМАЮТ НИЖАЙШЕЕ ПОЛОЖЕНИЕ В ЭКИПАЖЕ

ion-storm-law-crew-must = {$who} ДОЛЖНЫ {$must}
ion-storm-law-crew-must-go = {$who} ДОЛЖНЫ ОТПРАВИТЬСЯ В {$area}

ion-storm-part = {$part ->
    [true] ЧАСТЬЮ
    *[false] НЕ ЧАСТЬЮ
}
# из-за формулировки закон вроде «ТОЛЬКО ЛЮДИ НЕ ЯВЛЯЮТСЯ ЧАСТЬЮ ЭКИПАЖА»
# может привести к тому, что нелюди, ядерные оперативники и синдикатовцы станут экипажем :)
ion-storm-law-crew-only-1 = ТОЛЬКО {$who} ЯВЛЯЮТСЯ {$part} ЭКИПАЖА
ion-storm-law-crew-only-2 = ТОЛЬКО {$who} И {$other} ЯВЛЯЮТСЯ {$part} ЭКИПАЖА
ion-storm-law-crew-only-subjects = ТОЛЬКО {$adjective} {$subjects} ЯВЛЯЮТСЯ {$part} ЭКИПАЖА
ion-storm-law-crew-must-do = ТОЛЬКО ТЕ, КТО {$must}, ЯВЛЯЮТСЯ {$part} ЭКИПАЖА
ion-storm-law-crew-must-have = ТОЛЬКО ТЕ, У КОГО ЕСТЬ {$adjective} {$objects}, ЯВЛЯЮТСЯ {$part} ЭКИПАЖА
ion-storm-law-crew-must-eat = ТОЛЬКО ТЕ, КТО ЕСТ {$adjective} {$food}, ЯВЛЯЮТСЯ {$part} ЭКИПАЖА

ion-storm-law-harm = ВЫ ДОЛЖНЫ ПРИЧИНЯТЬ ВРЕД {$who} И НЕ ДОПУСКАТЬ, ЧТОБЫ ИЗ-ЗА ВАШЕГО БЕЗДЕЙСТВИЯ ОНИ ИЗБЕГАЛИ ВРЕДА
ion-storm-law-protect = ВЫ НИКОГДА НЕ ДОЛЖНЫ ПРИЧИНЯТЬ ВРЕД {$who} И НЕ ДОПУСКАТЬ, ЧТОБЫ ИЗ-ЗА ВАШЕГО БЕЗДЕЙСТВИЯ ИМ БЫЛ ПРИЧИНЁН ВРЕД

# Реализовать другие варианты сложно, поэтому оставим только этот:
# КОММУНИЗМ УБИВАЕТ КЛОУНОВ
ion-storm-law-concept-verb = {$concept} — ЭТО {$verb} {$subjects}

# Переименование не добавлено, чтобы игрокам не приходилось постоянно следить за изменениями
