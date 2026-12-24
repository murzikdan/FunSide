### Интерфейс

# Название команды для перелезания
comp-climbable-verb-climb = Перелезть

### Сообщения о взаимодействии

# Сообщение игроку, когда персонаж забирается на объект
comp-climbable-user-climbs = Вы запрыгиваете на { THE($climbable) }!

# Сообщение окружающим, когда пользователь забирается на объект
comp-climbable-user-climbs-other = { CAPITALIZE(THE($user)) } запрыгивает на { THE($climbable) }!

# Сообщение игроку, когда он заставляет другого забраться на объект
comp-climbable-user-climbs-force = Вы затаскиваете { THE($moved-user) } на { THE($climbable) }!

# Сообщение окружающим, когда пользователь заставляет другого забраться на объект
comp-climbable-user-climbs-force-other = { CAPITALIZE(THE($user)) } затаскивает { THE($moved-user) } на { THE($climbable) }!

# Сообщение игроку, если объект находится слишком далеко
comp-climbable-cant-reach = Вы не можете дотянуться!

# Сообщение игроку, если взаимодействие невозможно
comp-climbable-cant-interact = Вы не можете этого сделать!

# Сообщение игроку, который не способен самостоятельно перелезать
comp-climbable-cant-climb = Вы не способны перелезать!

# Сообщение игроку, который пытается затащить неспособную перелезать цель
comp-climbable-target-cant-climb = { CAPITALIZE(THE($moved-user)) } не может туда забраться!
