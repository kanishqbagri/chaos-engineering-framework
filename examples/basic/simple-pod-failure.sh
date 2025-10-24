#!/bin/bash

# Simple Pod Failure Example
# This script demonstrates a basic pod failure chaos experiment

echo "🎭 Starting Simple Pod Failure Experiment"
echo "Target: microservices-product-service"
echo "Duration: 60 seconds"
echo ""

# Apply the experiment
kubectl apply -f ../../litmus-integration/experiments/service/pod-failure.yaml

echo "✅ Experiment applied successfully"
echo "⏳ Experiment will run for 60 seconds..."
echo ""

# Monitor the experiment
for i in {1..12}; do
    echo "Status check $i/12:"
    kubectl get pods -n microservices-product-service
    echo ""
    sleep 5
done

echo "🎭 Experiment completed!"
echo "📊 Final status:"
kubectl get pods -n microservices-product-service
