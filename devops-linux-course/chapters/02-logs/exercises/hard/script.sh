#!/bin/bash

# trouver les procesus zombies
ps aux | awk '$8=="Z" {print $2, $11}'

# Pour les tuer (le parent doit etre tué)
zombie_pids=$(ps aux | awk '$8=="Z" {print $2}')
for pid in $zombie_pids; do
    parent_pid=$(ps -o ppid= -p $pid | tr -d '')
    echo "Killing parent $parent_pid of zombie $pid"
    kill -9 $parent_pid
done