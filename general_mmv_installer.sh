#!/bin/bash
if sudo -n true 2>/dev/null; then
    echo "Sudo requires a password. Please set one with: passwd"
    exit 1
fi
if grep -q '^ID=steamos$' /etc/os-release; then
    sudo steamos-readonly disable
fi
prog_dir=$(find ~ -name "launch_nightreign.sh" 2>/dev/null)
echo "downloading and installing me3..."
curl --proto '=https' --tlsv1.2 -sSfL https://github.com/garyttierney/me3/releases/latest/download/installer.sh | sh
if ! echo $PATH |grep "${HOME}/.local/bin";  then
    printf '/n export PATH="$PATH:/home/deck/.local/bin"' ~/.bashrc
fi
echo "install done."
mkdir -p "${1}" || {
   echo "mkdir failed"
   exit 1
}
git clone --depth 1 "https://github.com/Daybreak-Team/MMV-Launcher.git" "${1}"
cd "${1}"
cat  "${1}/"*.zip* > "${1}/DAYBREAK.zip"
unzip "${1}/DAYBREAK.zip" -d "${1}"
rm -rf DAYBREAK*
echo "mod installed"
echo "launcer installed, enjoy your game"
launch=$(find ~ -name "launch_nightreign.sh" 2>/dev/null)
printf '\n' "#!/bin/bash"> DAYBREAK.sh
printf '%s %s\n' "${launch}" "${1}" >> DAYBREAK.sh
chmod +x DAYBREAK.sh
if grep -q '^ID=steamos$' /etc/os-release; then
    sudo -n steamos-readonly enable
fi
exit 1

