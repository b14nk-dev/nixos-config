function log() {
  case "$1" in
  "warn")
    echo -e "\e[1;93m[ WARN ] $2\e[0m"
    ;;
  "info")
    echo -e "\e[1;94m[ INFO ] $2\e[0m"
    ;;
  "error")
    echo -e "\e[1;91m[ ERROR ] $2\e[0m"
    ;;
  "success")
    echo -e "\e[1;92m[ SUCCESS ] $2\e[0m"
    ;;
  *)
    echo default
    ;;
  esac
}

function info() {
  log "info" "$1"
}

function warn() {
  log "warn" "$1"
}

function error() {
  log "error" "$1"
}

function success() {
  log "success" "$1"
}
