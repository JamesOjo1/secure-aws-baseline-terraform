# network

Boundary protection basics:

- VPC with DNS support, flow logs (ALL traffic) to a retained CloudWatch log
  group, delivered by a role scoped to that one log group.
- Default security group stripped of all rules - the classic silent
  misconfiguration, closed by default.
- Example application security group: HTTPS in from explicitly scoped CIDRs
  (the root module refuses `0.0.0.0/0`), HTTPS out only, no admin ports.

Maps to NIST SP 800-53 SC-7 (boundary protection), AC-4 (information flow
enforcement), and AU-6/SI-4 (audit review / system monitoring) themes.
