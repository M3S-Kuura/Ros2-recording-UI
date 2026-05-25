import webview
import subprocess
import logging

logging.basicConfig(
    level=logging.INFO, format="%(asctime)s [%(levelname)s] %(name)s: %(message)s"
)

logger = logging.getLogger(__name__)


class API:
    # Can be used to log messages to python console from javascript
    def log_info(self, msg):
        logger.info(msg)

    # Unified logic for running all the different scripts. You need to
    # create EventListener in javascript to pass the parameters (there are examples in main.js).
    def run_script(self, script):
        logger.info(f"Trying to run script: {script}")
        try:
            result = subprocess.run(
                [f"./scripts/{script}"],
                capture_output=True,
                text=True,
                check=True,
            )

            logger.info("Success")
            return {"success": True, "stdout": result.stdout, "stderr": result.stderr}

        except subprocess.CalledProcessError as e:
            logger.info("Error")
            return {"success": False, "stdout": e.stdout, "stderr": e.stderr}

    def run_topic_list(self):
        topics = {
            "/flir_left/image_raw": False,
            "/flir_right/image_raw": False,
            "/lidar_points": False,
            "/aux/image_color": False,
            "/left/cost": False,
            "/left/depth": False,
            "/left/image_rect": False,
            "/right/image_rect": False,
            "/imu/imu_data": False,
    }
        logger.info(f"Trying to run ros2-topics.sh")
        try:
            result = subprocess.run(
                [f"./scripts/ros2-topics.sh"],
                capture_output=True,
                text=True,
                check=True,
            )
            topic_list = result.stdout.splitlines()
            for key in topics:
                topics[key] = key in topic_list

            logger.info("Success")
            return {"success": True, "stdout": topics, "stderr": result.stderr}

        except subprocess.CalledProcessError as e:
            logger.info("Error")
            return {"success": False, "stdout": e.stdout, "stderr": e.stderr}

api = API()

webview.create_window(title="ROS2 UI", url="web/index.html", js_api=api, height=800)

webview.start()
