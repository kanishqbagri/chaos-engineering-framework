const express = require('express');
const http = require('http');
const socketIo = require('socket.io');
const axios = require('axios');

const app = express();
const server = http.createServer(app);
const io = socketIo(server);

const PORT = process.env.PORT || 3001;

// Middleware
app.use(express.json());
app.use(express.static('public'));

// Routes
app.get('/api/health', (req, res) => {
    res.json({ status: 'healthy', timestamp: new Date().toISOString() });
});

app.get('/api/experiments', async (req, res) => {
    try {
        // This would connect to your chaos core service
        const response = await axios.get('http://localhost:8086/api/experiments');
        res.json(response.data);
    } catch (error) {
        res.status(500).json({ error: 'Failed to fetch experiments' });
    }
});

// WebSocket for real-time updates
io.on('connection', (socket) => {
    console.log('Client connected');
    
    socket.on('disconnect', () => {
        console.log('Client disconnected');
    });
});

server.listen(PORT, () => {
    console.log(`Chaos Dashboard running on port ${PORT}`);
});
