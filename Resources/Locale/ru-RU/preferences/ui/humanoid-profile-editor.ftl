humanoid-profile-editor-randomize-everything-button = Случайно изменить всё
humanoid-profile-editor-name-label = Имя:
humanoid-profile-editor-name-random-button = Случайное
humanoid-profile-editor-appearance-tab = Внешность
humanoid-profile-editor-background-tab = Предыстория
humanoid-profile-editor-clothing = Предпросмотр экипировки профессии:
humanoid-profile-editor-loadouts = Предпросмотр предметов комплекта:
humanoid-profile-editor-clothing-show = Показать
humanoid-profile-editor-sex-label = Пол:
humanoid-profile-editor-sex-male-text = Мужской
humanoid-profile-editor-sex-female-text = Женский
humanoid-profile-editor-sex-unsexed-text = Нет
humanoid-profile-editor-age-label = Возраст:
humanoid-profile-editor-skin-color-label = Цвет кожи:
humanoid-profile-editor-height-label = Height: {$height}cm
humanoid-profile-editor-width-label = Width: {$width}cm
humanoid-profile-editor-weight-label = Weight: {$weight}kg
humanoid-profile-editor-species-label = Вид:
humanoid-profile-editor-customspeciename-label = Название собственного вида:
humanoid-profile-editor-station-ai-name-label = Имя ИИ станции:
humanoid-profile-editor-cyborg-name-label = Имя киборга:
humanoid-profile-editor-pronouns-label = Основные местоимения:
humanoid-profile-editor-display-pronouns-label = Отображаемые местоимения:
humanoid-profile-editor-pronouns-male-text = Он / Его
humanoid-profile-editor-pronouns-female-text = Она / Её
humanoid-profile-editor-pronouns-epicene-text = Они / Их
humanoid-profile-editor-pronouns-neuter-text = Оно / Его
humanoid-profile-editor-import-button = Импортировать персонажа
humanoid-profile-editor-export-button = Экспортировать персонажа
humanoid-profile-editor-save-button = Сохранить изменения
humanoid-profile-editor-reset-button = Отменить изменения
humanoid-profile-editor-clothing-label = Одежда:
humanoid-profile-editor-backpack-label = Рюкзак:
humanoid-profile-editor-spawn-priority-label = Приоритет появления:
humanoid-profile-editor-eyes-label = Цвет глаз:
humanoid-profile-editor-jobs-tab = Профессии
humanoid-profile-editor-preference-unavailable-stay-in-lobby-button = Остаться в лобби, если предпочтение недоступно.
humanoid-profile-editor-preference-unavailable-spawn-as-overflow-button = Be {INDEFINITE($overflowJob)} {$overflowJob} if preference unavailable.
humanoid-profile-editor-preference-jumpsuit = Комбинезон
humanoid-profile-editor-preference-jumpskirt = Юбка-комбинезон
humanoid-profile-editor-preference-backpack = Backpack
humanoid-profile-editor-preference-satchel = Сумка
humanoid-profile-editor-preference-duffelbag = Вещмешок
humanoid-profile-editor-guidebook-button-tooltip = Нажмите, чтобы узнать больше

# Приоритет появления
humanoid-profile-editor-preference-spawn-priority-none = Нет
humanoid-profile-editor-preference-spawn-priority-arrivals = Прибытие
humanoid-profile-editor-preference-spawn-priority-cryosleep = Криосон

humanoid-profile-editor-jobs-amount-in-department-tooltip = Jobs in the {$departmentName} department
humanoid-profile-editor-department-jobs-label = {$departmentName} jobs
humanoid-profile-editor-antags-tab = Антагонисты
humanoid-profile-editor-antag-preference-yes-button = Да
humanoid-profile-editor-antag-preference-no-button = Нет

humanoid-profile-editor-traits-tab = Черты
humanoid-profile-editor-traits-header = У вас {$points ->
    [1] 1 очко
    *[other] {$points} очк.
} и {$maxTraits ->
    [2147483648] {$traits ->
        [1] {$traits} черта
        *[other] {$traits} черт
    }
    *[other] {$traits}/{$maxTraits} черт
}
humanoid-profile-editor-traits-show-unusable-button = Показать недоступные черты
humanoid-profile-editor-traits-show-unusable-button-tooltip =
    Включённый режим подсвечивает красным или оранжевым черты, недоступные текущему персонажу.
    Недоступные черты нельзя выбрать, пока настройки персонажа не соответствуют требованиям.
    Этот режим полезен для поиска скрытых программной ошибкой доступных черт или просмотра черт других видов.
humanoid-profile-editor-traits-remove-unusable-button = Убрать {$count} недоступных черт
humanoid-profile-editor-traits-remove-unusable-button-tooltip =
    Нажатие уберёт все черты, недоступные текущему персонажу.
    Перед удалением будет запрошено подтверждение.
humanoid-profile-editor-traits-no-traits = Черты не найдены

humanoid-profile-editor-job-priority-high-button = Высокий
humanoid-profile-editor-job-priority-medium-button = Средний
humanoid-profile-editor-job-priority-low-button = Низкий
humanoid-profile-editor-job-priority-never-button = Никогда

humanoid-profile-editor-naming-rules-warning = Внимание: оскорбительные или LRP-ролевые имена и описания могут привести к вмешательству администраторов на этом сервере. Подробнее — в \[Правилах\].

humanoid-profile-editor-loadouts-tab = Комплекты
humanoid-profile-editor-loadouts-points-label = У вас {$points}/{$max} очков
humanoid-profile-editor-loadouts-show-unusable-button = Показать недоступные комплекты
humanoid-profile-editor-loadouts-show-unusable-button-tooltip =
    Включённый режим подсвечивает красным комплекты, недоступные текущему персонажу.
    Одежду, которую персонаж не может надеть, подсвечивает жёлтым.
    Недоступные комплекты нельзя выбрать, пока настройки персонажа не соответствуют требованиям.
    Этот режим полезен тем, кто переключается между профессиями и не хочет заново выбирать комплект после каждого переключения.
humanoid-profile-editor-loadouts-remove-unusable-button = Убрать {$count ->
    [1] {$count} недоступный комплект
    *[other] {$count} недоступных комплектов
}
humanoid-profile-editor-loadouts-remove-unusable-button-tooltip =
    Нажатие уберёт все комплекты, недоступные текущему персонажу.
    Перед удалением будет запрошено подтверждение.
humanoid-profile-editor-loadouts-no-loadouts = Комплекты не найдены.
humanoid-profile-editor-loadouts-customize = Настроить
humanoid-profile-editor-loadouts-customize-name = Название
humanoid-profile-editor-loadouts-customize-description = Описание
humanoid-profile-editor-loadouts-customize-color = Оттенок цвета
humanoid-marking-modifier-enable = Включить
humanoid-marking-modifier-prototype-id = ID прототипа:
humanoid-profile-editor-loadouts-customize-save = Сохранить
humanoid-profile-editor-loadouts-guidebook-button-tooltip = Нажмите, чтобы узнать больше
humanoid-profile-editor-loadouts-heirloom = Heirloom
humanoid-profile-editor-loadouts-heirloom-tooltip = Whichever loadouts you choose to be your potential heirloom will be randomly picked from on spawn.

humanoid-profile-editor-markings-tab = Особенности внешности
humanoid-profile-editor-flavortext-tab = Описание
