-create-3rd-person =
    { $chance ->
        [1] Создаёт
        *[other] создаёт
    }

-cause-3rd-person =
    { $chance ->
        [1] Вызывает
        *[other] вызывает
    }

-satiate-3rd-person =
    { $chance ->
        [1] Утоляет
        *[other] утоляет
    }

reagent-effect-guidebook-create-entity-reaction-effect =
    { $chance ->
        [1] Создаёт
        *[other] создаёт
    } { $amount ->
        [1] {INDEFINITE($entname)}
        *[other] {$amount} {MAKEPLURAL($entname)}
    }

reagent-effect-guidebook-explosion-reaction-effect =
    { $chance ->
        [1] Вызывает
        *[other] вызывает
    } взрыв

reagent-effect-guidebook-emp-reaction-effect =
    { $chance ->
        [1] Вызывает
        *[other] вызывает
    } электромагнитный импульс

reagent-effect-guidebook-foam-area-reaction-effect =
    { $chance ->
        [1] Создаёт
        *[other] создаёт
    } большое количество пены

reagent-effect-guidebook-smoke-area-reaction-effect =
    { $chance ->
        [1] Создаёт
        *[other] создаёт
    } большое количество дыма

reagent-effect-guidebook-satiate-thirst =
    { $chance ->
        [1] Утоляет
        *[other] утоляет
    } { $relative ->
        [1] жажду в обычной степени
        *[other] thirst at {NATURALFIXED($relative, 3)}x the average rate
    }

reagent-effect-guidebook-satiate-hunger =
    { $chance ->
        [1] Утоляет
        *[other] утоляет
    } { $relative ->
        [1] голод в обычной степени
        *[other] hunger at {NATURALFIXED($relative, 3)}x the average rate
    }

reagent-effect-guidebook-health-change =
    { $chance ->
        [1] { $исцеляетsorнаноситs ->
                [исцеляетs] Исцеляет
                [наноситs] Наносит
                *[both] изменяет здоровье на
             }
        *[other] { $исцеляетsorнаноситs ->
                    [исцеляетs] исцеляет
                    [наноситs] наносит
                    *[both] изменяет здоровье на
                 }
    } { $changes }

reagent-effect-guidebook-status-effect =
    { $type ->
        [добавляет]   { $chance ->
                    [1] Вызывает
                    *[other] вызывает
                } {LOC($key)} минимум на {NATURALFIXED($time, 3)} {MANY("second", $time)} с накоплением
        *[устанавливает]  { $chance ->
                    [1] Вызывает
                    *[other] вызывает
                } {LOC($key)} минимум на {NATURALFIXED($time, 3)} {MANY("second", $time)} без накопления
        [удаляет]{ $chance ->
                    [1] Удаляет
                    *[other] удаляет
                } {NATURALFIXED($time, 3)} {MANY("second", $time)} of {LOC($key)}
    }

reagent-effect-guidebook-activate-artifact =
    { $chance ->
        [1] Пытается
        *[other] пытается
    } активировать артефакт

reagent-effect-guidebook-set-solution-temperature-effect =
    { $chance ->
        [1] Устанавливает
        *[other] устанавливает
    } температуру раствора ровно до {NATURALFIXED($temperature, 2)}k

reagent-effect-guidebook-adjust-solution-temperature-effect =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Удаляет
            }
        *[other]
            { $deltasign ->
                [1] добавляет
                *[-1] удаляет
            }
    } тепла { $deltasign ->
                [1] to
                *[-1] from
           } раствор, пока он не достигнет { $deltasign ->
                [1] не более {NATURALFIXED($maxtemp, 2)}k
                *[-1] не менее {NATURALFIXED($mintemp, 2)}k
            }

reagent-effect-guidebook-adjust-reagent-reagent =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Удаляет
            }
        *[other]
            { $deltasign ->
                [1] добавляет
                *[-1] удаляет
            }
    } {NATURALFIXED($amount, 2)}u of {$reagent} { $deltasign ->
        [1] to
        *[-1] from
    } the solution

reagent-effect-guidebook-adjust-reagent-group =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Удаляет
            }
        *[other]
            { $deltasign ->
                [1] добавляет
                *[-1] удаляет
            }
    } {NATURALFIXED($amount, 2)}u реагентов из группы {$group} { $deltasign ->
            [1] to
            *[-1] from
        } the solution

reagent-effect-guidebook-adjust-temperature =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Удаляет
            }
        *[other]
            { $deltasign ->
                [1] добавляет
                *[-1] удаляет
            }
    } {POWERJOULES($amount)} тепла { $deltasign ->
            [1] to
            *[-1] from
        } тело, в котором находится вещество

reagent-effect-guidebook-chem-cause-disease =
    { $chance ->
        [1] Вызывает
        *[other] вызывает
    } болезнь { $disease }

reagent-effect-guidebook-chem-cause-random-disease =
    { $chance ->
        [1] Вызывает
        *[other] вызывает
    } болезни { $болезни }

reagent-effect-guidebook-jittering =
    { $chance ->
        [1] Вызывает
        *[other] вызывает
    } дрожь

reagent-effect-guidebook-chem-clean-bloodstream =
    { $chance ->
        [1] Очищает
        *[other] очищает
    } кровоток от других химикатов

reagent-effect-guidebook-cure-disease =
    { $chance ->
        [1] Излечивает
        *[other] излечивает
    } болезни

reagent-effect-guidebook-cure-eye-damage =
    { $chance ->
        [1] { $deltasign ->
                [1] Наносит
                *[-1] Исцеляет
            }
        *[other]
            { $deltasign ->
                [1] наносит
                *[-1] исцеляет
            }
    } повреждение глаз

reagent-effect-guidebook-chem-vomit =
    { $chance ->
        [1] Вызывает
        *[other] вызывает
    } рвоту

reagent-effect-guidebook-create-gas =
    { $chance ->
        [1] Создаёт
        *[other] создаёт
    } { $моль } { $моль ->
        [1] моль
        *[other] моль
    } of { $gas }

reagent-effect-guidebook-drunk =
    { $chance ->
        [1] Вызывает
        *[other] вызывает
    } опьянение

reagent-effect-guidebook-electrocute =
    { $chance ->
        [1] Бьёт током
        *[other] бьёт током
    } организм for {NATURALFIXED($time, 3)} {MANY("second", $time)}

reagent-effect-guidebook-extinguish-reaction =
    { $chance ->
        [1] Тушит
        *[other] тушит
    } огонь

reagent-effect-guidebook-flammable-reaction =
    { $chance ->
        [1] Повышает
        *[other] повышает
    } воспламеняемость

reagent-effect-guidebook-ignite =
    { $chance ->
        [1] Поджигает
        *[other] поджигает
    } организм

reagent-effect-guidebook-make-sentient =
    { $chance ->
        [1] Делает
        *[other] делает
    } организм разумным

reagent-effect-guidebook-make-polymorph =
    { $chance ->
        [1] Превращает
        *[other] превращает
    } организм в { $entityname }

reagent-effect-guidebook-modify-bleed-amount =
    { $chance ->
        [1] { $deltasign ->
                [1] Вызывает
                *[-1] Уменьшает
            }
        *[other] { $deltasign ->
                    [1] вызывает
                    *[-1] уменьшает
                 }
    } кровотечение

reagent-effect-guidebook-modify-blood-level =
    { $chance ->
        [1] { $deltasign ->
                [1] Повышает
                *[-1] Понижает
            }
        *[other] { $deltasign ->
                    [1] повышает
                    *[-1] понижает
                 }
    } уровень крови

reagent-effect-guidebook-paralyze =
    { $chance ->
        [1] Парализует
        *[other] парализует
    } организм минимум на {NATURALFIXED($time, 3)} {MANY("second", $time)}

reagent-effect-guidebook-movespeed-modifier =
    { $chance ->
        [1] Изменяет
        *[other] изменяет
    } скорость передвижения на {NATURALFIXED($walkspeed, 3)}x минимум на {NATURALFIXED($time, 3)} {MANY("second", $time)}

reagent-effect-guidebook-reset-narcolepsy =
    { $chance ->
        [1] Временно предотвращает
        *[other] временно предотвращает
    } приступ нарколепсии

reagent-effect-guidebook-wash-cream-pie-reaction =
    { $chance ->
        [1] Смывает
        *[other] смывает
    } кремовый пирог с лица

reagent-effect-guidebook-cure-zombie-infection =
    { $chance ->
        [1] Излечивает
        *[other] излечивает
    } текущую зомби-инфекцию

reagent-effect-guidebook-cause-zombie-infection =
    { $chance ->
        [1] Заражает
        *[other] заражает
    } существо зомби-инфекцией

reagent-effect-guidebook-innoculate-zombie-infection =
    { $chance ->
        [1] Излечивает
        *[other] излечивает
    } текущую зомби-инфекцию, и даёт иммунитет к будущим заражениям

reagent-effect-guidebook-reduce-rotting =
    { $chance ->
        [1] Восстанавливает
        *[other] восстанавливает
    } {NATURALFIXED($time, 3)} {MANY("second", $time)} гниения

reagent-effect-guidebook-missing =
    { $chance ->
        [1] Вызывает
        *[other] вызывает
    } неизвестный эффект: его описание ещё не добавлено

reagent-effect-guidebook-change-glimmer-reaction-effect =
    { $chance ->
        [1] Изменяет
        *[other] изменяет
    } уровень мерцания на {$count} points

reagent-effect-guidebook-chem-remove-psionic =
    { $chance ->
        [1] Удаляет
        *[other] удаляет
    } псионические способности

reagent-effect-guidebook-chem-reroll-psionic =
    { $chance ->
        [1] Даёт
        *[other] даёт
    } шанс получить другую псионическую способность

reagent-effect-guidebook-add-moodlet =
    Изменяет настроение на {$amount}
    { $timeout ->
        [0] неограниченно
        *[other] for {$timeout} секунд
    }

reagent-effect-guidebook-remove-moodlet =
    Удаляет эффект настроения « {$name} ».

reagent-effect-guidebook-purge-moodlets =
    Удаляет все активные временные эффекты настроения.

reagent-effect-guidebook-purify-evil = Purifies evil powers
reagent-effect-guidebook-plant-diethylamine =
    { $chance ->
        [1] Повышает
        *[other] повышает
    } продолжительность жизни растения и/или его базовое здоровье (для каждого эффекта шанс 10%)

reagent-effect-guidebook-plant-robust-harvest =
    { $chance ->
        [1] Повышает
        *[other] повышает
    } силу растения на {$повышает} до максимума {$limit}. При достижении этой силы растение теряет семена. Порог: {$seedlesstreshold}. Попытка увеличить силу выше {$limit} может с вероятностью 10% снизить урожайность

reagent-effect-guidebook-plant-seeds-add =
    { $chance ->
        [1] Восстанавливает
        *[other] восстанавливает
    } семена растения

reagent-effect-guidebook-plant-seeds-remove =
    { $chance ->
        [1] Удаляет эффект настроения «
        *[other] удаляет the
    } семена растения

reagent-effect-guidebook-stamina-change =
    { $chance ->
        [1] { $deltasign ->
                [-1] Повышает
                *[1] Понижает
            }
        *[other] { $deltasign ->
                    [-1] повышает
                    *[1] decrease
                 }
    } выносливость на {$amount} points

reagent-effect-guidebook-add-to-chemicals =
    { $chance ->
        [1] { $deltasign ->
                [1] Добавляет
                *[-1] Удаляет
            }
        *[other]
            { $deltasign ->
                [1] добавляет
                *[-1] удаляет
            }
    } {NATURALFIXED($amount, 2)}u of {$reagent} { $deltasign ->
        [1] to
        *[-1] from
    } the solution

reagent-effect-guidebook-chem-restorereroll-psionic =
    { $chance ->
        [1] Restores
        *[other] restore
    } способность получать пользу от реагентов, раскрывающих разум

reagent-effect-guidebook-crit-modifier =
    { $deltasign ->
        [-1] Понижает
       *[1] Повышает
    } порог критического состояния на {$amount} points
