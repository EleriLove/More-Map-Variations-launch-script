#!/bin/bash
export WINEDLLOVERRIDES="msvcp140,msvcp140_1,vcruntime140,vcruntime140_1,concrt140=b"
${HOME}/.local/bin/me3 launch \
      --native "${1}dll/ServerRedirector/cl_server_redirector.dll" \
      --native "${1}dll/custom_drop_fxrs.dll" \
      --native "${1}dll/unlock_wwise_states_nr.dll" \
      --native "${1}tools/ChanceSetter.dll" \
#      --native "${1}dll/UnlockTheFps.dll" \
#      --native "${1}dll/UltrawideFix.dll" \
      --package "${1}mod" \
      -g nightreign \
      --savefile "NR0000.co2" \
      --online true \
      --disable-arxan true
