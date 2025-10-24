#!/bin/bash

# Multi-Service Chaos Example
# This script runs chaos experiments on multiple services

SERVICES=("user-service" "product-service" "order-service")
EXPERIMENT_DURATION=120

echo "🎭 Starting Multi-Service Chaos Experiment"
echo "Services: ${SERVICES[*]}"
echo "Duration: $EXPERIMENT_DURATION seconds"
echo ""

for service in "${SERVICES[@]}"; do
    echo "🎯 Running chaos on $service..."
    
    # Apply pod failure experiment
    kubectl apply -f ../../litmus-integration/experiments/service/pod-failure.yaml
    
    echo "⏳ Waiting for experiment to complete..."
    sleep 30
    
    echo "✅ Chaos experiment completed for $service"
    echo ""
done

echo "🎭 All chaos experiments completed!"
