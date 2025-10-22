const http = require('http');
const fs = require('fs');
const path = require('path');

const port = 3000;

// MIME types
const mimeTypes = {
  '.html': 'text/html',
  '.js': 'text/javascript',
  '.css': 'text/css',
  '.json': 'application/json',
  '.png': 'image/png',
  '.jpg': 'image/jpg',
  '.gif': 'image/gif',
  '.svg': 'image/svg+xml',
  '.ico': 'image/x-icon',
  '.woff': 'font/woff',
  '.woff2': 'font/woff2',
  '.ttf': 'font/ttf'
};

const server = http.createServer((req, res) => {
  let filePath = '.' + req.url;

  if (filePath === './') {
    filePath = './index.html';
  }

  // Handle React Router (SPA)
  if (filePath.startsWith('./') && !filePath.includes('.')) {
    filePath = './index.html';
  }

  const extname = String(path.extname(filePath)).toLowerCase();
  const mimeType = mimeTypes[extname] || 'application/octet-stream';

  fs.readFile(filePath, (error, content) => {
    if (error) {
      if (error.code == 'ENOENT') {
        // Try serving index.html for SPA routing
        fs.readFile('./index.html', (err, indexContent) => {
          if (err) {
            res.writeHead(404);
            res.end('File not found');
          } else {
            res.writeHead(200, { 'Content-Type': 'text/html' });
            res.end(indexContent, 'utf-8');
          }
        });
      } else {
        res.writeHead(500);
        res.end('Sorry, check with the site admin for error: ' + error.code + ' ..\n');
      }
    } else {
      res.writeHead(200, { 'Content-Type': mimeType });
      res.end(content, 'utf-8');
    }
  });
});

server.listen(port, () => {
  console.log('🚀 CyberLearn Platform is running!');
  console.log(`📱 Frontend: http://localhost:${port}`);
  console.log('🎯 Features:');
  console.log('  ✅ 7 Languages (العربية, English, Français, Español, Deutsch, 中文, Русский)');
  console.log('  ✅ 30 Cyber Tools');
  console.log('  ✅ Interactive Lab (Demo Mode)');
  console.log('  ✅ 30 Training Courses');
  console.log('  ✅ Settings (Themes, Colors, Fonts)');
  console.log('  ✅ Responsive Design');
  console.log('');
  console.log('🛑 Press Ctrl+C to stop the server');
  console.log('');
});

// Graceful shutdown
process.on('SIGINT', () => {
  console.log('\n👋 Shutting down CyberLearn Platform...');
  server.close(() => {
    console.log('✅ Server closed');
    process.exit(0);
  });
});
