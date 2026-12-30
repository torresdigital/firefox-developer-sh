#!/bin/bash
## Bash Script para instalar automaticamente o Firefox Developer Edition
## Por a.torres <https://www.facebook.com/anderson.torres.677492>
## Por a.torres <https://www.facebook.com/profile.php?id=100007143210386>
## Veja <https://github.com/atorresbr>


# Esta funcao envia mensagem de erro se o usuario nao usar sudo
if [ "$(whoami)" != "root" ]
then
  echo
    echo -e " 🔴 use sudo para executar este script "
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
# =         executando os comandos do shell         *
#================================================== *

# Excluindo arquivos do Firefox Dev da pasta opt
if compgen -G "/opt/firefox-developer*" > /dev/null
then
  echo  -e " 🐧 Excluindo arquivos legados do Firefox na pasta opt"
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
  echo -e " Sucesso !"
  echo

  sleep 2
  rm -Rf /opt/firefox-developer*

  echo
fi
#fim

# Exclui os arquivos do Firefox Dev da pasta bin
if [ -e "/usr/bin/firefox-developer" ] || [ -L "/usr/bin/firefox-developer" ]
then
  echo " 🐧 Excluindo arquivos legados na pasta bin "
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
  echo -e " Sucesso !"
  echo

  sleep 2
  rm -Rf /usr/bin/firefox-developer

  echo
fi
#fim 

# Exclui o icone do Firefox Dev da secao de snaps (( snApps ))
if [ -f "/usr/share/applications/firefox-developer.desktop" ]
then
  echo " 🐧 Excluindo o icone do firefox-dev na secao de Snaps "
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
  echo -e " Sucesso !"
  echo

  sleep 2
  rm -Rf /usr/share/applications/firefox-developer.desktop

  echo
fi
#fim

# Exclui o diretorio antigo com arquivos de uma instalacao anterior
if compgen -G "${SCRIPT_DIR}/installer-firefox-developer*" > /dev/null
then
  echo " 🐧 Excluindo diretorio antigo de uma instalacao anterior "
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
  echo -e " Sucesso !"
  echo
   
  sleep 2
  rm -Rf "${SCRIPT_DIR}"/installer-firefox-developer*

  echo
fi
#fim


# Criando uma outra pasta com o atual Firefox Dev
echo " 🐧 Criando diretorio para receber o download do Firefox Dev "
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
echo -e " Sucesso !"
echo


sleep 2
mkdir -p "${SCRIPT_DIR}/installer-firefox-developer" && cd "${SCRIPT_DIR}/installer-firefox-developer"

echo
#fim

# Iniciando o download do Firefox Dev
echo " 🐧 Iniciando o download dos arquivos do Firefox Dev"
echo
sleep 1
echo -e " 🔴 ${b_green} https://download.mozilla.org/?product=firefox-devedition-latest-ssl&os=linux64&lang=pt-BR ${nc} -O firefox-dev.tar.xz " 
echo 


sleep 2
wget "https://download.mozilla.org/?product=firefox-devedition-latest-ssl&os=linux64&lang=pt-BR" -O firefox-dev.tar.xz

echo
echo -e " Sucesso !"
echo



echo
#fim

# Extraindo os arquivos do pacote
echo " 🐧 Extraindo os arquivos do pacote"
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

# Extraindo os arquivos compactados
echo " 🐧 Extraindo os arquivos compactados "
echo
sleep 1
echo -e " 🔴 ${b_green} sudo tar -xvf  firefox-dev.tar.xz -C /opt/ " ${nc}
echo
 
sleep 2
rm -Rf /opt/firefox
tar -xvf firefox-dev.tar.xz -C /opt/
sleep 1

echo
echo -e " Sucesso !"
echo

echo
#fim

# Renomeando o diretorio do Firefox para firefox-developer
echo " 🐧 Renomeando o diretorio do Firefox para firefox-developer"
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
echo -e " Sucesso !"
echo



sleep 2
mv /opt/firefox*/ /opt/firefox-developer



echo
#end

# Criando o atalho para executar o Firefox Dev
echo " 🐧 Criando o atalho para executar o Firefox Dev"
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
echo -e " Sucesso !"
echo

sleep 2
ln -sf /opt/firefox-developer/firefox /usr/bin/firefox-developer

echo
#fim

# Limpa atalhos antigos do usuario real (se houver)
TARGET_USER="${SUDO_USER:-}"
if [ -n "$TARGET_USER" ] && [ "$TARGET_USER" != "root" ]; then
  USER_HOME=$(getent passwd "$TARGET_USER" | cut -d: -f6)
  [ -n "$USER_HOME" ] && rm -f "${USER_HOME}/.local/share/applications/firefox-developer"*.desktop "${USER_HOME}/.local/share/applications/firefox-dev"*.desktop
fi

# Criando o icone de atalho para executar o Firefox Dev na secao snApps (( snApps ))
echo " 🐧 Criando o icone de atalho para executar o Firefox Dev na secao de Snaps (( snApps ))"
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
echo -e " ${nc}Sucesso !"
echo

#fim

# Este comando exclui o diretorio de instalacao
echo " 🐧 Excluindo o diretorio de instalacao"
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
echo -e " Sucesso !"
echo
 
sleep 2

cd "${SCRIPT_DIR}"
rm -Rf "${SCRIPT_DIR}"/installer-firefox-developer*

echo
#fim

# Imprimindo mensagem de agradecimento no terminal
sleep 2

echo
echo -e " 🙌  Obrigado por usar este script. \n Para abrir o Firefox Dev, va ate a secao de Snaps e clique no icone do Firefox Dev" 
echo
sleep 1
echo -e " 😘 Compartilhe este script ❗"

echo -ne '\n'

echo
echo