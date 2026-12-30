#!/bin/bash
## Bash Script para instalar automaticamente Firefox Developer Edition
## Por a.torres <https://www.facebook.com/anderson.torres.677492>
## Por a.torres <https://www.facebook.com/profile.php?id=100007143210386>
## Ver <https://github.com/atorresbr>


# Esta funcion envia el mensaje de error si el usuario no usa sudo
if [ "$(whoami)" != "root" ]
then
  echo
    echo -e " 🔴 usa sudo para ejecutar este script "
  echo
  exit 1
fi

echo
echo

on_yellow='\033[43m'  # Yellow
on_green='\033[42m'   # Green
b_black='\033[1;30m'  # black
b_green='\033[1;32m'  # Bold Green
green='\033[0;32m'    # Light Green
red='\033[0;31m'      # Red
nc='\033[0m'          # No Color

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

#================================================== * 
# =         ejecutando los comandos del shell       *
#================================================== *

# Eliminando archivos de Firefox Dev en la carpeta opt
if compgen -G "/opt/firefox-developer*" > /dev/null
then
  echo  -e " 🐧 Eliminando archivos antiguos de Firefox en el directorio opt"
  echo
  sleep 1
  echo  -e " 🔴${b_green} sudo rm -Rf /opt/firefox-developer* " ${nc} 
  echo

  sleep 1
  echo -ne ${b_green}'🟩🟩🟩🟩🟩    (33%)\r '
  sleep 1
  echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (66%)\r '
  sleep 1
  echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (100%)\r ' ${nc}
  echo -ne '\n'
  sleep 2

  echo
  echo -e " ¡Exito !"
  echo

  sleep 2
  rm -Rf /opt/firefox-developer*

  echo
fi
#fim

# Elimina los archivos de Firefox Dev en la carpeta bin
if [ -e "/usr/bin/firefox-developer" ] || [ -L "/usr/bin/firefox-developer" ]
then
  echo " 🐧 Eliminando archivos antiguos en el directorio bin "
  echo
  sleep 1
  echo  -e " 🔴 ${b_green}sudo rm -Rf /usr/bin/firefox-developer "
  echo

  sleep 1
  echo -ne ${b_green}'🟩🟩🟩🟩🟩    (33%)\r '
  sleep 1
  echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (66%)\r '
  sleep 1
  echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (100%)\r ' ${nc}
  echo -ne '\n'
  sleep 2

  echo
  echo -e " ¡Exito !"
  echo

  sleep 2
  rm -Rf /usr/bin/firefox-developer

  echo
fi
#fim 

# Elimina el icono de Firefox Dev en la seccion de snaps (( snApps ))
if [ -f "/usr/share/applications/firefox-developer.desktop" ]
then
  echo " 🐧 Eliminando el icono de firefox-dev en la seccion de Snaps "
  echo
  sleep 1
  echo  -e " 🔴 ${b_green}sudo rm -Rf /usr/share/applications/firefox-developer.desktop "
  echo

  sleep 1
  echo -ne ${b_green}'🟩🟩🟩🟩🟩    (33%)\r '
  sleep 1
  echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (66%)\r '
  sleep 1
  echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (100%)\r ' ${nc}
  echo -ne '\n'
  sleep 2

  echo
  echo -e " ¡Exito !"
  echo

  sleep 2
  rm -Rf /usr/share/applications/firefox-developer.desktop

  echo
fi
#fim

# Elimina el directorio antiguo de una instalacion anterior
if compgen -G "${SCRIPT_DIR}/installer-firefox-developer*" > /dev/null
then
  echo " 🐧 Eliminando el directorio antiguo de una instalacion anterior "
  echo
  sleep 1
  echo -e " 🔴 ${b_green}sudo rm -Rf installer-firefox-developer* "
  echo

  sleep 1
  echo -ne ${b_green}'🟩🟩🟩🟩🟩    (33%)\r '
  sleep 1
  echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (50%)\r '
  sleep 1
  echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (100%)\r ' ${nc}
  echo -ne '\n'
  sleep 2

  echo
  echo -e " ¡Exito !"
  echo
   
  sleep 2
  rm -Rf "${SCRIPT_DIR}"/installer-firefox-developer*

  echo
fi
#fim


# Creando otra carpeta para la descarga actual de Firefox Dev
echo " 🐧 Creando directorio para recibir la descarga de Firefox Dev "
echo
sleep 1
echo -e " 🔴 ${b_green}mkdir installer-firefox-developer && cd installer-firefox-developer "
echo

sleep 1
echo -ne ${b_green}'🟩🟩🟩🟩🟩    (33%)\r '
sleep 1
echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (50%)\r '
sleep 1
echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (100%)\r ' ${nc}
echo -ne '\n'
sleep 2
 
echo
echo -e " ¡Exito !"
echo


sleep 2
mkdir -p "${SCRIPT_DIR}/installer-firefox-developer" && cd "${SCRIPT_DIR}/installer-firefox-developer"

echo
#fim

# Iniciando la descarga de Firefox Dev
echo " 🐧 Iniciando la descarga de los archivos de Firefox Dev"
echo
sleep 1
echo -e " 🔴 ${b_green} https://download.mozilla.org/?product=firefox-devedition-latest-ssl&os=linux64&lang=es-ES ${nc} -O firefox-dev.tar.xz " 
echo 


sleep 2
wget "https://download.mozilla.org/?product=firefox-devedition-latest-ssl&os=linux64&lang=es-ES" -O firefox-dev.tar.xz

echo
echo -e " ¡Exito !"
echo



echo
#fim

# Extrayendo los archivos del paquete
echo " 🐧 Extrayendo los archivos del paquete"
echo

sleep 1
echo -ne ${b_green}'👾     (10%)\r '
sleep 1
echo -ne '👾 👾     (20%)\r '
sleep 1
echo -ne '👾 👾 👾     (30%)\r '
sleep 1
echo -ne '👾 👾 👾 👾     (40%)\r '
sleep 1
echo -ne '👾 👾 👾 👾 👾     (50%)\r '
sleep 1
echo -ne '👾 👾 👾 👾 👾 👾 👾     (60%)\r '
sleep 1
echo -ne '👾 👾 👾 👾 👾 👾 👾 👾     (70%)\r '
sleep 1
echo -ne '👾 👾 👾 👾 👾 👾 👾 👾 👾     (80%)\r '
sleep 1
echo -ne '👾 👾 👾 👾 👾 👾 👾 👾 👾 👾     (100%)\r ' ${nc}
echo -ne '\n'
sleep 2

echo
echo
#end

# Extrayendo los archivos comprimidos
echo " 🐧 Extrayendo los archivos comprimidos "
echo
sleep 1
echo -e " 🔴 ${b_green} sudo tar -xvf  firefox-dev.tar.xz -C /opt/ " ${nc}
echo
 
sleep 2
rm -Rf /opt/firefox
tar -xvf firefox-dev.tar.xz -C /opt/
sleep 1

echo
echo -e " ¡Exito !"
echo

echo
#fim

# Renombrando el directorio de Firefox a firefox-developer
echo " 🐧 Renombrando el directorio de Firefox a firefox-developer"
echo
sleep 1
echo -e " 🔴 ${b_green} sudo mv /opt/firefox*/ /opt/firefox-developer "
echo 

sleep 1
echo -ne ${b_green}'🟩🟩🟩🟩🟩    (33%)\r '
sleep 1
echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (50%)\r '
sleep 1
echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (100%)\r ' ${nc}
echo -ne '\n'
sleep 2
 
echo
echo -e " ¡Exito !"
echo



sleep 2
mv /opt/firefox*/ /opt/firefox-developer



echo
#end

# Creando el acceso directo para ejecutar Firefox Dev
echo " 🐧 Creando el acceso directo para ejecutar Firefox Dev"
echo
sleep 1
echo -e " 🔴  ${b_green} sudo ln -sf /opt/firefox-developer/firefox /usr/bin/firefox-developer "
echo

sleep 1
echo -ne ${b_green}'🟩🟩🟩🟩🟩    (33%)\r '
sleep 1
echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (50%)\r '
sleep 1
echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (100%)\r ' ${nc}
echo -ne '\n'
sleep 2
 
echo
echo -e " ¡Exito !"
echo

sleep 2
ln -sf /opt/firefox-developer/firefox /usr/bin/firefox-developer

echo
#fim

# Limpia accesos directos antiguos del usuario real (si existen)
TARGET_USER="${SUDO_USER:-}"
if [ -n "$TARGET_USER" ] && [ "$TARGET_USER" != "root" ]; then
  USER_HOME=$(getent passwd "$TARGET_USER" | cut -d: -f6)
  [ -n "$USER_HOME" ] && rm -f "${USER_HOME}/.local/share/applications/firefox-developer"*.desktop "${USER_HOME}/.local/share/applications/firefox-dev"*.desktop
fi

# Creando el icono de acceso directo para ejecutar Firefox Dev en la seccion snApps (( snApps ))
echo " 🐧 Creando el icono de acceso directo para ejecutar Firefox Dev en la seccion de Snaps (( snApps ))"
echo

echo -ne ${b_green}

sleep 2
tee /usr/share/applications/firefox-developer.desktop > /dev/null << 'EOF'
[Desktop Entry]
Type=Application
Name=Firefox Developer Edition
GenericName=Web Browser
Comment=Navegador Web (Developer)
Exec=/opt/firefox-developer/firefox %U
Icon=/opt/firefox-developer/browser/chrome/icons/default/default128.png
Terminal=false
Categories=Network;WebBrowser;
StartupWMClass=firefox-dev
StartupNotify=true
EOF

chmod 644 /usr/share/applications/firefox-developer.desktop
if command -v update-desktop-database > /dev/null 2>&1
then
  update-desktop-database /usr/share/applications > /dev/null 2>&1 || true
fi

echo
echo -e " ${nc}¡Exito !"
echo

#fim

# Este comando elimina el directorio de instalacion
echo " 🐧 Eliminando el directorio de instalacion"
echo
sleep 1
echo -e " 🔴 ${b_green} cd .. && sudo rm -Rf installer-firefox-developer* "
echo

sleep 1
echo -ne ${b_green}'🟩🟩🟩🟩🟩    (33%)\r '
sleep 1
echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (50%)\r '
sleep 1
echo -ne '🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩🟩    (100%)\r ' ${nc}
echo -ne '\n'
sleep 2

echo
echo -e " ¡Exito !"
echo
 
sleep 2

cd "${SCRIPT_DIR}"
rm -Rf "${SCRIPT_DIR}"/installer-firefox-developer*

echo
#fim

# Imprimiendo mensaje de agradecimiento en la terminal
sleep 2

echo
echo -e " 🙌  Gracias por usar este script. \n Para ejecutar Firefox Dev, ve a la seccion de Snaps y haz clic en el icono de Firefox Dev" 
echo
sleep 1
echo -e " 😘 Comparte este script ❗"

echo -ne '\n'

echo
echo