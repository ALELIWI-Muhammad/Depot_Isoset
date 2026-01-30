#!/bin/bash

# Test simple : exécuter le programme et vérifier qu'il ne plante pas

output=$(./compute_mean.sh 2 4 6 8 2>/dev/null)
status=$?

# Si le programme plante (division par zéro), status != 0 → BAD
if [ $status -ne 0 ]; then
    exit 1
fi

# Si le résultat est incorrect, on peut tester la valeur attendue
if [ "$output" != "5" ]; then
    exit 1
fi

# Sinon → GOOD
exit 0

