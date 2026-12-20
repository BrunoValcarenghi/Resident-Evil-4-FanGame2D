depth = variable_global_exists("max_depth") ? (global.max_depth - 1) : -10001;

// Fixa a resolucao do Draw GUI em 640x360 (independente do zoom da camera)
display_set_gui_size(640, 360);
