#!/bin/bash

sleep 1200 &
pid=$! # Store the PID of the last background process

echo "PID du slep : $pid"

parent_pid=$(ps -p $pid -o ppid= |tr -d ' ')
echo "PID du parent : $parent_pid"
