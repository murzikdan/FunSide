### Локализация команды блокировки роли

cmd-roleban-desc = Запрещает игроку занимать определённую роль
cmd-roleban-help = Использование: roleban <имя или ID пользователя> <должность> <причина> [длительность в минутах; пропустите или укажите 0 для постоянной блокировки]

## Подсказки автодополнения
cmd-roleban-hint-1 = <имя или ID пользователя>
cmd-roleban-hint-2 = <должность>
cmd-roleban-hint-3 = <причина>
cmd-roleban-hint-4 = [длительность в минутах; пропустите или укажите 0 для постоянной блокировки]
cmd-roleban-hint-5 = [уровень серьёзности]

cmd-roleban-hint-duration-1 = Навсегда
cmd-roleban-hint-duration-2 = 1 день
cmd-roleban-hint-duration-3 = 3 дня
cmd-roleban-hint-duration-4 = 1 неделя
cmd-roleban-hint-duration-5 = 2 недели
cmd-roleban-hint-duration-6 = 1 месяц


### Локализация команды снятия блокировки роли

cmd-roleunban-desc = Снимает блокировку роли игрока
cmd-roleunban-help = Использование: roleunban <ID блокировки роли>

## Подсказки автодополнения
cmd-roleunban-hint-1 = <ID блокировки роли>


### Локализация команды списка блокировок ролей

cmd-rolebanlist-desc = Показывает блокировки ролей пользователя
cmd-rolebanlist-help = Использование: <имя или ID пользователя> [включая снятые блокировки]

## Подсказки автодополнения
cmd-rolebanlist-hint-1 = <имя или ID пользователя>
cmd-rolebanlist-hint-2 = [включая снятые блокировки]


cmd-roleban-minutes-parse = {$time} не является допустимым количеством минут.\n{$help}
cmd-roleban-severity-parse = ${severity} не является допустимым уровнем серьёзности\n{$help}.
cmd-roleban-arg-count = Неверное количество аргументов.
cmd-roleban-job-parse = Должность {$job} не существует.
cmd-roleban-name-parse = Не удалось найти игрока с таким именем.
cmd-roleban-existing = У {$target} уже есть блокировка роли {$role}.
cmd-roleban-success = Игроку {$target} запрещена роль {$role}. Причина: {$reason} {$length}.

cmd-roleban-inf = навсегда
cmd-roleban-until =  до {$expires}

# Блокировки отделов
cmd-departmentban-desc = Запрещает игроку занимать должности, входящие в определённый отдел
cmd-departmentban-help = Использование: departmentban <имя или ID пользователя> <отдел> <причина> [длительность в минутах; пропустите или укажите 0 для постоянной блокировки]
