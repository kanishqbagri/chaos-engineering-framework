# 🎬 Chaos Engineering Split-Screen Demo Video Guide

## Overview

This guide helps you create professional demo videos showing chaos engineering experiments with a split-screen setup: terminal on the left, Docker Desktop on the right, showcasing real-time pod state transitions.

## 🎯 Demo Script

Use the specialized split-screen demo script:

```bash
cd microservice-testing-lab/chaos-engineering
./chaos-demo-split-screen.sh
```

## 📹 Video Recording Setup

### 1. Screen Layout Setup

#### **Left Side - Terminal:**
- Open terminal in **LEFT half** of screen
- Use **full height** of screen
- **Dark theme** for better contrast
- **Large font size** (14-16pt) for readability
- **Monospace font** (Fira Code, JetBrains Mono, etc.)

#### **Right Side - Docker Desktop:**
- Open Docker Desktop in **RIGHT half** of screen
- Navigate to: **Containers** → **microservices-product-service**
- Keep **pod list view** open and visible
- Ensure **auto-refresh** is enabled
- **Expand the view** to show pod details clearly

### 2. Recording Software Setup

#### **Option A: OBS Studio (Recommended)**
```bash
# Install OBS Studio
# macOS: brew install --cask obs
# Linux: sudo apt install obs-studio
# Windows: Download from obsproject.com
```

**OBS Settings:**
- **Canvas Resolution**: 1920x1080 or 2560x1440
- **Output Resolution**: 1920x1080
- **Frame Rate**: 30 FPS
- **Bitrate**: 2500-5000 kbps
- **Audio**: 44.1 kHz, 128 kbps

**Scene Setup:**
1. Add **Display Capture** source
2. Set **Display** to your main monitor
3. **Crop** to capture both windows
4. Add **Audio Output Capture** for system audio

#### **Option B: QuickTime (macOS)**
- **File** → **New Screen Recording**
- **Options** → **Microphone**: None (for clean audio)
- **Options** → **Quality**: High
- **Click and drag** to select recording area

#### **Option C: Built-in Screen Recorder (Linux)**
```bash
# Using SimpleScreenRecorder
sudo apt install simplescreenrecorder

# Or using ffmpeg
ffmpeg -f x11grab -s 1920x1080 -i :0.0 -r 30 output.mp4
```

### 3. Audio Setup

#### **Clean Audio Recording:**
- **Mute system sounds** (notifications, alerts)
- **Close unnecessary applications**
- **Use external microphone** if available
- **Test audio levels** before recording

#### **Optional: Voice Narration**
- **Script preparation**: Prepare talking points
- **Microphone**: Use headset or external mic
- **Audio levels**: Test and adjust before recording

## 🎬 Recording Process

### Pre-Recording Checklist

1. **✅ System Setup:**
   - [ ] Terminal positioned on left half
   - [ ] Docker Desktop positioned on right half
   - [ ] Both applications visible and properly sized
   - [ ] No unnecessary windows open

2. **✅ Recording Software:**
   - [ ] OBS/recording software configured
   - [ ] Audio levels tested
   - [ ] Recording area properly selected
   - [ ] Storage space available (5-10GB)

3. **✅ Demo Environment:**
   - [ ] Kubernetes cluster running
   - [ ] Microservices deployed
   - [ ] Chaos experiments available
   - [ ] Network connection stable

### Recording Steps

1. **Start Recording:**
   ```bash
   # Begin screen recording
   # Start with a 3-second countdown
   ```

2. **Run Demo Script:**
   ```bash
   ./chaos-demo-split-screen.sh
   ```

3. **Follow Script Prompts:**
   - Script will guide you through each step
   - Pause for dramatic effect at key moments
   - Point out pod state changes in Docker Desktop

4. **Key Moments to Highlight:**
   - **Initial state**: Show running pods
   - **Chaos injection**: Pods start terminating
   - **Recovery process**: New pods being created
   - **Final state**: System restored

### Post-Recording

1. **Stop Recording:**
   - Let script complete naturally
   - Add 2-3 seconds at the end
   - Stop recording cleanly

2. **Video Editing (Optional):**
   - **Trim** start/end for clean cuts
   - **Add titles** and **transitions**
   - **Speed up** long waiting periods
   - **Add annotations** for key moments

## 🎭 Demo Script Features

### **Automatic Timing:**
- **45-second experiment** duration
- **3-second monitoring** intervals
- **Automatic cleanup** on exit
- **Clear status updates** throughout

### **Visual Elements:**
- **Color-coded status** messages
- **Real-time metrics** display
- **Progress indicators** and timers
- **Clear section headers**

### **Interactive Elements:**
- **Pause for setup** instructions
- **Manual confirmation** before starting
- **Clear explanations** of what to watch
- **Summary of results** at the end

## 📊 What Viewers Will See

### **Terminal Side (Left):**
- Chaos experiment execution
- Real-time status updates
- Pod health metrics
- Experiment progress
- Results and analysis

### **Docker Desktop Side (Right):**
- **Initial State**: Pods showing "Running"
- **Chaos Injection**: Pods changing to "Terminating"
- **Recovery Process**: New pods in "Pending" state
- **Final State**: New pods "Running" with fresh age timestamps

## 🎯 Pro Tips for Great Videos

### **Visual Quality:**
- **High resolution** recording (1080p minimum)
- **Consistent lighting** in your workspace
- **Clean desktop** background
- **Professional window** arrangements

### **Content Quality:**
- **Practice the demo** before recording
- **Know your talking points** if narrating
- **Keep it concise** (5-10 minutes max)
- **Focus on key moments** of pod transitions

### **Technical Quality:**
- **Stable internet** connection
- **Sufficient system resources** (CPU, RAM)
- **Good audio quality** (no background noise)
- **Smooth recording** (no frame drops)

## 🚀 Advanced Recording Techniques

### **Multi-Angle Recording:**
- **Terminal**: Close-up of command execution
- **Docker Desktop**: Focus on pod state changes
- **Split-screen**: Both views simultaneously
- **Full-screen**: Individual application views

### **Time-lapse Effects:**
- **Speed up** long monitoring periods
- **Slow down** critical pod transitions
- **Add zoom effects** on important moments
- **Highlight** key status changes

### **Professional Touches:**
- **Intro/outro** slides
- **Chapter markers** for different phases
- **Callout annotations** for important details
- **Smooth transitions** between sections

## 📱 Sharing Your Video

### **Export Settings:**
- **Format**: MP4 (H.264)
- **Resolution**: 1920x1080
- **Frame Rate**: 30 FPS
- **Bitrate**: 5-10 Mbps
- **Audio**: AAC, 128 kbps

### **Upload Platforms:**
- **YouTube**: For public sharing
- **Vimeo**: For professional presentations
- **Internal sharing**: Company platforms
- **GitHub**: For technical documentation

## 🔧 Troubleshooting

### **Common Issues:**

#### **Recording Quality:**
- **Low frame rate**: Reduce resolution or bitrate
- **Audio sync issues**: Check audio sample rates
- **File size too large**: Compress or reduce quality

#### **Demo Issues:**
- **Pods not changing**: Check chaos experiment status
- **Slow transitions**: Increase monitoring interval
- **Script errors**: Verify prerequisites

#### **Technical Problems:**
- **System performance**: Close unnecessary applications
- **Storage space**: Free up disk space
- **Network issues**: Check cluster connectivity

### **Quick Fixes:**
```bash
# Check system resources
htop

# Check disk space
df -h

# Check network connectivity
kubectl cluster-info

# Restart demo if needed
./chaos-demo-split-screen.sh
```

## 📚 Example Video Script

### **Opening (0-30 seconds):**
"Today I'll demonstrate chaos engineering with a split-screen setup. On the left, you'll see the chaos experiment script running in the terminal. On the right, Docker Desktop will show real-time pod state transitions."

### **Setup (30-60 seconds):**
"First, let me show you the current system state. We have several pods running in the microservices-product-service namespace. Notice they're all in 'Running' status with their current age."

### **Chaos Injection (60-120 seconds):**
"Now I'll inject chaos by terminating pods. Watch as the pods change from 'Running' to 'Terminating' status. This simulates a real failure scenario."

### **Recovery (120-180 seconds):**
"Kubernetes automatically detects the pod failures and starts creating new pods. You can see the new pods in 'Pending' state, then transitioning to 'Running'."

### **Results (180-210 seconds):**
"The system has successfully recovered! New pods are running with fresh age timestamps, proving our microservice architecture is resilient to failures."

### **Conclusion (210-240 seconds):**
"This demonstrates how chaos engineering validates system resilience. The automatic recovery process ensures high availability even during failures."

---

**Ready to create your chaos engineering demo video? Run the script and start recording!** 🎬

