#!/bin/bash

RED="\e[31m"
YELLOW="\e[33m"
GREEN="\e[32m"
CYAN="\e[36m"
MAGENTA="\e[35m"
RESET="\e[0m"

BAR_WIDTH=20

# Function to create a bar graph
progress_bar() {
  local usage=$1
  local filled=$((usage * BAR_WIDTH / 100))
  local empty=$((BAR_WIDTH - filled))
  local bar=""
  for ((i = 0; i < filled; i++)); do bar+="#"; done
  for ((i = 0; i < empty; i++)); do bar+="-"; done

  # Color based on usage
  if [ "$usage" -lt 50 ]; then
    color=$GREEN
  elif [ "$usage" -lt 80 ]; then
    color=$YELLOW
  else
    color=$RED
  fi
  echo -e "${color}[${bar}] ${usage}%${RESET}"
}

# General Information
getGeneralInfo() {
  echo -e "\n${MAGENTA}=== SYSTEM GENERAL INFORMATION ===${RESET}"
  os_info=$(lsb_release -d 2>/dev/null | cut -f2)
  kernel=$(uname -r)
  uptime_info=$(uptime -p)
  users=$(who | awk '{print $1}' | sort | uniq | tr '\n' ' ')

  echo -e "${CYAN}OS & Kernel:${RESET} $os_info | $kernel"
  echo -e "${CYAN}Uptime:${RESET} $uptime_info"
  echo -e "${CYAN}Logged-in Users:${RESET} $users"
  echo "--------------------------------------------------"
}

# CPU Scan
cpuScan() {
  echo -e "\n${MAGENTA}=== CPU SCAN ===${RESET}"
  cores=$(nproc)
  load=$(uptime | awk -F 'load average:' '{print $2}' | sed 's/^ //')
  cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')

  echo -e "${CYAN}Cores:${RESET} $cores"
  echo -e "${CYAN}Load Average (1,5,15 min):${RESET} $load"
  echo -e "${CYAN}CPU Usage:${RESET}"
  progress_bar $cpu_usage
  echo "--------------------------------------------------"
}

# Memory Scan
memoryScan() {
  echo -e "\n${MAGENTA}=== MEMORY SCAN ===${RESET}"
  mem_total=$(free -m | awk '/Mem:/ {print $2}')
  mem_used=$(free -m | awk '/Mem:/ {print $3}')
  mem_free=$(free -m | awk '/Mem:/ {print $4}')
  mem_avail=$(free -m | awk '/Mem:/ {print $7}')
  mem_usage=$((mem_used * 100 / mem_total))

  echo -e "${CYAN}Total:${RESET} ${mem_total}MB | ${CYAN}Used:${RESET} ${mem_used}MB | ${CYAN}Free:${RESET} ${mem_free}MB | ${CYAN}Available:${RESET} ${mem_avail}MB"
  echo -e "${CYAN}Usage:${RESET}"
  progress_bar $mem_usage
  echo "--------------------------------------------------"
}

# Disk Scan
diskScan() {
  echo -e "\n${MAGENTA}=== DISK SCAN ===${RESET}"
  df -h --output=source,size,used,avail,pcent,target | grep -vE 'tmpfs|snap|none' | while read line; do
    src=$(echo $line | awk '{print $1}')
    size=$(echo $line | awk '{print $2}')
    used=$(echo $line | awk '{print $3}')
    avail=$(echo $line | awk '{print $4}')
    pct=$(echo $line | awk '{print $5}' | tr -d '%')
    target=$(echo $line | awk '{print $6}')

    echo -e "${CYAN}${target}:${RESET} $used/$size used"
    progress_bar $pct
  done
  echo "--------------------------------------------------"
}

# Top Processes
topProcessesScan() {
  echo -e "\n${MAGENTA}=== TOP PROCESSES ===${RESET}"

  echo -e "${CYAN}Top 5 CPU Processes:${RESET}"
  ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6 | awk 'NR==1{print $0} NR>1{printf "%s%-6s %-10s %-5s %-5s %s%s\n","\033[0m",$1,$2,$3,$4,$5,"\033[0m"}'

  echo -e "${CYAN}Top 5 Memory Processes:${RESET}"
  ps -eo pid,user,%cpu,%mem,comm --sort=-%mem | head -n 6 | awk 'NR==1{print $0} NR>1{printf "%s%-6s %-10s %-5s %-5s %s%s\n","\033[0m",$1,$2,$3,$4,$5,"\033[0m"}'
  echo "--------------------------------------------------"
}

#header/title
echo -e "${GREEN}
███████╗ ██████╗ ██████╗ ███████╗███████╗
██╔════╝██╔═══██╗██╔══██╗██╔════╝██╔════╝
█████╗  ██║   ██║██████╔╝█████╗  █████╗  
██╔══╝  ██║   ██║██╔═══╝ ██╔══╝  ██╔══╝  
███████╗╚██████╔╝██║     ███████╗███████╗
╚══════╝ ╚═════╝ ╚═╝     ╚══════╝╚══════╝

███████╗██████╗  █████╗ ██████╗ ███████╗
██╔════╝██╔══██╗██╔══██╗██╔══██╗██╔════╝
█████╗  ██████╔╝███████║██████╔╝█████╗  
██╔══╝  ██╔═══╝ ██╔══██║██╔═══╝ ██╔══╝  
███████╗██║     ██║  ██║██║     ███████╗
╚══════╝╚═╝     ╚═╝  ╚═╝╚═╝     ╚══════╝

           SERVER PERFORMANCE STATS
${RESET}"

echo -e "${YELLOW}Welcome to Server Performance Stats${RESET}"
echo -e "${YELLOW}Select the type of scan you want to perform:${RESET}"

# action menu

PS3="Enter your choice [1-6]:"
select type in "System General Information" "CPU Scan" "Memory Scan" "Disk Scan" "Top Processes" "Exit"; do
  case $REPLY in
  1)
    getGeneralInfo
    ;;
  2)
    cpuScan
    ;;
  3)
    memoryScan
    ;;
  4)
    diskScan
    ;;
  5)
    topProcessesScan
    ;;
  6)
    echo -e "${GREEN}Exiting...\nThank you for using Server Performance Stats!${RESET}"
    exit 0
    ;;
  *) echo -e "${RED}Invalid option, try again.${RESET}" ;;
  esac
done
