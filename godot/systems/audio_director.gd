extends Node

signal leitmotif_changed(leitmotif_id: String)

var current_leitmotif: String = ""

func play_leitmotif(leitmotif_id: String) -> void:
	if leitmotif_id == "" or leitmotif_id == current_leitmotif:
		return
	current_leitmotif = leitmotif_id
	leitmotif_changed.emit(leitmotif_id)
	# Hook for spatial/adaptive traditional Indian stems (Bansuri, Veena, Mridangam, Shankh)
