# AI Sandbox Setup

A lightweight Docker-based development sandbox for safely experimenting with AI coding tools like Claude Code on your local machine.

## Folder Structure

Here’s the structure I currently use:

```
coding-projects/
│
├── sandbox/
│ ├── Dockerfile
│ └── run.sh
│
├── project-a/
├── project-b/
└── project-c/
```

## What Goes Where

`coding-projects/`

This is the parent folder that contains all your coding projects.

`sandbox/`

This folder contains the Docker sandbox setup itself.

Files:

- Dockerfile → defines the development environment
- run.sh → helper script for building/running the container
- project-a/, project-b/, etc → Your actual coding projects.

When running the sandbox, you choose which project to mount into the container.

That means the AI only sees the specific project you pass in.

## What's Inside the Setup

Dockerfile

The Dockerfile creates a minimal Ubuntu-based development environment with:

- Ubuntu 22.04
- Node.js
- Claude Code
- A non-root user called dev

The container starts inside:

`/workspace`

Your selected project folder gets mounted there.

`run.sh`

The run.sh script is a small helper CLI for:

- Building the Docker image
- Running the sandbox
- Opening a shell inside the running container

## Prerequisites

Install:

- Docker Desktop
- A Claude Code account/setup

You should also already have: `~/.config/claude` on your local machine.
That folder is mounted into the container as read-only.

## How to Use

1. Clone the Repository
   `git clone <your-repo-url>`
2. Go Into the Sandbox Folder
   `cd coding-projects/sandbox`
3. Build the Docker Image
   `./run.sh build`

   This builds the Docker image: `my-dev-sandbox`

5. Run a Project Inside the Sandbox

Example:

`./run.sh run ../project-a`

This will:

- Start the container
- Mount project-a into /workspace
- Expose port 3000
- Limit container resources
- Launch an interactive terminal
- Opening a Shell in the Running Container

If the sandbox is already running:

`./run.sh shell`

This opens a bash shell inside the container.

## Resource Limits

The container currently runs with:

```
--memory=4g
--cpus=2
```

You can adjust these inside run.sh depending on your machine.
