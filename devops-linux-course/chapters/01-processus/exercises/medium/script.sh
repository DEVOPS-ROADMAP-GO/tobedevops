#!/bin/bash
echo "voici sont les 5 processus qui consoment plus de RAM" 
ps aux --sort=-%mem | head -6
echo "fin du program"
