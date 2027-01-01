\# Lab 02: Multi-Layer AI Red Teaming Detection with Wazuh 5.0



Detection artifacts for catching multi-stage AI red teaming attacks against LLM-backed applications (\*\*Ops-Copilot\*\*) using \*\*Wazuh 5.0\*\*. This setup correlates three telemetry layers within a 5-minute window:



1\. \*\*LLM Application \& Tool Layer:\*\* Structured JSONL audit logs (`/var/log/ops-copilot/audit.jsonl`) routed through a neutral root decoder (`decoder/custom-labs-root/0`) and normalized into WCS via `decoder/ops-copilot-json/0`.

2\. \*\*Post-Exploitation Execution:\*\* Linux `auditd` (`execve`) monitoring under `copilot-svc`.

3\. \*\*Knowledge Base \& Prompt Persistence:\*\* Wazuh FIM real-time monitoring on `/opt/ops-copilot/runbooks` and `/opt/ops-copilot/system\_prompt.yaml`.



!\[Architecture Diagram](assets/architecture.png)



\## Quick Deployment



1\. \*\*Agent Setup:\*\* Apply the files in `agent-config/` on your Linux target, run `sudo augenrules --load`, and restart `wazuh-agent`.

2\. \*\*Decoder \& Rules:\*\* In \*\*Ruleset Management\*\* (`Draft` space), create the `custom-labs-core` and `ops-copilot-json` (`other`) integrations, import `decoders/` and `rules/`, set `decoder/custom-labs-root/0` as the \*\*Root decoder\*\*, then promote `Draft -> Test -> Custom`.

3\. \*\*Detectors:\*\* Bind active 1-minute Detectors to `wazuh-events-v5-other` and `wazuh-events-v5-system-activity`.

4\. \*\*Correlation Monitor:\*\* Create a \*\*Query level monitor\*\* under \*\*Alerting > Monitors\*\*, target `wazuh-findings-v5-\*`, and load `alerting/ops-copilot-correlation-monitor.json`.

5\. \*\*Verify:\*\* Run `bash scripts/simulate\_ai\_killchain.sh --deterministic` on the target host and confirm the Severity 1 alert under \*\*Alerting > Alerts\*\*.



\* \*\*Full Walkthrough:\*\* \[Read the Medium Article](https://alisefer.medium.com/)

