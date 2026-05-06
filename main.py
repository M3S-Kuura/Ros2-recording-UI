import webview
import subprocess


class API:
    def run_script(self):
        try:
            result = subprocess.run(
                ["./scripts/sfp-temperature.sh"],
                capture_output=True,
                text=True,
                check=True
            )

            output = {
                    "success": True,
                    "stdout": result.stdout,
                    "stderr": result.stderr
            }
            return output
        except subprocess.CalledProcessError as e:
            output = {
                "success": False,
                "stdout": e.stdout,
                "stderr": e.stderr
            } 
            return output

api = API()

webview.create_window(
    title="ROS2 UI",
    url="web/index.html",
    js_api=api
)

webview.start()
