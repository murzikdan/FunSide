### Консольные команды системы голосования

## Команда «createvote»

cmd-createvote-desc = Создаёт голосование
cmd-createvote-help = Использование: createvote <'restart'|'preset'|'map'>
cmd-createvote-cannot-call-vote-now = Сейчас нельзя запустить голосование!
cmd-createvote-invalid-vote-type = Недопустимый тип голосования
cmd-createvote-arg-vote-type = <тип голосования>

## Команда «customvote»

cmd-customvote-desc = Создаёт пользовательское голосование
cmd-customvote-help = Использование: customvote <название> <вариант1> <вариант2> [вариант3...]
cmd-customvote-on-finished-tie = Ничья между {$ties}!
cmd-customvote-on-finished-win = Победитель: {$winner}!
cmd-customvote-arg-title = <название>
cmd-customvote-arg-option-n = <вариант{ $n }>

## Команда «vote»

cmd-vote-desc = Голосует в активном голосовании
cmd-vote-help = vote <ID голосования> <вариант>
cmd-vote-cannot-call-vote-now = Сейчас нельзя запустить голосование!
cmd-vote-on-execute-error-must-be-player = Команду может использовать только игрок
cmd-vote-on-execute-error-invalid-vote-id = Недопустимый ID голосования
cmd-vote-on-execute-error-invalid-vote-options = Недопустимые варианты голосования
cmd-vote-on-execute-error-invalid-vote = Недопустимое голосование
cmd-vote-on-execute-error-invalid-option = Недопустимый вариант

## Команда «listvotes»

cmd-listvotes-desc = Показывает текущие активные голосования
cmd-listvotes-help = Использование: listvotes

## Команда «cancelvote»

cmd-cancelvote-desc = Отменяет активное голосование
cmd-cancelvote-help = Использование: cancelvote <ID>
                      ID можно получить с помощью команды listvotes.
cmd-cancelvote-error-invalid-vote-id = Недопустимый ID голосования
cmd-cancelvote-error-missing-vote-id = Не указан ID
cmd-cancelvote-arg-id = <ID>
