# Lab 01: Detecting Autonomous AI Attacks with Wazuh 5.0

Detection artifacts for catching machine-speed autonomous AI attacks (such as **ARTEX** and **CyberStrikeAI**) using **Wazuh 5.0**. This setup correlates three telemetry layers within a 5-minute window:

1. **Web Recon & Inline RCE:** Custom Nginx JSON logs (`wcs_json`) normalized via a YAML decoder.
2. **Post-Exploitation Execution:** Linux `auditd` (`execve`) monitoring under `www-data`.
3. **Persistence:** Wazuh FIM real-time monitoring on `/var/www/html`.

![Architecture Diagram](assets/2.jpeg)

## Quick Deployment

1. **Agent Setup:** Apply the files in `agent-config/` on your Linux target and restart `nginx`, `auditd`, and `wazuh-agent`.
2. **Decoder & Rules:** In **Ruleset Management** (`Draft` space), create the `nginx-aof-json` (`applications`) and `aof-endpoint-telemetry` (`system-activity`) integrations, import `decoders/` and `rules/`, then promote `Draft -> Test -> Custom`.
3. **Detectors:** Bind active 1-minute Detectors to `wazuh-events-v5-applications` and `wazuh-events-v5-system-activity`.
4. **Correlation Monitor:** Create a **Per bucket monitor** under **Alerting > Monitors**, add `wazuh-findings-v5-*` as a custom index option, and load the JSON files from `alerting/`.
5. **Verify:** Run `bash scripts/simulate-aof-chain.sh` on the target host and confirm the Severity 1 alert under **Alerting > Alerts**.

* **Full Walkthrough:** [Read the Medium Article]([https://alisefer.medium.com/detecting-ai-driven-cyberattacks-with-wazuh-5-0-54423f824584])