#!/bin/bash

fichero="$1"
total_lineas=$(wc -l < "$fichero")
lineas_corte=$((total_lineas/3))

head -n "$lineas_corte" "$fichero" > "${fichero}.tmp"
mv "${fichero}.tmp" "$fichero"
echo "Cortado $fichero: de $total_lineas a $lineas_corte lineas"
