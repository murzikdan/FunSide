## Общие настройки

ui-options-title = Настройки игры
ui-options-tab-graphics = Графика
ui-options-tab-controls = Управление
ui-options-tab-audio = Звук
ui-options-tab-network = Сеть
ui-options-tab-misc = Общие

ui-options-apply = Применить
ui-options-reset-all = Сбросить всё
ui-options-default = По умолчанию

# Общие настройки

ui-options-discordrich = Включить расширенное присутствие Discord
ui-options-general-ui-style = Стиль интерфейса
ui-options-general-discord = Discord
ui-options-general-cursor = Курсор
ui-options-general-speech = Речь
ui-options-general-storage = Хранилище
ui-options-general-other = Прочее
ui-options-general-accessibility = Специальные возможности
ui-options-chatstack = Автоматически объединять одинаковые сообщения чата
ui-options-chatstack-off = Выключено
ui-options-chatstack-single = Только последнее сообщение
ui-options-chatstack-double = Два последних сообщения
ui-options-chatstack-triple = Три последних сообщения

## Настройки звука

ui-options-master-volume = Общая громкость:
ui-options-midi-volume = Громкость MIDI (инструментов):
ui-options-combat-music-volume = Громкость боевой музыки:
ui-options-ambient-music-volume = Громкость фоновой музыки:
ui-options-ambience-volume = Громкость окружающих звуков:
ui-options-lobby-volume = Громкость лобби и завершения раунда:
ui-options-interface-volume = Громкость интерфейса:
ui-options-ambience-max-sounds = Одновременные окружающие звуки:
ui-options-announcer-volume = Громкость объявлений:
ui-options-combat-music = Боевая музыка
ui-options-lobby-music = Музыка лобби и завершения раунда
ui-options-restart-sounds = Звуки перезапуска раунда
ui-options-event-music = Музыка событий
ui-options-announcer-disable-multiple-sounds = Не воспроизводить несколько объявлений одновременно
ui-options-announcer-disable-multiple-sounds-tooltip = Некоторые объявления могут звучать некорректно. Не рекомендуется включать эту настройку.
ui-options-admin-sounds = Воспроизводить звуки администратора
ui-options-volume-label = Громкость
ui-options-volume-percent = { TOSTRING($volume, "P0") }

## Настройки графики

ui-options-show-held-item = Показывать предмет в руке рядом с курсором
ui-options-show-combat-mode-indicators = Показывать индикатор боевого режима рядом с курсором
ui-options-show-offer-mode-indicators = Показывать индикатор предложения предмета рядом с курсором
ui-options-opaque-storage-window = Непрозрачное окно хранилища
ui-options-show-ooc-patron-color = Показывать цвет спонсора в OOC
ui-options-show-looc-on-head = Показывать LOOC-чат над головой персонажа
ui-options-fancy-speech = Показывать имена в облачках речи
ui-options-fancy-name-background = Добавить фон именам в облачках речи
ui-options-enable-color-name = Использовать цвета в именах персонажей
ui-options-colorblind-friendly = Режим для людей с нарушением цветового зрения
ui-options-no-filters = Отключить фильтры зрения видов
ui-options-reduced-motion = Уменьшить движение визуальных эффектов
ui-options-chat-window-opacity = Непрозрачность окна чата
ui-options-chat-window-opacity-percent = { TOSTRING($opacity, "P0") }
ui-options-screen-shake-intensity = Интенсивность тряски экрана
ui-options-screen-shake-percent = { TOSTRING($intensity, "P0") }
ui-options-vsync = Вертикальная синхронизация
ui-options-fullscreen = Полноэкранный режим
ui-options-lighting-label = Качество освещения:
ui-options-lighting-very-low = Очень низкое
ui-options-lighting-low = Низкое
ui-options-lighting-medium = Среднее
ui-options-lighting-high = Высокое
ui-options-scale-label = Масштаб интерфейса:
ui-options-scale-auto = Автоматически ({ TOSTRING($scale, "P0") })
ui-options-scale-75 = 75%
ui-options-scale-100 = 100%
ui-options-scale-125 = 125%
ui-options-scale-150 = 150%
ui-options-scale-175 = 175%
ui-options-scale-200 = 200%
ui-options-hud-theme = Тема HUD:
ui-options-hud-theme-default = По умолчанию
ui-options-hud-theme-plasmafire = Плазменное пламя
ui-options-hud-theme-slimecore = Слизнеядро
ui-options-hud-theme-clockwork = Часовой механизм
ui-options-hud-theme-retro = Ретро
ui-options-hud-theme-minimalist = Минимализм
ui-options-hud-theme-ashen = Пепельная
ui-options-vp-stretch = Растягивать игровую область под размер окна
ui-options-vp-scale = Фиксированный масштаб игровой области: x{ $scale }
ui-options-vp-integer-scaling = Предпочитать целочисленное масштабирование (возможны чёрные полосы и обрезка)
ui-options-vp-integer-scaling-tooltip = Если настройка включена, игровая область при определённых разрешениях
                                        будет масштабироваться целым числом. Текстуры станут чётче, но
                                        сверху и снизу экрана могут появиться чёрные полосы либо
                                        часть игровой области окажется за пределами экрана.
ui-options-vp-vertical-fit = Подгонка игровой области по вертикали
ui-options-vp-vertical-fit-tooltip = Если настройка включена, при подгонке под экран основная игровая область
                                     полностью игнорирует горизонтальную ось. Если экран меньше игровой области,
                                     изображение будет обрезано по горизонтали.
ui-options-vp-low-res = Игровая область с низким разрешением
ui-options-parallax-low-quality = Низкое качество параллакса (фона)
ui-options-fps-counter = Показывать счётчик FPS
ui-options-mood-visual-effects = Включить визуальные эффекты системы настроения
ui-options-vp-width = Ширина игровой области: { $width }
ui-options-hud-layout = Расположение HUD:

## Управление

ui-options-binds-reset-all = Сбросить ВСЕ клавиши
ui-options-binds-explanation = Нажмите, чтобы изменить назначение; щёлкните правой кнопкой, чтобы очистить
ui-options-binds-search = Поиск
ui-options-unbound = Не назначено
ui-options-bind-reset = Сбросить
ui-options-key-prompt = Нажмите клавишу...

ui-options-header-movement = Передвижение
ui-options-header-camera = Камера
ui-options-header-interaction-basic = Основное взаимодействие
ui-options-header-interaction-adv = Расширенное взаимодействие
ui-options-header-ui = Интерфейс
ui-options-header-targeting = Выбор цели
ui-options-header-misc = Разное
ui-options-header-hotbar = Панель быстрого доступа
ui-options-header-shuttle = Шаттл
ui-options-header-map-editor = Редактор карт
ui-options-header-dev = Разработка
ui-options-header-general = Общее

ui-options-hotkey-keymap = Использовать американскую раскладку QWERTY
ui-options-hotkey-toggle-walk = Переключать скорость
ui-options-hotkey-default-walk = По умолчанию ходить пешком

ui-options-function-move-up = Двигаться вверх
ui-options-function-move-left = Двигаться влево
ui-options-function-move-down = Двигаться вниз
ui-options-function-move-right = Двигаться вправо
ui-options-function-walk = Изменить скорость

ui-options-function-camera-rotate-left = Повернуть влево
ui-options-function-camera-rotate-right = Повернуть вправо
ui-options-function-camera-reset = Сбросить поворот
ui-options-function-zoom-in = Приблизить
ui-options-function-zoom-out = Отдалить
ui-options-function-reset-zoom = Сбросить масштаб

ui-options-function-use = Использовать
ui-options-function-use-secondary = Использовать вторичное действие
ui-options-function-alt-use = Альтернативное использование
ui-options-function-wide-attack = Широкая атака
ui-options-function-activate-item-in-hand = Активировать предмет в руке
ui-options-function-alt-activate-item-in-hand = Альтернативно активировать предмет в руке
ui-options-function-activate-item-in-world = Активировать предмет в мире
ui-options-function-alt-activate-item-in-world = Альтернативно активировать предмет в мире
ui-options-function-drop = Выбросить предмет
ui-options-function-examine-entity = Осмотреть
ui-options-function-swap-hands = Сменить руку
ui-options-function-move-stored-item = Переместить хранящийся предмет
ui-options-function-rotate-stored-item = Повернуть хранящийся предмет
ui-options-function-offer-item = Предложить предмет
ui-options-function-save-item-location = Сохранить расположение предмета
ui-options-function-toggle-standing = Переключить положение стоя
ui-options-function-toggle-crawling-under = Переключить ползание под мебелью
ui-options-static-storage-ui = Закрепить окно хранилища на панели быстрого доступа
ui-options-modern-progress-bar = Современная полоса прогресса

ui-options-function-smart-equip-backpack = Быстро положить в рюкзак
ui-options-function-smart-equip-belt = Быстро положить на пояс
ui-options-function-smart-equip-suit-storage = Быстро положить в хранилище костюма
ui-options-function-smart-equip-pocket1 = Быстро положить в карман 1
ui-options-function-smart-equip-pocket2 = Быстро положить в карман 2
ui-options-function-open-backpack = Открыть рюкзак
ui-options-function-open-belt = Открыть пояс
ui-options-function-throw-item-in-hand = Бросить предмет
ui-options-function-try-pull-object = Потянуть объект
ui-options-function-move-pulled-object = Переместить притягиваемый объект
ui-options-function-release-pulled-object = Отпустить объект
ui-options-function-point = Указать на место

ui-options-function-target-head = Целиться в голову
ui-options-function-target-torso = Целиться в туловище
ui-options-function-target-left-arm = Целиться в левую руку
ui-options-function-target-right-arm = Целиться в правую руку
ui-options-function-target-left-leg = Целиться в левую ногу
ui-options-function-target-right-leg = Целиться в правую ногу

ui-options-function-focus-chat-input-window = Перейти к вводу в чат
ui-options-function-focus-local-chat-window = Перейти к IC-чату
ui-options-function-focus-emote = Перейти к чату эмоций
ui-options-function-focus-whisper-chat-window = Перейти к шёпоту
ui-options-function-focus-radio-window = Перейти к радиочату
ui-options-function-focus-looc-window = Перейти к LOOC-чату
ui-options-function-focus-ooc-window = Перейти к OOC-чату
ui-options-function-focus-admin-chat-window = Перейти к административному чату
ui-options-function-focus-dead-chat-window = Перейти к чату мёртвых
ui-options-function-focus-console-chat-window = Перейти к чату консоли
ui-options-function-cycle-chat-channel-forward = Переключить канал вперёд
ui-options-function-cycle-chat-channel-backward = Переключить канал назад
ui-options-function-open-character-menu = Открыть меню персонажа
ui-options-function-open-context-menu = Открыть контекстное меню
ui-options-function-open-crafting-menu = Открыть меню крафта
ui-options-function-open-inventory-menu = Открыть инвентарь
ui-options-function-open-a-help = Открыть обращение к администрации
ui-options-function-open-abilities-menu = Открыть меню действий
ui-options-function-toggle-round-end-summary-window = Показать или скрыть сводку раунда
ui-options-function-open-entity-spawn-window = Открыть меню создания сущностей
ui-options-function-open-sandbox-window = Открыть меню песочницы
ui-options-function-open-tile-spawn-window = Открыть меню создания покрытий
ui-options-function-open-decal-spawn-window = Открыть меню создания декалей
ui-options-function-open-admin-menu = Открыть меню администратора
ui-options-function-open-guidebook = Открыть руководство
ui-options-function-window-close-all = Закрыть все окна
ui-options-function-window-close-recent = Закрыть последнее окно
ui-options-function-show-escape-menu = Открыть или закрыть игровое меню
ui-options-function-escape-context = Закрыть последнее окно или открыть игровое меню

ui-options-function-take-screenshot = Сделать снимок экрана
ui-options-function-take-screenshot-no-ui = Сделать снимок экрана без интерфейса
ui-options-function-toggle-fullscreen = Переключить полноэкранный режим

ui-options-function-editor-place-object = Разместить объект
ui-options-function-editor-cancel-place = Отменить размещение
ui-options-function-editor-grid-place = Разместить на сетке
ui-options-function-editor-line-place = Разместить линию
ui-options-function-editor-rotate-object = Повернуть
ui-options-function-editor-flip-object = Отразить
ui-options-function-editor-copy-object = Копировать
ui-options-function-mapping-enable-pick = Выбрать объект или покрытие
ui-options-function-mapping-enable-decal-pick = Выбрать декаль
ui-options-function-mapping-enable-delete = Удалить объект

ui-options-function-show-debug-console = Открыть консоль
ui-options-function-show-debug-monitors = Показать отладочные мониторы
ui-options-function-inspect-entity = Исследовать сущность
ui-options-function-hide-ui = Скрыть интерфейс

ui-options-function-hotbar1 = Ячейка панели быстрого доступа 1
ui-options-function-hotbar2 = Ячейка панели быстрого доступа 2
ui-options-function-hotbar3 = Ячейка панели быстрого доступа 3
ui-options-function-hotbar4 = Ячейка панели быстрого доступа 4
ui-options-function-hotbar5 = Ячейка панели быстрого доступа 5
ui-options-function-hotbar6 = Ячейка панели быстрого доступа 6
ui-options-function-hotbar7 = Ячейка панели быстрого доступа 7
ui-options-function-hotbar8 = Ячейка панели быстрого доступа 8
ui-options-function-hotbar9 = Ячейка панели быстрого доступа 9
ui-options-function-hotbar0 = Ячейка панели быстрого доступа 0
ui-options-function-hotbarshift1 = Ячейка панели быстрого доступа Shift+1
ui-options-function-hotbarshift2 = Ячейка панели быстрого доступа Shift+2
ui-options-function-hotbarshift3 = Ячейка панели быстрого доступа Shift+3
ui-options-function-hotbarshift4 = Ячейка панели быстрого доступа Shift+4
ui-options-function-hotbarshift5 = Ячейка панели быстрого доступа Shift+5
ui-options-function-hotbarshift6 = Ячейка панели быстрого доступа Shift+6
ui-options-function-hotbarshift7 = Ячейка панели быстрого доступа Shift+7
ui-options-function-hotbarshift8 = Ячейка панели быстрого доступа Shift+8
ui-options-function-hotbarshift9 = Ячейка панели быстрого доступа Shift+9
ui-options-function-hotbarshift0 = Ячейка панели быстрого доступа Shift+0
ui-options-function-loadout1 = Набор панели быстрого доступа 1
ui-options-function-loadout2 = Набор панели быстрого доступа 2
ui-options-function-loadout3 = Набор панели быстрого доступа 3
ui-options-function-loadout4 = Набор панели быстрого доступа 4
ui-options-function-loadout5 = Набор панели быстрого доступа 5
ui-options-function-loadout6 = Набор панели быстрого доступа 6
ui-options-function-loadout7 = Набор панели быстрого доступа 7
ui-options-function-loadout8 = Набор панели быстрого доступа 8
ui-options-function-loadout9 = Набор панели быстрого доступа 9
ui-options-function-loadout0 = Набор панели быстрого доступа 0
ui-options-function-loadoutshift1 = Набор панели быстрого доступа Shift+1
ui-options-function-loadoutshift2 = Набор панели быстрого доступа Shift+2
ui-options-function-loadoutshift3 = Набор панели быстрого доступа Shift+3
ui-options-function-loadoutshift4 = Набор панели быстрого доступа Shift+4
ui-options-function-loadoutshift5 = Набор панели быстрого доступа Shift+5
ui-options-function-loadoutshift6 = Набор панели быстрого доступа Shift+6
ui-options-function-loadoutshift7 = Набор панели быстрого доступа Shift+7
ui-options-function-loadoutshift8 = Набор панели быстрого доступа Shift+8
ui-options-function-loadoutshift9 = Набор панели быстрого доступа Shift+9
ui-options-function-loadoutshift0 = Набор панели быстрого доступа Shift+0

ui-options-function-shuttle-strafe-up = Движение шаттла вверх
ui-options-function-shuttle-strafe-right = Движение шаттла вправо
ui-options-function-shuttle-strafe-left = Движение шаттла влево
ui-options-function-shuttle-strafe-down = Движение шаттла вниз
ui-options-function-shuttle-rotate-left = Повернуть шаттл влево
ui-options-function-shuttle-rotate-right = Повернуть шаттл вправо
ui-options-function-shuttle-brake = Тормозить шаттл

## Сетевые настройки

ui-options-net-predict = Клиентское предсказание

ui-options-net-interp-ratio = Размер буфера состояний
ui-options-net-interp-ratio-tooltip = Увеличение этого значения обычно повышает устойчивость игры
                                      к потере пакетов от сервера к клиенту, однако при этом
                                      немного увеличивает задержку и требует от клиента
                                      предсказывать больше будущих тактов.

ui-options-net-predict-tick-bias = Смещение тактов предсказания
ui-options-net-predict-tick-bias-tooltip = Увеличение этого значения обычно повышает устойчивость игры
                                           к потере пакетов от клиента к серверу, однако при этом
                                           немного увеличивает задержку и требует от клиента
                                           предсказывать больше будущих тактов.

ui-options-net-pvs-spawn = Лимит появления сущностей PVS
ui-options-net-pvs-spawn-tooltip = Ограничивает скорость, с которой сервер отправляет клиенту
                                       сведения о новых сущностях. Уменьшение значения может
                                       снизить рывки при появлении сущностей, но вызвать их внезапное появление.

ui-options-net-pvs-entry = Лимит сущностей PVS
ui-options-net-pvs-entry-tooltip = Ограничивает скорость, с которой сервер отправляет клиенту
                                       сведения о новых видимых сущностях. Уменьшение значения
                                       может снизить рывки, но вызвать внезапное появление объектов.

ui-options-net-pvs-leave = Скорость удаления сущностей PVS
ui-options-net-pvs-leave-tooltip = Ограничивает скорость, с которой клиент удаляет сущности,
                                       вышедшие из поля зрения. Уменьшение значения может снизить
                                       рывки при перемещении, но иногда приводит к ошибкам предсказания
                                       и другим проблемам.

## Команда открытия окна настроек

cmd-options-desc = Открывает меню настроек, при необходимости выбирая определённую вкладку.
cmd-options-help = Использование: options [вкладка]

## Настройки боя

ui-options-function-look-up = Смотреть вверх / прицелиться
ui-options-function-auto-get-up = Автоматически вставать после падения
ui-options-function-hold-look-up = Удерживать клавишу для прицеливания

ui-options-hud-layout-separated = Раздельный (классический)
ui-options-hud-layout-overlay = Объединённый (общий экран)
