reagent-effect-condition-guidebook-stamina-damage-threshold =
    { $max ->
        [2147483648] у цели не менее {NATURALFIXED($min, 2)} единиц урона выносливости
        *[other] { $min ->
                    [0] у цели не более {NATURALFIXED($max, 2)} единиц урона выносливости
                    *[other] у цели от {NATURALFIXED($min, 2)} до {NATURALFIXED($max, 2)} единиц урона выносливости
                 }
    }

reagent-effect-condition-guidebook-unique-bloodstream-chem-threshold =
    { $max ->
        [2147483648] { $min ->
                        [1] в организме есть не менее {$min} единицы реагента
                        *[other] в организме есть не менее {$min} единиц реагента
                     }
        [1] { $min ->
               [0] в организме есть не более {$max} единицы реагента
               *[other] в организме есть от {$min} до {$max} единиц реагента
            }
        *[other] { $min ->
                    [-1] в организме есть не более {$max} единиц реагента
                    *[other] в организме есть от {$min} до {$max} единиц реагента
                 }
    }

reagent-effect-condition-guidebook-typed-damage-threshold =
    { $inverse ->
        [true] у цели не более
        *[false] у цели не менее
    } {$changes} ед. урона
