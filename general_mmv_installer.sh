#!/bin/bash
path="$1"
if [[ "$path" == */ ]]; then
   echo "good bean!"
else
   path="$path/"
fi
if sudo -n true 2>/dev/null; then
    echo "Sudo requires a password. Please set one with: passwd"
    echo "then rerun installer"
    exit 1
fi
if grep -q '^ID=steamos$' /etc/os-release; then
    sudo steamos-readonly disable
fi
prog_dir=$(find ~ -name "launch_nightreign.sh" 2>/dev/null)
echo "downloading and installing me3..."
curl --proto '=https' --tlsv1.2 -sSfL https://github.com/garyttierney/me3/releases/latest/download/installer.sh | sh
if ! echo $PATH |grep "${HOME}/.local/bin";  then
    printf '\nexport PATH="$PATH:/home/deck/.local/bin"\n' ~/.bashrc
fi
echo "install done."
mkdir -p "${path}" || {
   echo "mkdir failed"
   exit 1
}
git clone --depth 1 "https://github.com/Daybreak-Team/MMV-Launcher.git" "${path}"
cd "${path}"
cat  "${path}"*.zip* > "${path}DAYBREAK.zip"
unzip "${path}DAYBREAK.zip" -d "${path}"
rm -rf DAYBREAK*
echo "mod installed"
echo "launcer installed, enjoy your game"
launch=$(find ~ -name "launch_nightreign.sh" 2>/dev/null)
printf '%s\n' "#!/bin/bash"> DAYBREAK.sh
printf '%s %s\n' "${launch}" "$(dirname "$(realpath "$0")")/launch_nightreign.sh" >> DAYBREAK.sh
chmod +x DAYBREAK.sh
if grep -q '^ID=steamos$' /etc/os-release; then
    sudo -n steamos-readonly enable
fi
exit 1

