#!/bin/bash
# test_failures.sh
# Purpose: Simulate system stress and log tests for alert validation

echo "== Simulating High CPU usage =="
docker run --rm progrium/stress --cpu 2 --timeout 60 || true
sleep 5

echo "== Generating error logs =="
docker exec -it my-app bash -c 'for i in {1..20}; do echo "ERROR test log $i" >&2; sleep 0.5; done'

echo "== Stopping app container =="
docker stop my-app || true
sleep 30
docker start my-app || true

echo
echo "✅ Open Prometheus alerts:  http://localhost:9090/alerts"
echo "✅ Open Grafana → Explore → Loki to view logs"
