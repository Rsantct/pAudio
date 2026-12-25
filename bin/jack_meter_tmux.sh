#!/bin/bash

# Ejemplo para monitorizar las salidas de 2 vías conectadas 
# en los 4 últimos canales de la interfaz de audio
# Adaptar el script según necesidades.

# Hay que disponer un terminal suficientemente alto y pasar -x -y a tmux
# para que use el tamaño real en lugar de default-size 80x24

COLS="${COLUMNS:-$(tput cols 2>/dev/null || echo 139)}"
ROWS="${LINES:-$(tput lines 2>/dev/null || echo 69)}"

tmux kill-session -t METERS_OUT 1>/dev/null 2&>1

tmux new-session -d -s METERS_OUT \
-x "$COLS" -y "$ROWS"   'jack_meter cpal_client_out:out_2'
tmux split-window -v    'jack_meter cpal_client_out:out_3'
tmux split-window -v    'jack_meter cpal_client_out:out_4'
tmux split-window -v    'jack_meter cpal_client_out:out_5'
tmux select-layout even-vertical
tmux attach -t METERS_OUT
