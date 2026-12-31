const http = require('http');
const fs = require('fs');
const path = require('path');
const os = require('os');

const PORT = 8080;
const APK_NAME = 'buywise-1.0.0.apk';
const APK_PATH = path.join(__dirname, APK_NAME);

function getLanIps() {
  const nets = os.networkInterfaces();
  const ips = [];
  for (const name of Object.keys(nets)) {
    for (const net of nets[name] || []) {
      if (net.family === 'IPv4' && !net.internal) {
        ips.push(net.address);
      }
    }
  }
  return ips;
}

const server = http.createServer((req, res) => {
  if (req.url === '/' || req.url === '/index.html') {
    const exists = fs.existsSync(APK_PATH);
    const sizeMb = exists ? (fs.statSync(APK_PATH).size / (1024 * 1024)).toFixed(2) : '0';
    const lanIps = getLanIps();
    const lanLinks = lanIps
      .map((ip) => `<li>Mobile (same Wi-Fi): <a href="http://${ip}:${PORT}/${APK_NAME}">http://${ip}:${PORT}/${APK_NAME}</a></li>`)
      .join('\n');

    res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
    res.end(`<!doctype html>
<html>
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Buywise APK Download</title>
  <style>
    body { font-family: system-ui, sans-serif; max-width: 640px; margin: 40px auto; padding: 0 16px; line-height: 1.5; }
    .card { border: 1px solid #d0d7de; border-radius: 14px; padding: 20px; background: #f8fafc; }
    .btn { display: inline-block; padding: 12px 20px; border-radius: 10px; background: #0f5c78; color: #fff; text-decoration: none; font-weight: 700; }
  </style>
</head>
<body>
  <div class="card">
    <h1>Buywise Android APK</h1>
    <p>File: <strong>${APK_NAME}</strong> (${sizeMb} MB)</p>
    ${exists ? `<p><a class="btn" href="/${APK_NAME}">Download ${APK_NAME}</a></p>` : `<p>APK not found yet at ${APK_PATH}</p>`}
    <h3>Direct Links</h3>
    <ul>
      <li>Localhost: <a href="http://localhost:${PORT}/${APK_NAME}">http://localhost:${PORT}/${APK_NAME}</a></li>
      ${lanLinks}
    </ul>
    <p>Open the Mobile link on your Android phone (connected to the same Wi-Fi) to download and install Buywise directly.</p>
  </div>
</body>
</html>`);
    return;
  }

  if (req.url === `/${APK_NAME}`) {
    if (!fs.existsSync(APK_PATH)) {
      res.writeHead(404);
      res.end('APK not found');
      return;
    }
    const stat = fs.statSync(APK_PATH);
    res.writeHead(200, {
      'Content-Type': 'application/vnd.android.package-archive',
      'Content-Length': stat.size,
      'Content-Disposition': `attachment; filename="${APK_NAME}"`,
    });
    fs.createReadStream(APK_PATH).pipe(res);
    return;
  }

  res.writeHead(404);
  res.end('Not found');
});

server.listen(PORT, '0.0.0.0', () => {
  console.log(`Buywise APK server running:`);
  console.log(`  Localhost: http://localhost:${PORT}/${APK_NAME}`);
  for (const ip of getLanIps()) {
    console.log(`  Mobile:    http://${ip}:${PORT}/${APK_NAME}`);
  }
  console.log('Press Ctrl+C to stop.');
});
