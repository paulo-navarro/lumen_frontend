# Lumen Frontend

A modern web application built with React, TypeScript, and Vite.

## Prerequisites

Before you begin, make sure you have the following installed on your system:

- **Docker**: Required for containerization and development environment
- **Make**: Required for running build commands and automation

### Installing Prerequisites

#### Docker
- **Linux**: Follow the [official Docker installation guide](https://docs.docker.com/engine/install/)
- **macOS**: Download [Docker Desktop for Mac](https://docs.docker.com/desktop/mac/install/)
- **Windows**: Download [Docker Desktop for Windows](https://docs.docker.com/desktop/windows/install/)

#### Make
- **Linux (Ubuntu/Debian)**: `sudo apt-get install build-essential`
- **Linux (CentOS/RHEL)**: `sudo yum groupinstall "Development Tools"`
- **macOS**: Install Xcode Command Line Tools: `xcode-select --install`
- **Windows**: Install via [Chocolatey](https://chocolatey.org/): `choco install make`

## Quick Start

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd lumen
   ```

2. **Run the application**:
   ```bash
   make
   ```

That's it! The application will be available at: **http://localhost:5173/**

## Available Commands

- `make` - Build and start the development server
- `make build` - Build the application for production
- `make clean` - Clean up Docker containers and images

## Tech Stack

- **React** - Frontend library
- **TypeScript** - Type-safe JavaScript
- **Vite** - Fast build tool and dev server
- **Docker** - Containerization
- **Nginx** - Web server for production

## Development

The application runs in a Docker container with hot-reload enabled for development. Any changes you make to the source code will be automatically reflected in the browser.

## Project Structure

```
src/
├── components/     # Reusable UI components
├── lib/           # Utility functions and helpers
├── assets/        # Static assets
└── ...
```