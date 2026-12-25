### Интерфейс

chat-manager-max-message-length = Ваше сообщение превышает ограничение в {$maxMessageLength} символов
chat-manager-ooc-chat-enabled-message = OOC-чат включён.
chat-manager-ooc-chat-disabled-message = OOC-чат отключён.
chat-manager-looc-chat-enabled-message = LOOC-чат включён.
chat-manager-looc-chat-disabled-message = LOOC-чат отключён.
chat-manager-dead-looc-chat-enabled-message = Мёртвые игроки теперь могут использовать LOOC.
chat-manager-dead-looc-chat-disabled-message = Мёртвые игроки больше не могут использовать LOOC.
chat-manager-crit-looc-chat-enabled-message = Игроки в критическом состоянии теперь могут использовать LOOC.
chat-manager-crit-looc-chat-disabled-message = Игроки в критическом состоянии больше не могут использовать LOOC.
chat-manager-admin-ooc-chat-enabled-message = Административный OOC-чат включён.
chat-manager-admin-ooc-chat-disabled-message = Административный OOC-чат отключён.

chat-manager-max-message-length-exceeded-message = Ваше сообщение превысило ограничение в {$limit} символов
chat-manager-no-headset-on-message = На вас нет гарнитуры!
chat-manager-no-radio-key = Клавиша радиоканала не указана!
chat-manager-no-such-channel = Канала с ключом «{$key}» не существует!
chat-manager-whisper-headset-on-message = По радио нельзя шептать!

chat-manager-language-prefix = ({ $language }){" "}

chat-manager-server-wrap-message = [bold]{$message}[/bold]
chat-manager-sender-announcement-wrap-message = [font size=14][bold]Объявление от {$sender}:[/font][font size=12]
                                                {$message}[/bold][/font]

chat-manager-entity-say-wrap-message = [BubbleHeader][Name][font size=11][color={$color}][bold]{$language}[/bold][/color][/font][bold]{$entityName}[/bold][/Name][/BubbleHeader] {$verb}, [font="{$fontType}" size={$fontSize} ][color={$color}]«[BubbleContent][font="{$fontType}" size={$fontSize}][color={$color}]{$message}[/color][/font][/BubbleContent]»[/color][/font]
chat-manager-entity-say-bold-wrap-message = [BubbleHeader][Name][font size=11][color={$color}][bold]{$language}[/bold][/color][/font][bold]{$entityName}[/bold][/Name][/BubbleHeader] {$verb}, [font="{$fontType}" size={$fontSize} ][color={$color}][bold]«[BubbleContent][font="{$fontType}" size={$fontSize}][color={$color}][bold]{$message}[/bold][/color][/font][/BubbleContent]»[/bold][/color][/font]

chat-manager-entity-whisper-wrap-message = [BubbleHeader][Name][font size=10][color={$color}][bold]{$language}[/bold][/color][/font][font size=11][italic]{$entityName}[/Name][/BubbleHeader] шепчет, [font="{$fontType}"][color={$color}][italic]«[BubbleContent][font="{$fontType}"][color={$color}][italic]{$message}[/italic][/color][/font][/BubbleContent]»[/italic][/color][/font][/italic][/font]
chat-manager-entity-whisper-unknown-wrap-message = [BubbleHeader][font size=10][color={$color}][bold]{$language}[/bold][/color][/font][font size=11][italic]Кто-то[/BubbleHeader] шепчет, [font="{$fontType}"][color={$color}][italic]«[BubbleContent][font="{$fontType}"][color={$color}][italic]{$message}[/italic][/color][/font][/BubbleContent]»[/italic][/color][/font][/italic][/font]

chat-manager-entity-me-wrap-message = [italic]{ PROPER($entity) ->
    *[false] {$entityName} {$message}[/italic]
     [true] {$entityName} {$message}[/italic]
    }

chat-manager-entity-looc-wrap-message = LOOC: {$entityName}: {$message}
chat-manager-send-ooc-wrap-message = OOC: {$playerName}: {$message}
chat-manager-send-ooc-patron-wrap-message = OOC: [color={$patronColor}]{$playerName}[/color]: {$message}

chat-manager-send-dead-chat-wrap-message = {$deadChannelName}: [BubbleHeader]{$playerName}[/BubbleHeader]: [BubbleContent]{$message}[/BubbleContent]
chat-manager-send-admin-dead-chat-wrap-message = {$adminChannelName}: ([BubbleHeader]{$userName}[/BubbleHeader]): [BubbleContent]{$message}[/BubbleContent]
chat-manager-send-admin-chat-wrap-message = {$adminChannelName}: {$playerName}: {$message}
chat-manager-send-admin-announcement-wrap-message = [bold]{$adminChannelName}: {$message}[/bold]

chat-manager-send-hook-ooc-wrap-message = OOC: (D){$senderName}: {$message}

chat-manager-dead-channel-name = МЁРТВЫЕ
chat-manager-admin-channel-name = АДМИНЫ

chat-manager-rate-limited = Вы отправляете сообщения слишком часто!
chat-manager-rate-limit-admin-announcement = Игрок { $player } превысил лимит частоты сообщений. Проследите за ним, если это происходит регулярно.

chat-manager-send-empathy-chat-wrap-message = {$source}: {$message}

chat-manager-send-cult-chat-wrap-message = [bold]\[{ $channelName }\] [BubbleHeader]{ $player }[/BubbleHeader]:[/bold] [BubbleContent]{ $message }[/BubbleContent]
chat-manager-cult-channel-name = Культ крови

## Глаголы речи в чате

chat-speech-verb-suffix-exclamation = !
chat-speech-verb-suffix-exclamation-strong = !!
chat-speech-verb-suffix-question = ?
chat-speech-verb-suffix-stutter = -
chat-speech-verb-suffix-mumble = ..

chat-speech-verb-name-none = Нет
chat-speech-verb-name-default = По умолчанию
chat-speech-verb-default = говорит
chat-speech-verb-name-exclamation = Восклицание
chat-speech-verb-exclamation = восклицает
chat-speech-verb-name-exclamation-strong = Крик
chat-speech-verb-exclamation-strong = кричит
chat-speech-verb-name-question = Вопрос
chat-speech-verb-question = спрашивает
chat-speech-verb-name-stutter = Заикание
chat-speech-verb-stutter = заикается
chat-speech-verb-name-mumble = Бормотание
chat-speech-verb-mumble = бормочет

chat-speech-verb-name-arachnid = Арахнид
chat-speech-verb-insect-1 = стрекочет
chat-speech-verb-insect-2 = щёлкает
chat-speech-verb-insect-3 = клацает

chat-speech-verb-name-moth = Мотылёк
chat-speech-verb-winged-1 = трепещет крыльями
chat-speech-verb-winged-2 = хлопает крыльями
chat-speech-verb-winged-3 = жужжит

chat-speech-verb-name-slime = Слайм
chat-speech-verb-slime-1 = хлюпает
chat-speech-verb-slime-2 = булькает
chat-speech-verb-slime-3 = растекается

chat-speech-verb-name-plant = Диона
chat-speech-verb-plant-1 = шелестит
chat-speech-verb-plant-2 = покачивается
chat-speech-verb-plant-3 = скрипит

chat-speech-verb-name-robotic = Робот
chat-speech-verb-robotic-1 = сообщает
chat-speech-verb-robotic-2 = пищит
chat-speech-verb-robotic-3 = бупает

chat-speech-verb-name-reptilian = Ящеролюд
chat-speech-verb-reptilian-1 = шипит
chat-speech-verb-reptilian-2 = фыркает
chat-speech-verb-reptilian-3 = сопит

chat-speech-verb-name-skeleton = Скелет / Плазмамен
chat-speech-verb-skeleton-1 = гремит
chat-speech-verb-skeleton-2 = постукивает рёбрами
chat-speech-verb-skeleton-3 = стучит костями
chat-speech-verb-skeleton-4 = клацает
chat-speech-verb-skeleton-5 = хрустит

chat-speech-verb-name-vox = Вокс
chat-speech-verb-vox-1 = пронзительно кричит
chat-speech-verb-vox-2 = визжит
chat-speech-verb-vox-3 = каркает

chat-speech-verb-name-oni = Они
chat-speech-verb-oni-1 = хрюкает
chat-speech-verb-oni-2 = ревёт
chat-speech-verb-oni-3 = гремит
chat-speech-verb-oni-4 = рокочет

chat-speech-verb-name-canine = Псовый
chat-speech-verb-canine-1 = лает
chat-speech-verb-canine-2 = гавкает
chat-speech-verb-canine-3 = воет

chat-speech-verb-name-small-mob = Мышь
chat-speech-verb-small-mob-1 = пищит
chat-speech-verb-small-mob-2 = попискивает

chat-speech-verb-name-large-mob = Карп
chat-speech-verb-large-mob-1 = рычит
chat-speech-verb-large-mob-2 = урчит

chat-speech-verb-name-monkey = Обезьяна
chat-speech-verb-monkey-1 = шимпанзирует
chat-speech-verb-monkey-2 = визжит

chat-speech-verb-name-cluwne = Клувень

chat-speech-verb-name-parrot = Попугай
chat-speech-verb-parrot-1 = каркает
chat-speech-verb-parrot-2 = щебечет
chat-speech-verb-parrot-3 = чирикает

chat-speech-verb-cluwne-1 = хихикает
chat-speech-verb-cluwne-2 = гогочет
chat-speech-verb-cluwne-3 = смеётся

chat-speech-verb-name-ghost = Призрак
chat-speech-verb-ghost-1 = жалуется
chat-speech-verb-ghost-2 = дышит
chat-speech-verb-ghost-3 = напевает
chat-speech-verb-ghost-4 = бормочет

chat-speech-verb-name-electricity = Электричество
chat-speech-verb-electricity-1 = потрескивает
chat-speech-verb-electricity-2 = жужжит
chat-speech-verb-electricity-3 = визжит

chat-speech-verb-marish = Марс

chat-speech-verb-saintspact = зловеще

chat-speech-verb-name-supermatter = Суперматерия
chat-speech-verb-supermatter = сообщает

chat-speech-verb-Psychomantic-1 = резонирует
chat-speech-verb-Psychomantic-2 = проецирует
chat-speech-verb-Psychomantic-3 = впечатляет
chat-speech-verb-Psychomantic-4 = излучает
