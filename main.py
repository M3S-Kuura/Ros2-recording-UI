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

            return {
                    "success": True,
                    "stdout": result.stdout,
                    "stderr": result.stderr
                }
            
        except subprocess.CalledProcessError as e:
            return {
                "success": False,
                "stdout": e.stdout,
                "stderr": e.stderr
            }
api = API()


html = """
<!DOCTYPE html>
<html>
<body>
    <button onclick="runScript()">Run Script</button>

    <pre id="output"></pre>

    <script>
        async function runScript() {
            const result = await pywebview.api.run_script();

            document.getElementById("output").textContent =
                "Success: " + result.success + "\\n\\n" +
                "STDOUT:\\n" + result.stdout + "\\n\\n" +
                "STDERR:\\n" + result.stderr;
        }
    </script>
</body>
</html>
"""

webview.create_window(
    "ROS2 UI",
    html=html,
    js_api=api
)

webview.start()
