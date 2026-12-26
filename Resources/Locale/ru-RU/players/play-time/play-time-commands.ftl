parse-minutes-fail = Не удалось распознать '{$minutes}' как количество минут
parse-session-fail = Не удалось найти сессию пользователя '{$username}'

## Команды таймера ролей

# - playtime_addoverall
cmd-playtime_addoverall-desc = Добавляет указанное количество минут к общему игровому времени игрока
cmd-playtime_addoverall-help = Использование: {$command} <имя пользователя> <минуты>
cmd-playtime_addoverall-succeed = Общее игровое время {$username} увеличено до {TOSTRING($time, "dddd\\:hh\\:mm")}
cmd-playtime_addoverall-arg-user = <имя пользователя>
cmd-playtime_addoverall-arg-minutes = <минуты>
cmd-playtime_addoverall-error-args = Ожидалось ровно два аргумента

# - playtime_addrole
cmd-playtime_addrole-desc = Добавляет указанное количество минут к игровому времени игрока за роль
cmd-playtime_addrole-help = Использование: {$command} <имя пользователя> <роль> <минуты>
cmd-playtime_addrole-succeed = Игровое время {$username} за роль \'{$role}\' увеличено до {TOSTRING($time, "dddd\\:hh\\:mm")}
cmd-playtime_addrole-arg-user = <имя пользователя>
cmd-playtime_addrole-arg-role = <роль>
cmd-playtime_addrole-arg-minutes = <минуты>
cmd-playtime_addrole-error-args = Ожидалось ровно три аргумента

# - playtime_getoverall
cmd-playtime_getoverall-desc = Показывает общее игровое время игрока в минутах
cmd-playtime_getoverall-help = Использование: {$command} <имя пользователя>
cmd-playtime_getoverall-success = Общее игровое время {$username}: {TOSTRING($time, "dddd\\:hh\\:mm")}.
cmd-playtime_getoverall-arg-user = <имя пользователя>
cmd-playtime_getoverall-error-args = Ожидался ровно один аргумент

# - GetRoleTimer
cmd-playtime_getrole-desc = Показывает таймеры всех ролей игрока или таймер отдельной роли
cmd-playtime_getrole-help = Использование: {$command} <имя пользователя> [роль]
cmd-playtime_getrole-no = Таймеры ролей не найдены
cmd-playtime_getrole-role = Роль: {$role}, игровое время: {$time}
cmd-playtime_getrole-overall = Общее игровое время: {$time}
cmd-playtime_getrole-succeed = Игровое время {$username}: {TOSTRING($time, "dddd\\:hh\\:mm")}.
cmd-playtime_getrole-arg-user = <имя пользователя>
cmd-playtime_getrole-arg-role = <роль|'Общее время'>
cmd-playtime_getrole-error-args = Ожидался один или два аргумента

# - playtime_save
cmd-playtime_save-desc = Сохраняет игровое время игрока в базе данных
cmd-playtime_save-help = Использование: {$command} <имя пользователя>
cmd-playtime_save-succeed = Игровое время {$username} сохранено
cmd-playtime_save-arg-user = <имя пользователя>
cmd-playtime_save-error-args = Ожидался ровно один аргумент

## Команда 'playtime_flush'

cmd-playtime_flush-desc = Сбрасывает активные счётчики в хранилище игрового времени.
cmd-playtime_flush-help = Использование: {$command} [имя пользователя]
    Эта команда выполняет сброс только во внутреннее хранилище и не сохраняет данные в базе данных немедленно.
    Если указано имя пользователя, сброс выполняется только для него.

cmd-playtime_flush-error-args = Ожидалось ноль или один аргумент
cmd-playtime_flush-arg-user = [имя пользователя]

## Команда ``playtime_unlock``

cmd-playtime_unlock-desc = Снимает требования по игровому времени для определённых должностей.
cmd-playtime_unlock-help = Использование: {$command} [имя пользователя] [счётчики...]
    Эта команда снимает для пользователя требования по игровому времени для определённых должностей.
cmd-playtime_unlock-arg-user = [имя пользователя]
cmd-playtime_unlock-arg-job = [идентификатор должности]
cmd-playtime_unlock-error-args = Ожидалось ноль или один аргумент
cmd-playtime_unlock-error-job = Во втором аргументе ожидался корректный JobPrototype, но получено значение {$invalidJob}.
cmd-playtime_unlock-error-no-requirements = Не найдены требования CharacterPlaytimeRequirements или CharacterDepartmentTime.