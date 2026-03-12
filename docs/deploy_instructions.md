**Deploy: PM2 and systemd**

- Start with environment configured in `backend/.env` (copy from `.env.example`).

PM2 (recommended):

```bash
cd backend
npm install
pm2 start ecosystem.config.js
pm2 save
pm2 startup
```

systemd (alternative): create `/etc/systemd/system/test-results-dashboard.service` with:

```
[Unit]
Description=Test Results Dashboard Backend
After=network.target

[Service]
Type=simple
User=www-data
WorkingDirectory=/opt/test-results-dashboard/backend
ExecStart=/usr/bin/node src/app.js
Restart=on-failure
EnvironmentFile=/opt/test-results-dashboard/backend/.env

[Install]
WantedBy=multi-user.target
```

Enable and start:

```bash
sudo systemctl daemon-reload
sudo systemctl enable test-results-dashboard
sudo systemctl start test-results-dashboard
```
