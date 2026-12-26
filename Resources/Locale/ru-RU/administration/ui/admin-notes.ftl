# Интерфейс
admin-notes-title = Заметки для {$player}
admin-notes-new-note = Новая заметка
admin-notes-show-more = Показать ещё
admin-notes-for = Заметка для: {$player}
admin-notes-id = ID: {$id}
admin-notes-type = Тип: {$type}
admin-notes-severity = Важность: {$severity}
admin-notes-secret = Скрытая
admin-notes-notsecret = Не скрытая
admin-notes-expires = Истекает: {$expires}
admin-notes-expires-never = Не истекает
admin-notes-edited-never = Никогда
admin-notes-round-id = ID раунда: {$id}
admin-notes-round-id-unknown = ID раунда: неизвестен
admin-notes-created-by = Создал: {$author}
admin-notes-created-at = Дата создания: {$date}
admin-notes-last-edited-by = Последний раз изменил: {$author}
admin-notes-last-edited-at = Дата последнего изменения: {$date}
admin-notes-edit = Изменить
admin-notes-delete = Удалить
admin-notes-hide = Скрыть
admin-notes-delete-confirm = Подтвердить удаление
admin-notes-edited = Последнее изменение: {$author}, {$date}
admin-notes-unbanned = Разбанил: {$admin}, {$date}
admin-notes-message-desc = [color=white]С момента вашей последней игры на этом сервере вы получили { $count ->
    [1] административное сообщение
    *[other] административных сообщений
}.[/color]
admin-notes-message-admin = От [bold]{ $admin }[/bold], отправлено { TOSTRING($date, "f") }:
admin-notes-message-wait = Кнопка принятия станет доступна через {$time} сек.
admin-notes-message-accept = Закрыть навсегда
admin-notes-message-dismiss = Закрыть пока
admin-notes-message-seen = Просмотрено
admin-notes-banned-from = Заблокирован на
admin-notes-the-server = сервере
admin-notes-permanently = навсегда
admin-notes-days = {$days} дн.
admin-notes-hours = {$hours} ч.
admin-notes-minutes = {$minutes} мин.

# Интерфейс редактора заметок
admin-note-editor-title-new = Создание новой заметки для {$player}
admin-note-editor-title-existing = Изменение заметки {$id} для {$player}, автор: {$author}
admin-note-editor-pop-out = Открыть отдельно
admin-note-editor-secret = Скрытая?
admin-note-editor-secret-tooltip = Если отметить, игрок не сможет видеть эту заметку
admin-note-editor-type-note = Заметка
admin-note-editor-type-message = Сообщение
admin-note-editor-type-watchlist = Список наблюдения
admin-note-editor-type-server-ban = Бан на сервере
admin-note-editor-type-role-ban = Бан роли
admin-note-editor-severity-select = Выбрать
admin-note-editor-severity-none = Нет
admin-note-editor-severity-low = Низкая
admin-note-editor-severity-medium = Средняя
admin-note-editor-severity-high = Высокая
admin-note-editor-expiry-checkbox = Бессрочная?
admin-note-editor-expiry-checkbox-tooltip = Отметьте, чтобы задать срок действия
admin-note-editor-expiry-label = Истекает:
admin-note-editor-expiry-label-params = Истекает: {$date} (через {$expiresIn})
admin-note-editor-expiry-label-expired = Истекла
admin-note-editor-expiry-placeholder = Введите дату истечения (гггг-ММ-дд ЧЧ:мм:сс)
admin-note-editor-submit = Отправить
admin-note-editor-submit-confirm = Вы уверены?

# Действие
admin-notes-verb-text = Открыть заметки администратора

# Список наблюдения и входящие сообщения
admin-notes-watchlist = Список наблюдения для {$player}: {$message}
admin-notes-new-message = Вы получили сообщение от администратора {$admin}: {$message}
admin-notes-fallback-admin-name = [Система]

# Заметки администрации
admin-remarks-command-description = Открывает страницу заметок администрации
admin-remarks-command-error = Заметки администрации отключены
admin-remarks-title = Заметки администрации

# Разное
system-user = [Система]
