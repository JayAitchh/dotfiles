export XDG_CONFIG_HOME="$HOME/.config"
export DOTNET_CLI_TELEMETRY_OPTOUT=1

export PATH=$HOME/.local/bin:$PATH
export PATH=$HOME/.local/share/nvim/mason/bin:$PATH
export PATH=$HOME/.cargo/bin/:$PATH

# export ANDROID_HOME="/opt/homebrew/share/android-commandlinetools"
# export ANDROID_SDK_ROOT="$ANDROID_HOME"
# export PATH="$ANDROID_HOME/tools/bin/":$PATH
# export PATH="$ANDROID_HOME/emulator/":$PATH
# export PATH="$ANDROID_HOME/platform-tools/":$PATH

# C/C++ specific 
SO_LIBS="/usr/local/lib":""
export LIBRARY_PATH=$SO_LIBS
export LD_LIBRARY_PATH=$SO_LIBS
export DYLD_FALLBACK_LIBRARY_PATH=$SO_LIBS

alias docker="podman"
alias vim="nvim"
alias rm="trash-put"
alias cat="bat"

eval "$(direnv hook zsh)"  # or zsh, fish
