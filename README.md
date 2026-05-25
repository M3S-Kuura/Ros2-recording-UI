# UI for the ROS2 car data gathering project

The UI uses pythonwebview for rendering html in a gtk gui window.

## config.env

In the root folder of this repository `touch config.env`. Populate it with the following variables:

```
ROUTER_PASSWORD=
SSH_PASSWORD=
SSH_ROOT_PASSWORD=
ROUTER_IP=
FLIR_COMPUTER_IP=
MULTISENSE_COMPUTER_IP=
LIDAR_COMPUTER_IP=
GPS_INTERFACE=
CAN_INTERFACE=
```

Add variables to list when needed for new scripts. If the value contains strings, quotation marks are needed.

## python3 setup

In root folder:

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

Run the UI:

```bash
source .venv/bin/activate
python3 main.py
```

If you're missing dependencies, consult the [pywebview installation page](https://pywebview.flowrl.com/guide/installation.html).

## Architecture of the ROS2 setup

```mermaid
flowchart TD
    ROS2 --- Orin
    ROS2 --- Nano
    ROS2 --- Pi
    subgraph ROS2_Machines
        Orin
        Nano
        Pi
    end
    subgraph Software
        ROS2
        UI
    end
    UI-->|orchestrates|ROS2_Machines
    Laptop-->|runs|UI
    style ROS2_Machines fill:#f114,stroke:#333
    style Software fill:#f342,stroke:#333
    Nano-->|runs|flir[Flir driver]
    Pi-->|runs|lidar[Lidar driver]
    Orin-->|runs|multisense[Multisense driver]
    Orin-->|records|Data_collection@{ shape: lin-cyl, label: "External hard drive"}
    subgraph ROS2_nodes
        multisense
        flir
        lidar
    end
```
