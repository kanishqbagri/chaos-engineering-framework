#!/bin/bash

# 🎬 Chaos Engineering Split-Screen Demo Script
# Designed for video recording with terminal + Docker Desktop split screen
# Shows real-time pod state transitions during chaos experiments

set -e

# Colors and formatting
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
BOLD='\033[1m'
NC='\033[0m'

# Demo configuration
DEMO_TITLE="🎬 Chaos Engineering Split-Screen Demo"
DEMO_VERSION="v1.0.0"
EXPERIMENT_DURATION=45
MONITORING_INTERVAL=3
DEMO_PAUSE=5

# Function to print colored output
print_header() {
    echo -e "${CYAN}${BOLD}$1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_chaos() {
    echo -e "${PURPLE}🎭 $1${NC}"
}

print_demo() {
    echo -e "${WHITE}${BOLD}$1${NC}"
}

print_video() {
    echo -e "${CYAN}🎬 $1${NC}"
}

# Function to display demo banner
show_demo_banner() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "╔══════════════════════════════════════════════════════════════════════════════╗"
    echo "║                                                                              ║"
    echo "║  🎬 CHAOS ENGINEERING SPLIT-SCREEN DEMO                                      ║"
    echo "║                                                                              ║"
    echo "║  Perfect for video recording with terminal + Docker Desktop                 ║"
    echo "║  Shows real-time pod state transitions during chaos experiments             ║"
    echo "║                                                                              ║"
    echo "╚══════════════════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Function to show video recording instructions
show_video_instructions() {
    print_video "📹 VIDEO RECORDING SETUP INSTRUCTIONS"
    echo ""
    print_info "For the best split-screen demo video:"
    echo ""
    echo "1. 🖥️  Terminal Setup:"
    echo "   - Open this terminal in the LEFT half of your screen"
    echo "   - Make terminal window large enough to see all output clearly"
    echo "   - Use a dark theme for better contrast"
    echo ""
    echo "2. 🐳 Docker Desktop Setup:"
    echo "   - Open Docker Desktop in the RIGHT half of your screen"
    echo "   - Navigate to: Containers → microservices-product-service"
    echo "   - Keep the pod list view open and visible"
    echo ""
    echo "3. 📱 Recording Setup:"
    echo "   - Use screen recording software (OBS, QuickTime, etc.)"
    echo "   - Record the entire screen or both windows"
    echo "   - Ensure both terminal and Docker Desktop are visible"
    echo ""
    echo "4. 🎯 What You'll See:"
    echo "   - Terminal: Real-time chaos experiment execution"
    echo "   - Docker Desktop: Pod state changes (Running → Terminating → Pending → Running)"
    echo "   - Live metrics and status updates"
    echo ""
    print_info "Press Enter when you're ready to start the demo..."
    read -r
}

# Function to show pre-demo status
show_pre_demo_status() {
    print_header "📊 Pre-Demo System Status"
    echo ""
    
    print_info "Checking prerequisites..."
    
    # Check kubectl
    if command -v kubectl &> /dev/null; then
        print_success "kubectl is available"
    else
        print_error "kubectl not found - please install kubectl"
        exit 1
    fi
    
    # Check cluster connectivity
    if kubectl cluster-info &> /dev/null; then
        print_success "Connected to Kubernetes cluster"
    else
        print_error "Cannot connect to Kubernetes cluster"
        exit 1
    fi
    
    # Check target namespace and pods
    print_info "Checking target service (product-service)..."
    if kubectl get namespace microservices-product-service &> /dev/null; then
        local pod_count=$(kubectl get pods -n microservices-product-service --no-headers | wc -l)
        if [ "$pod_count" -gt 0 ]; then
            print_success "Found $pod_count pod(s) in microservices-product-service namespace"
            
            # Show current pod status
            echo ""
            print_info "Current pod status:"
            kubectl get pods -n microservices-product-service --no-headers | while read -r line; do
                local pod_name=$(echo "$line" | awk '{print $1}')
                local status=$(echo "$line" | awk '{print $3}')
                local ready=$(echo "$line" | awk '{print $2}')
                local age=$(echo "$line" | awk '{print $5}')
                
                if [ "$status" = "Running" ] && [[ "$ready" == *"/"* ]]; then
                    print_success "  $pod_name: $status ($ready) - Age: $age"
                else
                    print_warning "  $pod_name: $status ($ready) - Age: $age"
                fi
            done
        else
            print_warning "No pods found in microservices-product-service namespace"
        fi
    else
        print_error "microservices-product-service namespace not found"
        exit 1
    fi
    
    echo ""
    print_info "System is ready for chaos experiment demo!"
    echo ""
}

# Function to run chaos experiment with live monitoring
run_chaos_experiment() {
    local experiment_name="pod-failure"
    local target_namespace="microservices-product-service"
    local experiment_file="experiments/service/pod-failure.yaml"
    
    print_chaos "🎭 STARTING CHAOS EXPERIMENT: Pod Failure"
    echo ""
    print_info "Target: $target_namespace"
    print_info "Duration: ${EXPERIMENT_DURATION} seconds"
    print_info "Monitoring interval: ${MONITORING_INTERVAL} seconds"
    echo ""
    
    # Show what will happen
    print_video "📹 WHAT YOU'LL SEE IN DOCKER DESKTOP:"
    echo "  1. Pods will show 'Running' status initially"
    echo "  2. During chaos: Pods will change to 'Terminating'"
    echo "  3. Kubernetes will create new pods (status: 'Pending' → 'Running')"
    echo "  4. Watch the pod age reset to show new pods"
    echo ""
    print_info "Press Enter to start the experiment..."
    read -r
    
    # Apply the chaos experiment
    print_chaos "Applying chaos experiment..."
    if kubectl apply -f "$experiment_file"; then
        print_success "Chaos experiment applied successfully"
    else
        print_error "Failed to apply chaos experiment"
        return 1
    fi
    
    echo ""
    print_video "🎬 EXPERIMENT IS NOW RUNNING!"
    print_info "Watch Docker Desktop for pod state changes..."
    echo ""
    
    # Monitor the experiment
    local start_time=$(date +%s)
    local end_time=$((start_time + EXPERIMENT_DURATION))
    
    while [ $(date +%s) -lt $end_time ]; do
        local current_time=$(date +%s)
        local elapsed=$((current_time - start_time))
        local remaining=$((end_time - current_time))
        
        # Clear screen and show status
        clear
        show_demo_banner
        
        print_chaos "🎭 CHAOS EXPERIMENT IN PROGRESS"
        echo ""
        print_info "Elapsed: ${elapsed}s | Remaining: ${remaining}s"
        echo ""
        
        # Show experiment status
        print_info "Experiment Status:"
        if kubectl get chaosengine "$experiment_name" -n litmus &> /dev/null; then
            local engine_status=$(kubectl get chaosengine "$experiment_name" -n litmus -o jsonpath='{.status.engineStatus}' 2>/dev/null || echo "Unknown")
            local experiment_status=$(kubectl get chaosengine "$experiment_name" -n litmus -o jsonpath='{.status.experiments[0].status}' 2>/dev/null || echo "Unknown")
            
            if [ "$engine_status" = "active" ]; then
                print_success "Engine Status: $engine_status"
            else
                print_warning "Engine Status: $engine_status"
            fi
            
            if [ "$experiment_status" = "Running" ]; then
                print_chaos "Experiment Status: $experiment_status"
            elif [ "$experiment_status" = "Completed" ]; then
                print_success "Experiment Status: $experiment_status"
            else
                print_warning "Experiment Status: $experiment_status"
            fi
        else
            print_error "ChaosEngine not found"
        fi
        
        echo ""
        
        # Show target pod status
        print_info "Target Pod Status (Watch Docker Desktop for changes):"
        if kubectl get pods -n "$target_namespace" --no-headers 2>/dev/null; then
            kubectl get pods -n "$target_namespace" --no-headers | while read -r line; do
                local pod_name=$(echo "$line" | awk '{print $1}')
                local status=$(echo "$line" | awk '{print $3}')
                local ready=$(echo "$line" | awk '{print $2}')
                local restarts=$(echo "$line" | awk '{print $4}')
                local age=$(echo "$line" | awk '{print $5}')
                
                if [ "$status" = "Running" ] && [[ "$ready" == *"/"* ]]; then
                    print_success "  $pod_name: $status ($ready) - Restarts: $restarts - Age: $age"
                else
                    print_warning "  $pod_name: $status ($ready) - Restarts: $restarts - Age: $age"
                fi
            done
        else
            print_warning "No pods found in target namespace"
        fi
        
        echo ""
        print_video "🎬 Watch Docker Desktop for real-time pod state transitions!"
        echo ""
        print_info "Next update in ${MONITORING_INTERVAL} seconds..."
        
        sleep $MONITORING_INTERVAL
    done
    
    # Show final results
    print_chaos "🎭 EXPERIMENT COMPLETED!"
    echo ""
    print_info "Final Results:"
    
    if kubectl get chaosresult "$experiment_name" -n litmus &> /dev/null; then
        local result_status=$(kubectl get chaosresult "$experiment_name" -n litmus -o jsonpath='{.status.experimentStatus.phase}' 2>/dev/null || echo "Unknown")
        local verdict=$(kubectl get chaosresult "$experiment_name" -n litmus -o jsonpath='{.status.experimentStatus.verdict}' 2>/dev/null || echo "Unknown")
        
        print_info "Result Status: $result_status"
        print_info "Verdict: $verdict"
        
        if [ "$verdict" = "Pass" ]; then
            print_success "✅ System showed resilience - pods recovered successfully!"
        else
            print_warning "⚠️  System had issues - review resilience measures"
        fi
    else
        print_warning "Experiment results not yet available"
    fi
    
    echo ""
    print_info "Final pod status:"
    kubectl get pods -n "$target_namespace" --no-headers | while read -r line; do
        local pod_name=$(echo "$line" | awk '{print $1}')
        local status=$(echo "$line" | awk '{print $3}')
        local ready=$(echo "$line" | awk '{print $2}')
        local restarts=$(echo "$line" | awk '{print $4}')
        local age=$(echo "$line" | awk '{print $5}')
        
        if [ "$status" = "Running" ] && [[ "$ready" == *"/"* ]]; then
            print_success "  $pod_name: $status ($ready) - Restarts: $restarts - Age: $age"
        else
            print_warning "  $pod_name: $status ($ready) - Restarts: $restarts - Age: $age"
        fi
    done
    
    echo ""
    print_video "🎬 Demo completed! Check your recording for the split-screen effect."
    echo ""
}

# Function to cleanup
cleanup_experiment() {
    print_info "Cleaning up experiment..."
    
    # Delete chaos engine
    kubectl delete chaosengine pod-failure -n litmus --ignore-not-found=true
    
    # Delete chaos result
    kubectl delete chaosresult pod-failure -n litmus --ignore-not-found=true
    
    print_success "Cleanup completed"
}

# Function to show demo summary
show_demo_summary() {
    print_header "📋 Demo Summary"
    echo ""
    print_info "What we demonstrated:"
    echo "  ✅ Chaos engineering in action"
    echo "  ✅ Pod failure and recovery"
    echo "  ✅ Kubernetes resilience mechanisms"
    echo "  ✅ Real-time monitoring and metrics"
    echo ""
    print_info "Key takeaways:"
    echo "  • Kubernetes automatically recovers from pod failures"
    echo "  • New pods are created to maintain service availability"
    echo "  • Chaos engineering validates system resilience"
    echo "  • Real-time monitoring shows the entire process"
    echo ""
    print_video "🎬 Perfect for demonstrating microservice resilience!"
    echo ""
}

# Function to handle cleanup on exit
cleanup_on_exit() {
    print_info "Cleaning up on exit..."
    cleanup_experiment
}

# Set up signal handlers
trap cleanup_on_exit EXIT INT TERM

# Main demo function
main() {
    show_demo_banner
    show_video_instructions
    show_pre_demo_status
    run_chaos_experiment
    show_demo_summary
    
    echo ""
    print_info "Press Enter to exit..."
    read -r
}

# Run the demo
main "$@"

