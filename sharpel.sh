#!/bin/bash

#colores
W="\e[0m"
N="\e[38;2;100;102;109m"
n="\e[30m"
R="\e[38;2;255;0;0m"
G="\e[38;2;19;255;0m"
Y="\e[33m"
B="\e[34m"
P="\e[35m"
C="\e[36m"
L="\e[37;2m"

#resaltado
rW="\e[48m"
rN="\e[40;1m"
rG="\e[42m"
rY="\e[43m"
rB="\e[44m"
rP="\e[45m"
rC="\e[46m"
rL="\e[47m"

#mas
bol="${W}\033[1m"
cur="\033[3m"
sub="\033[4m"

#salidas/entradas
bord=$N
excr=$W
eye="\e[38;2;39;228;245m"
cent=$eye
info=$eye
hed=$W

T="$bord [${cent}+${W}${bord}]$excr"
F="$bord [${cent}-${W}${bord}]$excr"

A="${W}$bord [${bol}${Y}!${W}${bord}]$excr"
E="${W}$bord [${bol}${R}✘${W}${bord}]$excr"
S="${W}$bord [${bol}${G}✓${W}${bord}]$excr"

I="$bord [${cent}\$${bord}]${cent}❯$excr"
U="$bord [${cent}${bord}]${cent}❯$excr"

YN="$bord[${cent}Y${bord}/${cent}N${bord}]${excr}"

#info
autor="${bol}$bord [$W ${info}Json Security${bord} ]"
script="${bol}$bord [$W ${info}sharpel${bord} ]"

ARCHIVO_SALIDA="resultado.html"
ARCHIVO_COOKIES="cookies.txt"

# User-Agent real de Firefox en Linux
USER_AGENT="Mozilla/5.0 (X11; Linux x86_64; rv:133.0) Gecko/20100101 Firefox/133.0"

banner() {
    echo -e """$W

                                                  .'                                      
                                                ;kWk                               .c     
                                               OMMMN                                k.    
                                              dMMMMMo                               'c    
                                             :MMMMMMM;                              .d    
                                             xMMMMMMMW.                             .l    
                      .;:ldkOKXXXXK00OOOOO0XWMMMMMMMMMN.                            O'    
                 'cxKWMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMWOo;'.             .        oM     
            .cd0WMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMNKdc'.  .lxKx;       ,NM     
     .;okKOONMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMWNMMMX0Oxdlcld0MMM.    
  ,dXMMMM0  .WMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMNkllkWd    
 'XMMMMMMM0xXMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMKx;     .OO   
   ;xNMMMMMMNK0kkkkk0NMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMWkdlc'.          d,  
      ,clc;,..,d00O0KNMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMWxoxO0d:.              c  
           .,dXMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMN0kxxddc.                         
               'lx0XWMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMMX,                                 
                    ..,;::ldWMMMMMMMMKoc:,'',;ccxKWMMMMMMx.                               
                            oMMMMMMWo              ':dOXWMNo'                             
                             NMMMMO.                     .';loll:.                        
                             ;WWO,                              .,,;;;.                   
                              ..                                      ..                  
                                                                                          

             $autor $script
"""
}

help() {
    echo -e "
[!] Usage:

 $0 -p <text>     # promt opticai *
 $0 -g <text>     # promt gemini

 $0 -d <path>     # dir images *
 $0 -l            # loop mode
 $0 -m            # app mode
 "
}


sharpel() {
	echo -e "Link: $URL"

	curl -s -S -L --compressed \
	  -A "$USER_AGENT" \
	  -H "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8" \
	  -H "Accept-Language: es-ES,es;q=0.9,en;q=0.8" \
	  -c "$ARCHIVO_COOKIES" \
	  -b "$ARCHIVO_COOKIES" \
	  -o "$ARCHIVO_SALIDA" \
	  "$URL"

	  # Verificar si la descarga fue exitosa
	  if [ $? -eq 0 ] && [ -s "$ARCHIVO_SALIDA" ]; then
	      echo "Guardado correctamente en: $ARCHIVO_SALIDA"
	  else
	      echo "Hubo un error o el archivo quedó vacío."
	  fi
	
}

if [[ ! $1 ]];then
	help
	exit 1
fi
while getopts h,u: arg;do
	case $arg in
		h) help;;
		u) URL=$OPTARG;;
	esac
done

clear
banner
sharpel

