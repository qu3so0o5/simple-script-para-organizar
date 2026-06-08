#! /bin/bash
ruta="${HOME}/Descargas"
declare -a dir=("doc" "img" "otro" "programas" "videos")

cd "$ruta" || exit

for d in "${dir[@]}";do
    if [[ -e "$d" ]];then
        echo "[+]la carpeta ${d} ya existe."
    else
        echo "[+] la carpeta ${d} no existe creando..."
        mkdir $d
    fi
    
done
echo "Todos los directorios creadosn correcatmanete:"
echo " doc"
echo " img"
echo " otros"
echo " programas"
echo " videos" 

for arch in *;do
    if [[ -f "$arch" ]];then
        case "$arch" in 
        *.jpg | *.jpeg | *.png | *.svg)
            mv "$arch" ./img/
            ;;
        *mp4) 
            mv "$arch" ./videos/
            ;;
        *html | *.zip | *.rar | *.tar | *.py)
            mv "$arch" ./programas/
            ;;
        *)
            mv "$arch" .otros
            ;;
        esac 
    fi
done 