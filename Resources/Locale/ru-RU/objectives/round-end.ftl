objectives-round-end-result = {$count ->
    [one] Был {$count} {$agent}.
   *[other] Было {$count} {MAKEPLURAL($agent)}.
}

objectives-round-end-result-in-custody = Под стражей находилось {$custody} из {$count} {MAKEPLURAL($agent)}.

objectives-player-user-named = [color=White]{$name}[/color] ([color=gray]{$user}[/color])
objectives-player-named = [color=White]{$name}[/color]

objectives-no-objectives = {$custody}{$title} был {$agent}.
objectives-with-objectives = {$custody}{$title} был {$agent} со следующими целями:

objectives-objective-success = {$objective} | [color={$markupColor}]Успех![/color]
objectives-objective-fail = {$objective} | [color={$markupColor}]Провал![/color] ({$progress}%)

objectives-in-custody = [bold][color=red]| ПОД СТРАЖЕЙ | [/color][/bold]
