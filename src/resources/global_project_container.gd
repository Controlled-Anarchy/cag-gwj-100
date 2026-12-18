class_name GlobalProjectContainer
extends Resource

@export var projects: Array[DayProjectContainer] = []

func get_projects_for_cycle(cycle: int) -> Array[Project]:
    return projects[cycle - 1].projects