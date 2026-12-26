# Взаимодействие
comp-crew-medal-inspection-text = Награждён: {$recipient}. Причина: {$reason}.
comp-crew-medal-award-text = {$recipient} получил награду «{$medal}».
# Экран завершения раунда
comp-crew-medal-round-end-result = {$count ->
    [one] Была вручена одна медаль:
    *[other] Было вручено медалей: {$count}
}
comp-crew-medal-round-end-list =
    - [color=white]{$recipient}[/color] получил медаль [color=white]{$medal}[/color] за
    {"  "}{$reason}
# Интерфейс
crew-medal-ui-header = Настройки медали
crew-medal-ui-reason = Причина награждения:
crew-medal-ui-character-limit = {$number}/{$max}
crew-medal-ui-info = После вручения медали изменить это будет невозможно.
crew-medal-ui-save = Сохранить
