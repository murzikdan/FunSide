### Сообщения взаимодействия

# Показывается при ремонте объекта
comp-repairable-repair = Вы ремонтируете {PROPER($target) ->
  [true] {""}
  *[false] {""}
}{$target} при помощи {PROPER($tool) ->
  [true] {""}
  *[false] предмета {""}
}{$tool}
