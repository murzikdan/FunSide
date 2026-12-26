reagent-effect-condition-guidebook-total-damage =
    { $max ->
        [2147483648] у цели не менее {NATURALFIXED($min, 2)} единиц суммарного урона
        *[other] { $min ->
                    [0] у цели не более {NATURALFIXED($max, 2)} единиц суммарного урона
                    *[other] у цели от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} единиц суммарного урона
                 }
    }

reagent-effect-condition-guidebook-total-hunger =
    { $max ->
        [2147483648] уровень голода цели не менее {NATURALFIXED($min, 2)}
        *[other] { $min ->
                    [0] уровень голода цели не более {NATURALFIXED($max, 2)}
                    *[other] уровень голода цели от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)}
                 }
    }

reagent-effect-condition-guidebook-reagent-threshold =
    { $max ->
        [2147483648] содержится не менее {NATURALFIXED($min, 2)} ед. {$reagent}
        *[other] { $min ->
                    [0] содержится не более {NATURALFIXED($max, 2)} ед. {$reagent}
                    *[other] содержится от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} ед. {$reagent}
                 }
    }

reagent-effect-condition-guidebook-mob-state-condition =
    существо находится в состоянии «{ $state }»

reagent-effect-condition-guidebook-job-condition =
    должность цели — { $job }

reagent-effect-condition-guidebook-solution-temperature =
    температура раствора { $max ->
            [2147483648] не ниже {NATURALFIXED($min, 2)} K
            *[other] { $min ->
                        [0] не выше {NATURALFIXED($max, 2)} K
                        *[other] находится в диапазоне от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} K
                     }
    }

reagent-effect-condition-guidebook-body-temperature =
    температура тела { $max ->
            [2147483648] не ниже {NATURALFIXED($min, 2)} K
            *[other] { $min ->
                        [0] не выше {NATURALFIXED($max, 2)} K
                        *[other] находится в диапазоне от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} K
                     }
    }

reagent-effect-condition-guidebook-organ-type =
    орган, отвечающий за метаболизм, { $shouldhave ->
                                [true] является
                                *[false] не является
                           } органом {$name}

reagent-effect-condition-guidebook-has-tag =
    у цели { $invert ->
                 [true] отсутствует
                 *[false] есть
                } метка {$tag}

reagent-effect-condition-guidebook-blood-reagent-threshold =
    { $max ->
        [2147483648] в крови содержится не менее {NATURALFIXED($min, 2)} ед. {$reagent}
        *[other] { $min ->
                    [0] в крови содержится не более {NATURALFIXED($max, 2)} ед. {$reagent}
                    *[other] в крови содержится от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} ед. {$reagent}
                 }
    }

reagent-effect-condition-guidebook-this-reagent = этого реагента
