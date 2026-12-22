#!/usr/bin/env bash
# Start, stop or check an EC2 instance and wait until it reaches the new state.
# Usage: ./instance-control.sh start|stop|status <instance_id>
set -euo pipefail
action="${1:?start|stop|status}"; id="${2:?instance id}"

case "$action" in
  start)  aws ec2 start-instances --instance-ids "$id" >/dev/null
          aws ec2 wait instance-running --instance-ids "$id" ;;
  stop)   aws ec2 stop-instances --instance-ids "$id" >/dev/null
          aws ec2 wait instance-stopped --instance-ids "$id" ;;
  status) ;;
  *)      echo "Unknown action: $action" >&2; exit 1 ;;
esac
aws ec2 describe-instances --instance-ids "$id" \
  --query 'Reservations[0].Instances[0].[InstanceId,State.Name,PublicIpAddress]' --output text
