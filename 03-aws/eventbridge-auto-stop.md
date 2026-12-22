# Auto-stop lab instances with Amazon EventBridge

Problem: lab EC2 instances left running overnight cost money.

What I set up:
1. Tagged lab instances `AutoStop=true`.
2. EventBridge Scheduler: a schedule (for example every day at 22:00, or a one-time schedule 2 hours after start) with the target **EC2 StopInstances**.
3. An execution role limited to stopping tagged instances: [eventbridge-stop-ec2.json](policies/eventbridge-stop-ec2.json).
4. Tested by starting an instance (`./scripts/instance-control.sh start i-...`) and watching it stop on schedule.

What I learned: the schedule needs its own IAM role, and a tag condition keeps it from stopping instances it should not touch.
