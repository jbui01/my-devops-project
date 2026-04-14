const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

// Main page — this is what visitors see
app.get('/', (req, res) => {
  res.send(`
    <html><body style="font-family:sans-serif;padding:2rem;background:#f0f9ff">
      <h1>🚀 Hello from AWS EKS!</h1>
      <p>Version: <strong>${process.env.APP_VERSION || 'local'}</strong></p>
      <p>Running on: <strong>${require('os').hostname()}</strong></p>
    </body></html>
  `);
});

// Health check — Kubernetes calls this to see if the app is alive
// Must return 200 OK or Kubernetes will restart the pod
app.get('/health', (req, res) => {
  res.json({ status: 'healthy', time: new Date() });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});