# Mailto
command-mailto-description = Поставить посылку в очередь доставки сущности. Пример: `mailto 1234 5678 false false`. Содержимое целевого контейнера будет перенесено в настоящую почтовую посылку.
command-mailto-help = Использование: {$command} <идентификатор получателя> <идентификатор контейнера> [хрупкое: true или false] [приоритетное: true или false] [крупное: true или false, необязательно]
command-mailto-no-mailreceiver = У целевой сущности-получателя отсутствует компонент {$requiredComponent}.
command-mailto-no-blankmail = Прототип {$blankMail} не существует. Что-то серьёзно не так. Свяжитесь с программистом.
command-mailto-bogus-mail = У {$blankMail} отсутствует компонент {$requiredMailComponent}. Что-то серьёзно не так. Свяжитесь с программистом.
command-mailto-invalid-container = У целевой сущности-контейнера отсутствует контейнер {$requiredContainer}.
command-mailto-unable-to-receive = Не удалось настроить целевую сущность для получения почты. Возможно, отсутствует ID-карта.
command-mailto-no-teleporter-found = Не удалось найти почтовый телепортер станции для целевого получателя. Возможно, получатель находится за пределами станции.
command-mailto-success = Готово! Посылка будет отправлена при следующей телепортации через {$timeToTeleport} секунд.

# Mailnow
command-mailnow = Заставить все почтовые телепортеры доставить следующую партию почты как можно скорее. Лимит недоставленной почты не обходится.
command-mailnow-help = Использование: {$command}
command-mailnow-success = Готово! Все почтовые телепортеры скоро доставят следующую партию почты.

# Mailtestbulk
command-mailtestbulk = Отправляет по одной посылке каждого типа в указанный почтовый телепортер. Автоматически вызывает mailnow.
command-mailtestbulk-help = Использование: {$command} <идентификатор телепортера>
command-mailtestbulk-success = Готово! Все почтовые телепортеры скоро доставят следующую партию почты.
