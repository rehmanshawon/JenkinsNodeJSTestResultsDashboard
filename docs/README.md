Test Results Dashboard – Final Implementation



Overview

\- On-prem test results dashboard for Neo and Gold components

\- Integrates with Jenkins via API push

\- Supports automation (SDK, WPS) and manual results (single-row entry or Excel upload)

\- MySQL backend with 6-month retention



Tech Stack

\- Node.js

\- Express

\- MySQL / MariaDB

\- Bootstrap + jQuery



Quick Start

1\. Setup MySQL using database/schema.sql

2\. Configure backend .env

3\. Run backend (npm install \&\& npm start)

4\. Open frontend/index.html



Key Features

\- Component → Version → SDK/WPS/Manual drill-down

\- VM-level and test-level views

\- Paging

\- Re-run override logic

\- Confluence backup

\- Data retention cleanup



See docs/SETUP\_GUIDE.html for full instructions.



