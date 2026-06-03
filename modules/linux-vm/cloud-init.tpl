#cloud-config
package_update: true
package_upgrade: true

packages:
  - apt-transport-https
  - ca-certificates
  - curl
  - gnupg
  - lsb-release
  - git
  - nodejs
  - npm

runcmd:
  # Create directory for application
  - mkdir -p /var/www/api
  - cd /var/www/api
  # Create a simple mock health check API
  - echo '{"status":"healthy","backend":"virtual-machine"}' > index.json
  # Simple Node.js HTTP server inline
  - |
    cat << 'EOF' > server.js
    const http = require('http');
    const fs = require('fs');
    const server = http.createServer((req, res) => {
      res.writeHead(200, { 'Content-Type': 'application/json' });
      res.end(fs.readFileSync('index.json'));
    });
    server.listen(80, '0.0.0.0', () => {
      console.log('Server running on port 80');
    });
    EOF
  # Run the API server in background
  - node server.js > api.log 2>&1 &
