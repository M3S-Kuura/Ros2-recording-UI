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

    output.appendChild(line)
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
  .getElementById("nuke")
  .addEventListener("click", () => runScript("nuke.sh"));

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
  .getElementById("time-offset")
  .addEventListener("click", () => runScript("time-offset.sh"));
