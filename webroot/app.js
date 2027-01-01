(function () {
  "use strict";
  const $ = id => document.getElementById(id);
  const name = $("deviceName"), meta = $("deviceMeta"), report = $("report");
  const caps = $("capabilities"), actionStatus = $("actionStatus"), monitor = $("monitor");
  let moduleDir = "/data/adb/modules/realui";

  function escShell(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'";
  }
  function bridgeReady() {
    return window.ksu && typeof window.ksu.exec === "function";
  }
  function run(command) {
    if (!bridgeReady()) throw new Error("Open RealUI from KernelSU Manager. Browser preview cannot run root commands.");
    return String(window.ksu.exec(command) || "");
  }
  function setCap(label, value) {
    const row = Array.from(caps.querySelectorAll(".cap-row")).find(x => x.firstElementChild.textContent === label);
    if (!row) return;
    const badge = row.querySelector("b");
    badge.textContent = value;
    badge.className = value === "Present" || value === "Detected" ? "good" : value === "Not detected" ? "warn" : "unknown";
  }
  function discoverModuleDir() {
    try {
      if (typeof window.ksu.moduleInfo === "function") {
        const info = JSON.parse(window.ksu.moduleInfo());
        if (info.moduleDir && /^\/data\/adb\/modules\/[a-zA-Z0-9._-]+$/.test(info.moduleDir)) moduleDir = info.moduleDir;
      }
    } catch (_) {}
  }
  function refreshMonitor() {
    if (!bridgeReady() || !monitor) return;
    try {
      discoverModuleDir();
      const raw = run("sh " + escShell(moduleDir + "/core/live-monitor.sh"));
      const values = {};
      raw.split(String.fromCharCode(10)).forEach(line => {
        const i = line.indexOf("=");
        if (i > 0) values[line.slice(0, i)] = line.slice(i + 1).trim();
      });
      const rows = [
        ["Battery", values.BATTERY_PERCENT && values.BATTERY_PERCENT !== "unavailable" ? values.BATTERY_PERCENT + "%" : "Unavailable"],
        ["Battery status", values.BATTERY_STATUS || "Unavailable"],
        ["CPU frequency", values.CPU_FREQ_KHZ && values.CPU_FREQ_KHZ !== "unavailable" ? values.CPU_FREQ_KHZ + " kHz" : "Unavailable"],
        ["Memory", values.MEMORY || "Unavailable"],
        ["Uptime", values.UPTIME || "Unavailable"],
        ["Thermal zones", values.THERMAL_ZONES || "Unavailable"]
      ];
      monitor.replaceChildren();
      rows.forEach(([label, value]) => {
        const row = document.createElement("div");
        const key = document.createElement("span");
        const result = document.createElement("b");
        row.className = "cap-row";
        result.className = "unknown";
        key.textContent = label;
        result.textContent = value;
        row.append(key, result);
        monitor.append(row);
      });
    } catch (error) {
      monitor.textContent = "Monitor unavailable: " + String(error);
    }
  }
  function refresh() {
    if (!bridgeReady()) {
      name.textContent = "RealUI browser preview";
      meta.textContent = "KernelSU bridge unavailable";
      report.textContent = "Open this page from the RealUI module in KernelSU Manager to run diagnostics.";
      return;
    }
    try {
      discoverModuleDir();
      const raw = run("sh " + escShell(moduleDir + "/core/device-detect.sh") + "; echo; sh " +
        escShell(moduleDir + "/core/capabilities.sh") + "; echo; sh " +
        escShell(moduleDir + "/core/feature-engine.sh"));
      const lines = raw.split(String.fromCharCode(10));
      const model = lines.find(x => x.startsWith("Model:")) || "";
      const android = lines.find(x => x.startsWith("Android release:")) || "";
      name.textContent = model.replace(/^Model:\\s*/, "") || "Android device";
      meta.textContent = (android || "Android version unavailable") + " · RealUI 1.1.0";
      report.textContent = raw || "No diagnostic output returned.";
      setCap("KernelSU bridge", raw.includes("KERNELSU=detected") ? "Detected" : "Not detected");
      setCap("CPU interfaces", raw.includes("CPU_SYSFS=present") ? "Present" : "Not detected");
      setCap("Power interfaces", raw.includes("POWER_SUPPLY_SYSFS=present") ? "Present" : "Not detected");
      setCap("Network interfaces", raw.includes("NETWORK_SYSFS=present") ? "Present" : "Not detected");
      if (actionStatus) actionStatus.textContent = "Diagnostics updated.";
      refreshMonitor();
    } catch (error) {
      name.textContent = "Scan failed";
      meta.textContent = "KernelSU command error";
      report.textContent = String(error);
    }
  }
  function recovery(action) {
    try {
      discoverModuleDir();
      const output = run("sh " + escShell(moduleDir + "/core/recovery.sh") + " " + action);
      actionStatus.textContent = output || ("Recovery action '" + action + "' completed.");
      if (window.ksu.toast) window.ksu.toast("RealUI: " + action + " complete");
    } catch (error) {
      actionStatus.textContent = "Recovery failed: " + String(error);
    }
  }
  $("refresh").addEventListener("click", refresh);
  $("monitorRefresh").addEventListener("click", refreshMonitor);
  document.querySelectorAll("[data-recovery]").forEach(button => {
    button.addEventListener("click", () => recovery(button.dataset.recovery));
  });
  refresh();
  refreshMonitor();
})();
