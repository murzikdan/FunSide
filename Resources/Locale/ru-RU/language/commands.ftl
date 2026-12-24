command-list-langs-desc = Показать языки, на которых ваша сущность может говорить в данный момент.
command-list-langs-help = Использование: {$command}

command-saylang-desc = Отправить сообщение на определённом языке. Для выбора языка можно использовать его название или номер в списке.
command-saylang-help = Использование: {$command} <идентификатор языка> <сообщение>. Пример: {$command} TauCetiBasic "Привет, мир!". Пример: {$command} 1 "Привет, мир!"

command-language-select-desc = Выбрать язык, на котором будет говорить ваша сущность. Можно использовать название языка или его номер в списке.
command-language-select-help = Использование: {$command} <идентификатор языка>. Пример: {$command} 1. Пример: {$command} TauCetiBasic

command-language-spoken = Используемые:
command-language-understood = Понимаемые:
command-language-current-entry = {$id}. {$language} — {$name} (текущий)
command-language-entry = {$id}. {$language} — {$name}

command-language-invalid-number = Номер языка должен быть от 0 до {$total}. Также можно указать название языка.
command-language-invalid-language = Язык {$id} не существует или вы не можете на нём говорить.

# Toolshed

command-description-language-add = Добавить новый язык сущности. Два последних аргумента указывают, будет ли язык использоваться для речи и понимания. Пример: 'self language:add "Canilunzt" true true'
command-description-language-rm = Удалить язык у сущности. Работает аналогично language:add. Пример: 'self language:rm "TauCetiBasic" true true'.
command-description-language-lsspoken = Показать все языки, на которых сущность может говорить. Пример: 'self language:lsspoken'
command-description-language-lsunderstood = Показать все языки, которые сущность понимает. Пример: 'self language:lssunderstood'

command-description-translator-addlang = Добавить целевой язык переводчику. Подробности см. в language:add.
command-description-translator-rmlang = Удалить целевой язык переводчика. Подробности см. в language:rm.
command-description-translator-addrequired = Добавить обязательный язык переводчику. Пример: 'ent 1234 translator:addrequired "TauCetiBasic"'
command-description-translator-rmrequired = Удалить обязательный язык переводчика. Пример: 'ent 1234 translator:rmrequired "TauCetiBasic"'
command-description-translator-lsspoken = Показать все языки, на которые переводчик может переводить речь. Пример: 'ent 1234 translator:lsspoken'
command-description-translator-lsunderstood = Показать все языки, которые понимает переводчик. Пример: 'ent 1234 translator:lssunderstood'
command-description-translator-lsrequired = Показать все обязательные языки переводчика. Пример: 'ent 1234 translator:lsrequired'

command-language-error-this-will-not-work = Это не сработает.
command-language-error-not-a-translator = Сущность {$entity} не является переводчиком.
