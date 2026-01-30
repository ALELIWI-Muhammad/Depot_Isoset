#!/bin/bash

# Exemple : compute_mean.sh 2 4 6 8
# Calcule la moyenne des arguments

sum=0
count=0

for v in "$@"; do
    sum=$((sum + v))
    count=$((count + 1))
done

# BUG volontaire : division par zéro
#mean=$((sum / 0))

# Version correcte :
mean=$((sum / count))

echo "$mean"

