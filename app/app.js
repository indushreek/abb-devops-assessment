const express = require('express');

const app = express();
const PORT = process.env.PORT || 3000;

/**
 * Health check endpoint
 * Used by Kubernetes liveness & readiness probes
 */
app.get('/health', (req, res) => {
  res.status(200).json({
    status: 'UP',
    message: 'Application is healthy'
  });
});

/**
 * Main endpoint
 */
app.get('/', (req, res) => {
  res.send('Hello World');
});

/**
 * Start server
 */
app.listen(PORT, () => {
  console.log(`✅ Server started successfully on port ${PORT}`);
  console.log('🎉 Hello World');
});
