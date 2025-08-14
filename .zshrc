
export Path="$HOME/bin:$PATH"
export PATH="/usr/local/opt/openjdk/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion



# --- --- --- --- ---
# General Utility
# --- --- --- --- ---

alias clr='clear'

alias ls='ls -G'

alias ll='ls -1hG'

alias la='ls -1haG' 



# --- --- --- --- ---
# Git
# --- --- --- --- ---

alias g='git'

alias gs='git status'

alias ga='git add .'

alias gc='git commit -m'

alias gp='git push -u origin'



# --- --- --- --- ---
# Python
# --- --- --- --- ---

alias pym='python manage.py'

alias py3='python3'

alias pipi='pip install'

vv() { # Start venv
        source "$1/bin/activate"
}

mkvenv() {
	python3 -m venv "$1" && source "$1/bin/aactivate"
}


# --- --- --- --- ---
# Docker
# --- --- --- --- ---

alias dc='docker-compose'

alias d='docker'

alias dcl='docker-compose logs -f'

dcpup() { # Run compose up with profile arg
	docker-compose --profile $1 up
}

dstart() { # Start Docker dektop then close
	open -a "Docker" # Open Docker desktop

	# Wait until Docker daemon is ready
	while ! docker system info > /dev/null 2>&1; do
		sleep 1
	done

    	osascript -e 'tell application "Docker" to hide' # Hide Docker GUI
}



# --- --- --- --- ---
# System Info
# --- --- --- --- ---

alias meminfo='top -l 1 | head -n 20'

alias free='vm_stat'



# --- --- --- --- ---
# Network Utility
# --- --- --- --- ---

alias ports='sudo lsof -i -P -n | grep LISTEN'

alias myip='curl -s ifconfig.me'

killport() {
  sudo kill -9 $(lsof -ti tcp:$1) 2>/dev/null
}

