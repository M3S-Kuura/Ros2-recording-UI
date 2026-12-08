async function runScript(script) {
  const result = await pywebview.api.run_script(script);

  var output = document.getElementById("output");

  const success_state = document.createElement("pre");
  const stdout = document.createElement("pre");
  const stderr = document.createElement("pre");
  success_state.textContent = "Success: " + result.success;
  stdout.textContent = "STDOUT: " + result.stdout;
  if (result.stderr && result.stderr.length > 0) {
    stderr.textContent = "STDERR: " + result.stderr;
    // error style
    stderr.style.color = "#ff4444";
    stderr.style.fontWeight = "bold";
  }

  output.innerHTML = "";
  output.appendChild(success_state);
  output.appendChild(stdout);
  output.appendChild(stderr);
}

async function runTopicList() {
  const result = await pywebview.api.run_topic_list();

  var output = document.getElementById("output");

  const success_state = document.createElement("pre");
  const stdout = document.createElement("pre");
  const stderr = document.createElement("pre");
  success_state.textContent = "Success: " + result.success;
  if (result.stderr && result.stderr.length > 0) {
    stderr.textContent = "STDERR: " + result.stderr;
    // error style
    stderr.style.color = "#ff4444";
    stderr.style.fontWeight = "bold";
  }

  output.innerHTML = "";
  output.appendChild(success_state);
  topics_str = "";

  for (const [topic, status] of Object.entries(result.stdout)) {
    const line = document.createElement("div");
    line.textContent = topic + " : " + (status ? "UP" : "DOWN");
    line.style.color = status ? "green" : "red";

    output.appendChild(line);
  }

  if (result.stderr && result.stderr.length > 0) {
    stderr.textContent = "STDERR: " + result.stderr;
    // error style
    stderr.style.color = "#ff4444";
    stderr.style.fontWeight = "bold";
  }

  output.appendChild(stderr);
}

document
  .getElementById("sfp-temp")
  .addEventListener("click", () => runScript("sfp-temperature.sh"));

document
  .getElementById("topic-disc")
  .addEventListener("click", () => runTopicList());

document
  .getElementById("webcam-record")
  .addEventListener("click", () => runScript("webcam-record-start.sh"));

document
  .getElementById("webcam-record-stop")
  .addEventListener("click", () => runScript("webcam-record-stop.sh"));

document
  .getElementById("ros2-record-start")
  .addEventListener("click", () => runScript("ros2-record-start.sh"));

document
  .getElementById("ros2-record-stop")
  .addEventListener("click", () => runScript("ros2-record-stop.sh"));

document
  .getElementById("can-record-start")
  .addEventListener("click", () => runScript("can-record-start.sh"));

document
  .getElementById("can-record-stop")
  .addEventListener("click", () => runScript("can-record-stop.sh"));

document
  .getElementById("all-drivers-up")
  .addEventListener("click", () => runScript("all-drivers-up.sh"));

document
  .getElementById("wifi-up")
  .addEventListener("click", () => runScript("wifi-up.sh"));

document
  .getElementById("wifi-down")
  .addEventListener("click", () => runScript("wifi-down.sh"));

document
  .getElementById("master-date")
  .addEventListener("click", () => runScript("master-date.sh"));

document
  .getElementById("flir-nondocker-up")
  .addEventListener("click", () => runScript("flir-start-native.sh"));

document
  .getElementById("flir-nondocker-down")
  .addEventListener("click", () => runScript("flir-stop-native.sh"));
		
document
  .getElementById("multisense-nondocker-up")
  .addEventListener("click", () => runScript("multisense-start-native.sh"));

document
  .getElementById("multisense-nondocker-down")
  .addEventListener("click", () => runScript("multisense-stop-native.sh"));

document
  .getElementById("lidar-nondocker-up")
  .addEventListener("click", () => runScript("lidar-start-native.sh"));

document
  .getElementById("lidar-nondocker-down")
  .addEventListener("click", () => runScript("lidar-stop-native.sh"));

document
  .getElementById("yolo-nondocker-up")
  .addEventListener("click", () => runScript("yolo-start-native.sh"));

document
  .getElementById("yolo-nondocker-down")
  .addEventListener("click", () => runScript("yolo-stop-native.sh"));

document
  .getElementById("yolo-docker-up")
    .addEventListener("click", () => runScript("yolo-driver-script.sh"));

document
  .getElementById("yolo-docker-down")
    .addEventListener("click", () => runScript("yolo-driver-stop.sh"));

document
  .getElementById("recorder-native-up")
    .addEventListener("click", () => runScript("ros2-native-record-start.sh"));

document
  .getElementById("recorder-native-down")
    .addEventListener("click", () => runScript("ros2-native-record-stop.sh"));

document
  .getElementById("execute-low-benchmark")
  .addEventListener("click", () => runScript("pidstat-start.sh"));

document
  .getElementById("execute-med-benchmark")
  .addEventListener("click", () => runScript("pidstat-stop.sh"));

document
  .getElementById("execute-high-benchmark")
  .addEventListener("click", () => runScript("execute-high-benchmark.sh"));

document
  .getElementById("start-paper-benchmark")
  .addEventListener("click", () => runScript("start-paper-benchmarks.sh"));
