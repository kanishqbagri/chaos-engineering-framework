# Chaos Engineering Framework

A comprehensive chaos engineering framework for Kubernetes environments, built with Litmus Chaos and Spring Boot.

## 🎯 Overview

This framework provides:
- **Chaos Experiments**: Pod failures, network latency, node failures
- **Real-time Monitoring**: Live experiment tracking and metrics
- **Web Dashboard**: User-friendly interface for chaos experiments
- **Kubernetes Integration**: Native K8s API integration
- **Litmus Integration**: Full Litmus Chaos operator support

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    Chaos Engineering Framework                  │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌─────────┐ │
│  │   Chaos     │  │   Litmus    │  │   Chaos    │  │  K8s    │ │
│  │    Core     │  │ Integration │  │ Dashboard  │  │  API    │ │
│  └─────────────┘  └─────────────┘  └─────────────┘  └─────────┘ │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐              │
│  │   Pod       │  │  Network   │  │  Node       │              │
│  │  Failure    │  │  Latency   │  │  Failure    │              │
│  └─────────────┘  └─────────────┘  └─────────────┘              │
└─────────────────────────────────────────────────────────────────┘
```

## 🚀 Quick Start

### Prerequisites
- Kubernetes cluster (v1.19+)
- kubectl configured
- Docker and Docker Compose
- Java 17+ (for development)
- Node.js 18+ (for dashboard development)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd chaos-engineering-framework
   ```

2. **Start the framework**
   ```bash
   docker-compose up -d
   ```

3. **Install Litmus Chaos**
   ```bash
   cd litmus-integration/scripts/setup
   ./install-litmus.sh
   ```

4. **Access the dashboard**
   - Dashboard: http://localhost:3001
   - Chaos Core API: http://localhost:8086
   - API Documentation: http://localhost:8086/swagger-ui.html

## 🧪 Running Chaos Experiments

### Pod Failure Experiment
```bash
kubectl apply -f litmus-integration/experiments/service/pod-failure.yaml
```

### Network Latency Experiment
```bash
kubectl apply -f litmus-integration/experiments/network/network-latency.yaml
```

### Node Failure Experiment
```bash
kubectl apply -f litmus-integration/experiments/infrastructure/node-failure.yaml
```

## 📊 Monitoring

### Real-time Experiment Tracking
- **Dashboard**: Live experiment status and metrics
- **API**: RESTful endpoints for experiment management
- **WebSocket**: Real-time updates for experiment progress

### Metrics
- Experiment success/failure rates
- Pod recovery times
- System resilience scores
- Resource utilization during chaos

## 🔧 Configuration

### Chaos Core Configuration
```yaml
chaos:
  litmus:
    namespace: litmus
    experiments:
      pod-failure:
        enabled: true
        duration: 60s
      network-latency:
        enabled: true
        duration: 30s
```

### Dashboard Configuration
```javascript
const config = {
  chaosCoreUrl: 'http://localhost:8086',
  updateInterval: 5000,
  experimentTimeout: 300000
};
```

## 📚 Documentation

- [Architecture Guide](docs/architecture/)
- [User Guides](docs/user-guides/)
- [API Documentation](docs/api-docs/)
- [Examples](examples/)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

- **Documentation**: Check the `docs/` directory
- **Issues**: Create an issue on GitHub
- **Discussions**: Use GitHub Discussions
