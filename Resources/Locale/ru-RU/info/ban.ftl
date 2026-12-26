# Бан
cmd-ban-desc = Заблокировать игрока
cmd-ban-help = Использование: ban <имя или ID пользователя> <причина> [длительность в минутах; пропустить или указать 0 для постоянного бана]
cmd-ban-player = Не удалось найти игрока с таким именем.
cmd-ban-invalid-minutes = {$minutes} — недопустимое количество минут!
cmd-ban-invalid-severity = {$severity} — недопустимый уровень!
cmd-ban-invalid-arguments = Неверное количество аргументов
cmd-ban-hint = <имя/ID пользователя>
cmd-ban-hint-reason = <причина>
cmd-ban-hint-duration = [длительность]
cmd-ban-hint-severity = [уровень]

cmd-ban-hint-duration-1 = Навсегда
cmd-ban-hint-duration-2 = 1 день
cmd-ban-hint-duration-3 = 3 дня
cmd-ban-hint-duration-4 = 1 неделя
cmd-ban-hint-duration-5 = 2 недели
cmd-ban-hint-duration-6 = 1 месяц

# Панель банов
cmd-banpanel-desc = Открыть панель блокировок
cmd-banpanel-help = Использование: banpanel [имя или GUID пользователя]
cmd-banpanel-server = Эту команду нельзя использовать из консоли сервера
cmd-banpanel-player-err = Указанный игрок не найден

# Список банов
cmd-banlist-desc = Показать активные блокировки пользователя.
cmd-banlist-help = Использование: banlist <имя или ID пользователя>
cmd-banlist-empty = Для пользователя {$user} активных блокировок не найдено.
cmd-banlistF-hint = <имя/ID пользователя>

cmd-ban_exemption_update-desc = Установить исключения из определённых типов блокировок для игрока.
cmd-ban_exemption_update-help = Использование: ban_exemption_update <игрок> <флаг> [<флаг> [...]]
    Укажите несколько флагов, чтобы назначить игроку несколько исключений.
    Чтобы удалить все исключения, выполните команду с единственным флагом «None».

cmd-ban_exemption_update-nargs = Ожидалось не менее 2 аргументов
cmd-ban_exemption_update-locate = Не удалось найти игрока «{$player}».
cmd-ban_exemption_update-invalid-flag = Недопустимый флаг «{$flag}».
cmd-ban_exemption_update-success = Флаги исключений для «{$player}» ({$uid}) обновлены.
cmd-ban_exemption_update-arg-player = <игрок>
cmd-ban_exemption_update-arg-flag = <флаг>

cmd-ban_exemption_get-desc = Показать исключения из блокировок для игрока.
cmd-ban_exemption_get-help = Использование: ban_exemption_get <игрок>

cmd-ban_exemption_get-nargs = Ожидался ровно 1 аргумент
cmd-ban_exemption_get-none = У пользователя нет исключений из блокировок.
cmd-ban_exemption_get-show = Пользователь освобождён от следующих типов блокировок: {$flags}.
cmd-ban_exemption_get-arg-player = <игрок>

# Панель блокировок
ban-panel-title = Панель блокировок
ban-panel-player = Игрок
ban-panel-ip = IP
ban-panel-hwid = HWID
ban-panel-reason = Причина
ban-panel-last-conn = Использовать IP и HWID последнего подключения?
ban-panel-submit = Заблокировать
ban-panel-confirm = Вы уверены?
ban-panel-tabs-basic = Основная информация
ban-panel-tabs-reason = Причина
ban-panel-tabs-players = Список игроков
ban-panel-tabs-role = Информация о блокировке роли
ban-panel-no-data = Для блокировки необходимо указать пользователя, IP или HWID.
ban-panel-invalid-ip = Не удалось распознать IP-адрес. Попробуйте ещё раз.
ban-panel-select = Выбрать тип
ban-panel-server = Блокировка на сервере
ban-panel-role = Блокировка роли
ban-panel-minutes = Минуты
ban-panel-hours = Часы
ban-panel-days = Дни
ban-panel-weeks = Недели
ban-panel-months = Месяцы
ban-panel-years = Годы
ban-panel-permanent = Навсегда
ban-panel-ip-hwid-tooltip = Оставьте поле пустым и отметьте флажок ниже, чтобы использовать данные последнего подключения.
ban-panel-severity = Уровень:
ban-panel-erase = Удалить сообщения игрока и самого игрока из раунда

# Текст блокировки
server-ban-string = {$admin} выдал серверную блокировку уровня {$severity} до {$expires} для [{$name}, {$ip}, {$hwid}]. Причина: {$reason}
server-ban-string-no-pii = {$admin} выдал серверную блокировку уровня {$severity} до {$expires} для {$name}. Причина: {$reason}
server-ban-string-never = никогда

# Отключение при блокировке
ban-kick-reason = Вы заблокированы
