ent-SpawnPointGhostBlob = спавнер блоба
    .suffix = ОТЛАДКА, спавнер призрачной роли
    .desc = { ent-MarkerBase.desc }
ent-MobBlobPod = отросток блоба
    .desc = Обычный боец блоба.
ent-MobBlobBlobbernaut = блоббернавт
    .desc = Элитный боец блоба.
ent-BaseBlob = базовый блоб.
    .desc = { "" }
ent-NormalBlobTile = обычная клетка блоба
    .desc = Обычная часть блоба, необходимая для создания более продвинутых клеток.
ent-CoreBlobTile = ядро блоба
    .desc = Важнейший орган блоба. Уничтожение ядра останавливает заражение.
ent-FactoryBlobTile = фабрика блоба
    .desc = Со временем создаёт отростки блоба и блоббернавтов.
ent-ResourceBlobTile = ресурсный блоб
    .desc = Производит ресурсы для блоба.
ent-NodeBlobTile = узел блоба
    .desc = Миниатюрная версия ядра, позволяющая размещать вокруг себя особые клетки блоба.
ent-StrongBlobTile = прочная клетка блоба
    .desc = Укреплённая версия обычной клетки. Не пропускает воздух и защищает от физического урона.
ent-ReflectiveBlobTile = отражающие клетки блоба
    .desc = Отражают лазеры, но хуже защищают от физического урона.
    .desc = { "" }
objective-issuer-blob = блоб


ghost-role-information-blobbernaut-name = блоббернавт
ghost-role-information-blobbernaut-description = Вы — блоббернавт. Защищайте ядро блоба.

ghost-role-information-blob-name = блоб
ghost-role-information-blob-description = Вы — заражение блобом. Поглотите станцию.

roles-antag-blob-name = блоб
roles-antag-blob-objective = Достигните критической массы.

guide-entry-blob = Блоб

# Popups
blob-target-normal-blob-invalid = Неверный тип блоба. Выберите обычный блоб.
blob-target-factory-blob-invalid = Неверный тип блоба. Выберите фабрику блоба.
blob-target-node-blob-invalid = Неверный тип блоба. Выберите узел блоба.
blob-target-close-to-resource = Слишком близко к другому ресурсному блобу.
blob-target-nearby-not-node = Поблизости нет узла или ресурсного блоба.
blob-target-close-to-node = Слишком близко к другому узлу.
blob-target-already-produce-blobbernaut = Эта фабрика уже произвела блоббернавта.
blob-cant-split = Нельзя разделить ядро блоба.
blob-not-have-nodes = У вас нет узлов.
blob-not-enough-resources = Недостаточно ресурсов.
blob-help = Вам может помочь только Бог.
blob-swap-chem = В разработке.
blob-mob-attack-blob = Нельзя атаковать блоба.
blob-get-resource = +{ $point }
blob-spent-resource = -{ $point }
blobberaut-not-on-blob-tile = Вы умираете, находясь не на клетках блоба.
carrier-blob-alert = До превращения осталось { $second } сек.
blob-core-under-attack = Ваше ядро атакуют!

blob-mob-zombify-second-start = { $pod } начинает превращать вас в зомби.
blob-mob-zombify-third-start = { $pod } начинает превращать { $target } в зомби.

blob-mob-zombify-second-end = { $pod } превращает вас в зомби.
blob-mob-zombify-third-end = { $pod } превращает { $target } в зомби.

blobberaut-factory-destroy = фабрика уничтожена
blob-target-already-connected = уже соединено


# UI
blob-chem-swap-ui-window-name = Смена химического состава
blob-chem-reactivespines-info = Реактивные шипы
                                Наносят 25 физического урона.
blob-chem-blazingoil-info = Пылающее масло
                            Наносит 15 урона ожогами и поджигает цели.
                            Делает вас уязвимым к воде.
blob-chem-regenerativemateria-info = Регенеративная материя
                                    Наносит 6 физического урона и 15 урона токсинами.
                                    Ядро блоба восстанавливает здоровье в 10 раз быстрее обычного и создаёт 1 дополнительный ресурс.
blob-chem-explosivelattice-info = Взрывная решётка
                                    Наносит 5 урона ожогами и взрывает цель, нанося 10 физического урона.
                                    Споры взрываются после смерти.
                                    Вы получаете иммунитет к взрывам.
                                    Вы получаете на 50% больше урона от ожогов и электричества.
blob-chem-electromagneticweb-info = Электромагнитная сеть
                                    Наносит 20 урона ожогами; при атаке с вероятностью 20% вызывает импульс ЭМИ.
                                    При уничтожении клетки блоба вызывают импульс ЭМИ.
                                    Вы получаете на 25% больше физического урона и урона от жара.

blob-alert-out-off-station = Блоб был удалён, поскольку обнаружен за пределами станции!

# Announcment
blob-alert-recall-shuttle = Нельзя отправить аварийный шаттл, пока на станции присутствует биологическая угроза пятого уровня.
blob-alert-detect = На борту станции подтверждена вспышка биологической угрозы пятого уровня. Весь персонал обязан локализовать заражение.
blob-alert-critical = Критический уровень биологической угрозы. На станцию отправлены коды ядерной аутентификации. Центральное командование приказывает оставшемуся персоналу активировать механизм самоуничтожения.
blob-alert-critical-NoNukeCode = Критический уровень биологической угрозы. Центральное командование приказывает оставшемуся персоналу укрыться и ожидать спасения.

# Actions
blob-create-factory-action-name = Создать фабрику блоба (40)
blob-create-factory-action-desc = Превращает выбранный обычный блоб в фабрику, способную производить различных миньонов блоба, если поблизости есть узел или ядро.
blob-create-storage-action-name = Создать хранилище блоба (50)
blob-create-storage-action-desc = Превращает выбранный обычный блоб в хранилище, увеличивающее максимальный запас ресурсов блоба.
blob-create-turret-action-name = Создать турель блоба (75)
blob-create-turret-action-desc = Превращает выбранный обычный блоб в турель, стреляющую во врагов малыми спорами за ресурсы.
blob-create-resource-action-name = Разместить ресурсный блоб (60)
blob-create-resource-action-desc = Превращает выбранный обычный блоб в ресурсный. Он будет производить ресурсы, если расположен рядом с ядром или узлом.
blob-create-node-action-name = Разместить узел блоба (50)
blob-create-node-action-desc = Превращает выбранный обычный блоб в узел.
                                Узел активирует эффекты фабрик и ресурсных блобов, лечит другие клетки и медленно расширяется, разрушая стены и создавая обычные клетки блоба.
blob-produce-blobbernaut-action-name = Создать блоббернавта (60)
blob-produce-blobbernaut-action-desc = Создаёт блоббернавта на выбранной фабрике. Каждая фабрика может сделать это только один раз. Блоббернавт получает урон вне клеток блоба и лечится рядом с узлами.
blob-split-core-action-name = Разделить ядро (400)
blob-split-core-action-desc = Можно сделать только один раз. Превращает выбранный узел в самостоятельное ядро, которое будет действовать независимо.
blob-swap-core-action-name = Переместить ядро (200)
blob-swap-core-action-desc = Меняет местами расположение вашего ядра и выбранного узла.
blob-teleport-to-core-action-name = Прыгнуть к ядру (0)
blob-teleport-to-core-action-desc = Телепортирует вас к ядру блоба.
blob-teleport-to-node-action-name = Прыгнуть к узлу (0)
blob-teleport-to-node-action-desc = Телепортирует вас к случайному узлу блоба.
blob-help-action-name = Помощь
blob-help-action-desc = Показывает основную информацию об игре за блоба.
blob-swap-chem-action-name = Сменить химический состав (70)
blob-swap-chem-action-desc = Позволяет сменить текущий химический состав.
blob-carrier-transform-to-blob-action-name = Превратиться в блоба
blob-carrier-transform-to-blob-action-desc = Мгновенно уничтожает ваше тело и создаёт ядро блоба. Обязательно стойте на напольной плитке, иначе просто исчезнете.
blob-downgrade-action-name = Понизить блоба (0)
blob-downgrade-action-desc = Превращает выбранную клетку обратно в обычный блоб, чтобы установить другой тип клетки.

# Ghost role
blob-carrier-role-name = Носитель блоба
blob-carrier-role-desc = Существо, заражённое блобом.
blob-carrier-role-rules = Вы — антагонист. Через 10 минут вы превратитесь в блоба.
                        Используйте это время, чтобы найти безопасное место на станции. Помните, что сразу после превращения вы будете очень слабы.
blob-carrier-role-greeting = Вы — носитель блоба. Найдите укромное место на станции и превратитесь в блоба. Превратите станцию в единую массу, а её обитателей — в своих слуг. Мы все — блобы.

# Verbs
blob-pod-verb-zombify = Обратить в зомби
blob-verb-upgrade-to-strong = Улучшить до прочного блоба
blob-verb-upgrade-to-reflective = Улучшить до отражающего блоба
blob-verb-remove-blob-tile = Удалить блоба

# Alerts
blob-resource-alert-name = Ресурсы ядра
blob-resource-alert-desc = Ресурсы, производимые ядром и ресурсными блобами. Используйте их для расширения и создания особых клеток.
blob-health-alert-name = Здоровье ядра
blob-health-alert-desc = Здоровье вашего ядра. Вы умрёте, если оно достигнет нуля.

# Greeting
blob-role-greeting =
    Вы — блоб, паразитическое космическое существо, способное уничтожать целые станции.
        Ваша цель — выжить и вырасти как можно больше.
    	Вы почти неуязвимы к физическому урону, но жар всё ещё может навредить вам.
        Используйте Alt+ЛКМ, чтобы улучшать обычные клетки блоба до прочных, а прочные — до отражающих.
    	Не забывайте размещать ресурсные блобы для производства ресурсов.
        Помните: ресурсные блобы и фабрики работают только рядом с узлами или ядрами.
blob-zombie-greeting = Вас заразила и оживила спора блоба. Теперь вы должны помочь блобу захватить станцию.

# End round
blob-round-end-result =
    { $blobCount ->
        [one] Произошло одно заражение блобом.
        *[other] Количество блобов: {$blobCount}.
    }

blob-user-was-a-blob = [color=gray]{$user}[/color] был блобом.
blob-user-was-a-blob-named = [color=White]{$name}[/color] ([color=gray]{$user}[/color]) был блобом.
blob-was-a-blob-named = [color=White]{$name}[/color] был блобом.

blob-objective-percentage = До победы захвачено [color=White]{ $progress }%[/color].
blob-end-victory = [color=Red]Блоб(ы) успешно поглотили станцию![/color]
blob-end-fail = [color=Green]Блоб(ы) не смогли поглотить станцию.[/color]
blob-end-fail-progress = Все блобы захватили [color=Yellow]{ $progress }%[/color] территории до победы.

preset-blob-objective-issuer-blob = [color=#33cc00]Блоб[/color]

blob-user-was-a-blob-with-objectives = [color=gray]{$user}[/color] был блобом:
blob-user-was-a-blob-with-objectives-named = [color=White]{$name}[/color] ([color=gray]{$user}[/color]) был блобом:
blob-was-a-blob-with-objectives-named = [color=White]{$name}[/color] был блобом:

# Objectivies
objective-condition-blob-capture-title = Захватить станцию
objective-condition-blob-capture-description = Ваша единственная цель — захватить всю станцию. Необходимо иметь не менее {$count} клеток блоба.
objective-condition-success = { $condition } | [color={ $markupColor }]Успех![/color]
objective-condition-fail = { $condition } | [color={ $markupColor }]Провал![/color] ({ $progress }%)

# Radio names
speak-vv-blob = Блоб
speak-vv-blob-core = Ядро блоба

# Language
language-Blob-name = Блоб
chat-language-Blob-name = Блоб
language-Blob-description = Блиб боб! Блоб-блоб!
