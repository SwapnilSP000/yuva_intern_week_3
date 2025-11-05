#!/bin/bash
# setup_monitoring.sh
# Purpose: Launch full monitoring and logging stack for Week 3

set -e

echo "==== Setting up Monitoring Stack ===="
docker compose down -v || true
docker compose up -d

echo
echo "Containers running:"
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo
echo "Access the services:"
echo "  🔹 Prometheus:   http://localhost:9090"
echo "  🔹 Grafana:      http://localhost:3000 (admin / admin)"
echo "  🔹 Loki:         http://localhost:3100"
echo "  🔹 Alertmanager: http://localhost:9093"
