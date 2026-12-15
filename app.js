const express = require('express');
const app = express();
const port = 3000;

app.get('/', (req, res) => {
  res.json({
    message: 'Hello from Automated Docker Build!',
    version: '1.1.0',
    timestamp: new Date().toISOString(),
    buildInfo: 'Built with Drone CI automation'
  });
});

app.get('/health', (req, res) => {
  res.json({ 
    status: 'healthy',
    uptime: process.uptime(),
    version: '1.1.0'
  });
});

app.get('/info', (req, res) => {
  res.json({
    app: 'sample-docker-app',
    environment: process.env.NODE_ENV || 'development',
    nodeVersion: process.version
  });
});

app.listen(port, '0.0.0.0', () => {
  console.log(`App running on port ${port}`);
  console.log('Automated Docker build successful!');
});
