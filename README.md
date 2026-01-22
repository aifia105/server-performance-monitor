# Server Performance Stats

A Interactive Bash CLI tool for monitoring server performance and system resources.

## Features

-  **System General Information** - OS details, kernel version, uptime, and logged-in users
-  **CPU Scan** - CPU cores, load average, and usage with visual progress bars
-  **Memory Scan** - Total, used, free, and available memory with usage visualization
-  **Disk Scan** - Disk space usage for all mounted partitions
-  **Top Processes** - Top 5 CPU and memory-consuming processes
-  **Color-coded displays** - Visual progress bars with color indicators (green/yellow/red based on usage)

## Requirements

- Linux operating system
- Bash shell
- Standard utilities: `free`, `df`, `ps`, `uptime`, `top`, `lsb_release`

## Installation

1. Clone this repository:
```bash
git clone https://github.com/yourusername/server-stats.git
cd server-stats
```

2. Make the script executable:
```bash
chmod +x server-stats.sh
```

## Usage

Run the script:
```bash
./server-stats.sh
```

You'll be presented with an interactive menu:
```
1) System General Information
2) CPU Scan
3) Memory Scan
4) Disk Scan
5) Top Processes
6) Exit
```

Enter the number corresponding to the scan you want to perform.

## Example Output

The script provides visual progress bars for resource usage:
- 🟢 Green: < 50% usage
- 🟡 Yellow: 50-79% usage
- 🔴 Red: ≥ 80% usage

## Contributing

Contributions are welcome! Feel free to open issues or submit pull requests.

## License

This project is open source. Please add a LICENSE file with your chosen license.

## Author

Created with for system administrators and DevOps professionals
