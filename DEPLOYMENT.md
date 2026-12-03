# EdgeNet Raspberry Pi Deployment

This guide helps you deploy the EdgeNet project on Raspberry Pi using Docker.

## Prerequisites

- Raspberry Pi 4 (recommended) with Raspberry Pi OS
- At least 4GB RAM
- Internet connection

## Quick Start

1. **Clone/Copy the project to your Raspberry Pi**
   ```bash
   # If using git
   git clone <repository-url>
   cd EdgeNet-main
   
   # Or copy the files directly
   ```

2. **Make scripts executable**
   ```bash
   chmod +x deploy.sh run_experiment.sh
   ```

3. **Run deployment script**
   ```bash
   ./deploy.sh
   ```

4. **Run experiments**
   ```bash
   # Run Iris experiment (default)
   ./run_experiment.sh iris
   
   # Run MNIST experiment
   ./run_experiment.sh mnist
   
   # Run feature extraction test
   ./run_experiment.sh feature-extraction
   ```

## Manual Deployment

If you prefer manual deployment:

1. **Install Docker**
   ```bash
   curl -fsSL https://get.docker.com -o get-docker.sh
   sudo sh get-docker.sh
   sudo usermod -aG docker $USER
   ```

2. **Install Docker Compose**
   ```bash
   sudo pip3 install docker-compose
   ```

3. **Build and run**
   ```bash
   docker-compose build
   docker-compose up -d
   ```

## Useful Commands

- **Check container status**: `docker-compose ps`
- **View logs**: `docker-compose logs -f`
- **Stop container**: `docker-compose down`
- **Rebuild**: `docker-compose build --no-cache`
- **Shell access**: `docker-compose exec edgenet bash`

## Troubleshooting

- **Out of memory**: Reduce batch sizes or use swap file
- **Build fails**: Ensure you have enough disk space (>2GB free)
- **Permission denied**: Make sure user is in docker group and restart session

## Performance Notes

- First build may take 30-60 minutes on Raspberry Pi
- TensorFlow operations will be slower on ARM architecture
- Consider using lighter models for better performance