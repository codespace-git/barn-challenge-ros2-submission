# BARN Workspace

This repository contains the ROS 2 Jazzy workspace and Apptainer definition file required to build and run the BARN simulation environment.

## Prerequisites

- Linux system
- Apptainer installed
- Internet access during container build (required for installing ROS dependencies)

---

## Repository Structure

The repository should have the following structure:

```text
barn_ws/
├── Singularityfile.def
└── src/
    └── The-Barn-Challenge-Ros2/
        ├── jackal_helper/
        ├── res/
        └── report_test.py
```

All commands below should be executed from the repository root:

```bash
cd /path/to/barn_ws
```

---

## Building the Apptainer Container

From the `barn_ws` directory:

```bash
sudo apptainer build barn.sif Singularityfile.def
```

This will create the Apptainer image:

```text
barn.sif
```

inside the `barn_ws` directory.

The build process installs the required ROS 2 Jazzy dependencies and builds the ROS workspace inside the container.

---

## Running the Container

From the `barn_ws` directory:

```bash
apptainer shell barn.sif
```

or, if root privileges are required:

```bash
sudo apptainer shell barn.sif
```

After entering the container, the ROS environment and workspace environment are already configured, and the working directory is automatically set to `/barn_ws`.

> **Note:** The container's `/barn_ws` is separate from any `barn_ws` folder on your host machine. If Apptainer appears to preserve your host's current working directory, make sure you are looking at `/barn_ws` (the container path) and not a host path of the same name.

---

## Launching the BARN Simulation

A `barn_launch` command is available inside the container as a shortcut for the full `ros2 launch` invocation.

From inside the container:

```bash
barn_launch 0
```

The number is the `world_idx` parameter, which selects the simulation world. To launch a different world, change the value:

```bash
barn_launch <world_number>
```

---

## Running Commands Without Entering the Container

Commands can also be executed directly from the `barn_ws` directory, without opening an interactive shell:

```bash
apptainer exec barn.sif <command>
```

Example — launching a simulation world directly:

```bash
apptainer exec barn.sif barn_launch 0
```

Example — running a raw ROS 2 command:

```bash
apptainer exec barn.sif ros2 --help
```