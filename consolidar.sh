#!/bin/bash

while true; do
       for archivo in "$HOME/EPNro1/entrada"/*.txt; do
          if ! [[ -e "$archivo" ]]; then
             continue
          fi
          cat "$archivo" >> "$HOME/EPNro1/salida/$FILENAME.txt"
          mv "$archivo" "$HOME/EPNro1/procesado"
       done
sleep 10
done



