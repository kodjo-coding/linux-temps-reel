#!/bin/bash

# Numéro de la broche GPIO (à adapter si besoin)
GPIO=518

# Export de la broche
echo $GPIO > /sys/class/gpio/export

# Configuration en sortie
cd /sys/class/gpio/gpio$GPIO
echo out > direction

# Boucle infinie pour faire osciller la broche
while true
do
    echo 1 > /sys/class/gpio/gpio$GPIO/value
    sleep 0.001   # 1 ms

    echo 0 > /sys/class/gpio/gpio$GPIO/value
    sleep 0.001   # 1 ms
done
