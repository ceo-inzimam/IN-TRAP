#!/bin/bash

GREEN='\033[1;32m'
LIGHT_GREEN='\033[0;32m'
BRIGHT_GREEN='\033[38;5;46m'
DARK_GREEN='\033[38;5;22m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
BOLD='\033[1m'
RESET='\033[0m'

export VERSION=2.4

banner() {
    local CYAN='\033[1;36m'
    local MAGENTA='\033[1;35m'
    local DIM='\033[2m'
    local RESET='\033[0m'

    clear
    echo -e "${CYAN}"
    cat << "EOF"
    ██╗███╗   ██╗    ████████╗██████╗  █████╗ ██████╗
    ██║████╗  ██║       ██╔══╝██╔══██╗██╔══██╗██╔══██╗
    ██║██╔██╗ ██║       ██║   ██████╔╝███████║██████╔╝
    ██║██║╚██╗██║       ██║   ██╔══██╗██╔══██║██╔═══╝
    ██║██║ ╚████║       ██║   ██║  ██║██║  ██║██║
    ╚═╝╚═╝  ╚═══╝       ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝
EOF
    echo -e "${RESET}"
    echo -e "${MAGENTA}    ▸ Educational Phishing Demonstration Lab ◂${RESET}"
    echo -e "${DIM}          For cyber-security students & researchers${RESET}"
    echo -e "${DIM}          Version ${VERSION}${RESET}"
    echo -e "${RED}          DEVELOPED BY CEO - INZIMAM                 ${RESET}"
    echo -e "${CYAN}  ──────────────────────────────────────────────────────${RESET}"
    echo ""
}

cleanup() {
    if pgrep -f "cloudflared" > /dev/null; then
        killall cloudflared
        echo -e "\n${GREEN} [ ! ] Cloudflared stopped.${RESET}\n"
    fi

    if pgrep -f "tunnelmole" > /dev/null || pgrep -f "tmole" > /dev/null || pgrep -f "x-www-browser" > /dev/null; then
        pkill -f "tunnelmole"
        pkill -f "tmole"
        pkill -f "x-www-browser"
        echo -e "\n${GREEN} [ ! ] Tunnelmole stopped.${RESET}\n"
    fi

    if pgrep -f "gunicorn" > /dev/null; then
        pkill -f "gunicorn"
        echo -e "\n${GREEN} [ ! ] Web application (gunicorn) stopped.${RESET}\n"
        sleep 1
    fi

    if [[ -n "$VIRTUAL_ENV" ]]; then
        deactivate
    fi

    exit 0
}

trap cleanup SIGINT

clean_background_process(){
    if pgrep -f "cloudflared" > /dev/null; then
        killall cloudflared
        echo -e "\n${GREEN} [ ! ] Cloudflared stopped.${RESET}\n"
    fi

    if pgrep -f "tunnelmole" > /dev/null || pgrep -f "tmole" > /dev/null || pgrep -f "x-www-browser" > /dev/null; then
        pkill -f "tunnelmole"
        pkill -f "tmole"
        pkill -f "x-www-browser"
        echo -e "\n${GREEN} [ ! ] Tunnelmole stopped.${RESET}\n"
    fi

    if pgrep -f "gunicorn" > /dev/null; then
        pkill -f "gunicorn"
        echo -e "\n${GREEN} [ ! ] Web application (gunicorn) stopped.${RESET}\n"
        sleep 1
    fi

    if [[ -n "$VIRTUAL_ENV" ]]; then
        deactivate
    fi

}


check_update() {
    git fetch origin
    clear
    banner
    LOCAL_COMMIT=$(git rev-parse HEAD)
    REMOTE_COMMIT=$(git rev-parse origin/$(git rev-parse --abbrev-ref HEAD))

    if [ "$LOCAL_COMMIT" != "$REMOTE_COMMIT" ]; then
        echo -e -n "\n${GREEN} [ ? ] A new update is available. New version: ${VERSION} . Do you want to update? (Y/N): ${RESET}"
        read -r response
        response=${response:-"Y"}

        if [[ "$response" =~ ^[Yy][Ee][Ss]$ || "$response" =~ ^[Yy]$ ]]; then
            echo -e "\n${GREEN} [ ? ] Updating...\n${RESET}"
            sleep 1
            git reset --hard
            git pull
            clear
            banner
            echo -e "\n${BRIGHT_GREEN} [ + ] Update completed. Restarting the script... ${RESET}\n"
            sleep 1
            exec bash "$BASH_SOURCE"
        else
            echo -e "${DARK_GREEN} [ ! ] Update skipped.${RESET}\n"
            sleep 1
        fi
    else
        echo -e "\n${BRIGHT_GREEN} [ + ] No updates available.${RESET}\n"
        sleep 1
    fi
}

cloudflared_install() {
    if [ -d "/data/data/com.termux" ]; then
        if ! command -v curl &> /dev/null; then
            pkg install -y curl
        fi
        clear
        banner
        echo -e "\n${GREEN} [ + ] Termux environment detected! Installing Cloudflared for Termux...${RESET}\n"
        
        export TERMUX_PREFIX=~/../usr/
        curl -LO https://github.com/cloudflare/cloudflared/archive/refs/tags/2025.1.0.tar.gz
        tar -xvzf 2025.1.0.tar.gz
        cd cloudflared-2025.1.0 || exit 1
        pkg install -y golang
        go build -v -ldflags "-X \"main.Version=2025.1.0\" -X \"main.BuildTime=$(date -u '+%Y.%m.%d-%H:%M UTC')\"" ./cmd/cloudflared
        install -Dm700 -t "$TERMUX_PREFIX/bin" cloudflared
        cd ../
        rm 2025.1.0.tar.gz*
        rm -rf ./cloudflared*
        clear
        banner
        echo -e "${BRIGHT_GREEN} [ + ] Cloudflared 2025.1.0 has been successfully installed!${RESET}"
        echo -e "${GREEN} [ + ] Installation directory: ${BOLD}$TERMUX_PREFIX/bin${RESET}"
    
    else
        if ! command -v curl &> /dev/null; then
            sudo apt install -y curl
        fi
        clear
        banner
        echo -e "\n${GREEN} [ + ] Standard Linux environment detected! Installing Cloudflared for Linux...${RESET}\n"
        
        sudo curl -L -o /usr/local/bin/cloudflared https://github.com/cloudflare/cloudflared/releases/download/2025.1.0/cloudflared-linux-amd64
        sudo chmod +x /usr/local/bin/cloudflared

        clear
        banner
        echo -e "${BRIGHT_GREEN} [ + ] Cloudflared has been successfully installed!${RESET}"
        echo -e "${GREEN} [ + ] Installation directory: ${BOLD}/usr/local/bin/cloudflared${RESET}"
    fi
}


check_dependencies() {
    if ! cloudflared --version 2>/dev/null | grep -q '2025.1.0'; then
        cloudflared_install
    fi

    if ! command -v node &> /dev/null; then
        echo -e "${DARK_GREEN} [ ! ] Node.js is not installed. Installing...${RESET}"
        
        if [ -d "/data/data/com.termux" ]; then
            pkg update -y && pkg install -y nodejs
        else
            curl -fsSL https://deb.nodesource.com/setup_16.x | sudo -E bash -
            sudo apt-get install -y nodejs
        fi
        echo -e "${BRIGHT_GREEN} [ + ] Node.js installed successfully.${RESET}"
    fi

    if ! command -v tunnelmole &> /dev/null; then
        echo -e "${DARK_GREEN} [ ! ] Tunnelmole is not installed. Installing...${RESET}"
        
        if [ -d "/data/data/com.termux" ]; then
            npm install -g tunnelmole
        else
            sudo npm install -g tunnelmole
        fi
        echo -e "${BRIGHT_GREEN} [ + ] Tunnelmole installed successfully.${RESET}"
    fi

    if ! command -v jq &> /dev/null; then
        echo -e "${DARK_GREEN} [ ! ] jq is not installed. Installing...${RESET}"
        if [ -d "/data/data/com.termux" ]; then
            pkg update -y && pkg install -y jq
        else
            sudo apt-get update -y && sudo apt-get install -y jq
        fi
        echo -e "${BRIGHT_GREEN} [ + ] jq installed successfully.${RESET}"
    fi
}

install_python_dependencies() {
    if [ ! -f "./env/bin/activate" ]; then
        echo -e "\n${DARK_GREEN} [ ! ] Virtual environment not found, creating...${RESET}\n"
        sleep 1
        python3 -m venv env
    fi
    source ./env/bin/activate
    pip install --upgrade pip
    pip install -r requirements.txt
    clear
    banner
    echo -e "\n${BRIGHT_GREEN} [ + ] Dependencies installed and virtual environment activated.${RESET}\n"
    sleep 2
}

mask_url() {
    local long_url="$1"
    
    echo -e "\n${BRIGHT_GREEN} [ + ] URL shortening...${RESET}"
    sleep 1
    local short_url=$(short_url "$long_url")

    echo -e -n "\n${GREEN} [ ? ] Enter your custom domain (default: instagram.com): ${RESET}"
    read -r custom_domain
    custom_domain=${custom_domain:-"instagram.com"}
    
    echo -e "\n${BRIGHT_GREEN} [ + ] URL masking...${RESET}\n"
    local masked_url=$(echo "$short_url" | sed "s|https://|https://${custom_domain}@|")
    sleep 3
    clear
    banner

    echo -e "${GREEN} \n   Masked url: "
    echo -e "------------------------------------------------"
    echo -e "${BRIGHT_GREEN} [ + ] ${masked_url}${GREEN}"
    echo -e "------------------------------------------------"
}

short_url() {
    local long_url="$1"
    local api_endpoint="https://ulvis.net/API/write/post"
    
    local response=$(curl -s -X POST -d "url=$long_url" "$api_endpoint" 2>/dev/null)
    if echo "$response" | jq -e '.success' >/dev/null 2>&1; then
        echo "$(echo "$response" | jq -r '.data.url')"
    else
        echo "$long_url"  
    fi
}


select_methode () {
    clear
    banner

     echo -e "\n${CYAN}----------------------------------------${RESET}"
     echo -e "${CYAN}          SELECT TUNNEL METHOD            ${RESET}"
     echo -e "      ${BRIGHT_GREEN}1${RESET} ▸ localhost       ${DARK_GREEN}(offline / lab-only)${RESET}"
     echo -e "      ${BRIGHT_GREEN}2${RESET} ▸ cloudflared     ${DARK_GREEN}(public tunnel)${RESET}"
     echo -e "      ${BRIGHT_GREEN}3${RESET} ▸ tunnelmole      ${DARK_GREEN}(public tunnel)${RESET}\n"

    while true; do
        echo -e -n "${GREEN} [ ? ] Choose: "
        read choose
        
        if [[ "$choose" =~ ^[1-3]$ ]]; then
            break  
        else
            echo -e "${DARK_GREEN} [ ! ] Please enter a valid number (1-3)!${RESET}"
        fi
    done

    while true; do
        echo -e -n "${GREEN} [ ? ] Enter the port to use (default 8080): "
        read port
        port=${port:-8080}  

        if [[ "$port" =~ ^[0-9]+$ ]] && [ "$port" -ge 1 ] && [ "$port" -le 65535 ]; then
            break  
        else
            echo -e "${DARK_GREEN} [ ! ] Invalid port number. Please enter a valid port (1-65535).${RESET}"
        fi
    done  

    clear
    banner

    case $choose in
        1)
            echo -e "${BRIGHT_GREEN} [ + ] Starting the application on port $port ...${RESET}"
            gunicorn --bind 0.0.0.0:$port web_app:app 2>/dev/null &  
            sleep 1
            clear
            banner
            echo -e "\n${GREEN}   Local url: "
            echo -e "------------------------------------------------"
            echo -e "${BRIGHT_GREEN} [ + ] http://127.0.0.1:$port${GREEN}"
            echo -e "------------------------------------------------"
            ;;

        2)
            echo -e "${BRIGHT_GREEN} [ + ] Starting the application on port $port ...${RESET}"
            gunicorn --bind 0.0.0.0:$port web_app:app 2>/dev/null &  
            sleep 1
            cloudflared tunnel --no-autoupdate --metrics localhost:55555 --url http://localhost:$port 2>/dev/null & 
            echo -e "\n${BRIGHT_GREEN} [ + ] Cloudflared starting...."

            original_url=""
            while [[ -z "$original_url" || "$original_url" == "null" ]]; do
                original_url=$(curl -s http://localhost:55555/quicktunnel | jq -r '.hostname')
                sleep 1 
            done

            clear
            banner
            echo -e "${GREEN} \n   Original url: "
            echo -e "------------------------------------------------"
            echo -e "${BRIGHT_GREEN} [ + ] https://${original_url}${GREEN}"
            echo -e "------------------------------------------------"

            echo -e -n "\n${GREEN} [ ? ] Do you want mask url? (Y/N): ${RESET}"
            read -r response
            response=${response:-"Y"}

            if [[ "$response" =~ ^[Yy][Ee][Ss]$ || "$response" =~ ^[Yy]$ ]]; then
                mask_url https://${original_url}
            else
                echo -e "\n${DARK_GREEN} [ ! ] Url masking skipped.${RESET}\n"
            fi
            ;;

        3)
            echo -e "${BRIGHT_GREEN} [ + ] Starting the application on port $port ...${RESET}"
            gunicorn --bind 0.0.0.0:$port web_app:app 2>/dev/null &  
            sleep 1
            echo -e "\n${BRIGHT_GREEN} [ + ] Starting Tunnelmole on port $port...${RESET}"
            sleep 2
            clear
            banner
            tunnelmole $port 
            sleep 1
            ;;

        *)
            echo -e "${DARK_GREEN} [ ! ] Please enter a valid number!${RESET}"
            sleep 1
            select_methode  
            ;;

    esac
}

#check_update
clean_background_process
install_python_dependencies
check_dependencies
select_methode

while true; do
    sleep 1
done