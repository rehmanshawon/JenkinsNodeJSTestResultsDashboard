module.exports = {
  apps: [
    {
      name: "test-results-dashboard-backend",
      script: "./src/app.js",
      cwd: __dirname,
      watch: false,
      env: {
        NODE_ENV: "production",
      },
    },
  ],
};
