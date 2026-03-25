#!/bin/bash

menu="1) Crear entorno
2) Correr proceso
3) Ordenar alumnos por padron
4) Alumnos destacados
5) Mostrar datos de un alumno
6) Salir"

if [[ -z "$FILENAME" ]];then
   echo "La variable de ambiente FILENAME no existe, cree la variable: "
   read FILENAME
   export FILENAME
fi
until (( opcion == 6 )); do
   echo "$menu"
   echo "Seleccione una opcion: "
   read opcion
   if [[ "$opcion" > 6 || "$opcion" < 1 ]]; then
     echo "Opcion invalida"
   fi
   case $opcion in
      1)
        if [[ -d "$HOME/EPNro1" ]]; then
             echo "El entorno ya ha sido creado con anterioridad"
        else
           mkdir "$HOME/EPNro1"
           mkdir "$HOME/EPNro1/entrada"
           mkdir "$HOME/EPNro1/salida"
           mkdir "$HOME/EPNro1/procesado"
           echo "Entorno creado"
        fi
        ;;

      2)
        if [[ -d "$HOME/EPNro1" ]]; then
           if ! [[ -f "$HOME/EPNro1/consolidar.sh" ]]; then
              cp "$HOME/TP1_DESARROLLO_SOFTWARE/consolidar.sh" "$HOME/EPNro1"
           fi
           if ! [[ -f "$HOME/EPNro1/salida/$FILENAME.txt" ]]; then
              touch "$HOME/EPNro1/salida/$FILENAME.txt"
           fi
           "$HOME/EPNro1/./consolidar.sh" &
        else
           echo "El entorno no ha sido creado"
        fi
        ;;

      3)
        if ! [[ -f "$HOME/EPNro1/salida/$FILENAME.txt" ]]; then
           echo "No existe el archivo FILENAME.txt"
        else
           sort -k1nr "$HOME/EPNro1/salida/$FILENAME.txt"
        fi
        ;;

      4)
        if ! [[ -f "$HOME/EPNro1/salida/$FILENAME.txt" ]]; then
           echo "No existe el archivo FILENAME.txt"
        else
          sort -k5nr "$HOME/EPNro1/salida/$FILENAME.txt" | tail -n 10
        fi
        ;;
      5)

        if ! [[ -f "$HOME/EPNro1/salida/$FILENAME.txt" ]]; then
           echo "No existe el archivo FILENAME.txt"
        else
           echo "Ingrese un padron existente"
           read padron
           if  ! grep -q "^$padron " "$HOME/EPNro1/salida/$FILENAME.txt"; then
              echo "No existe ningun alumno con ese padron"
           else
              grep "^$padron " "$HOME/EPNro1/salida/$FILENAME.txt" | cut -d " " -f2-5
           fi
        fi
        ;;

      6)
       echo "Saliendo del programa..."
       break
        ;;

   esac

done
