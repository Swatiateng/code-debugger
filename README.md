# Debugging System

A code debugging app for students, with compiler diagnostics and a conversational coding mentor.

## Aiven MySQL configuration

Create an Aiven MySQL service and copy its host, port, database name, username, password, and SSL details from the Aiven console. Use a JDBC URL like `jdbc:mysql://HOST:PORT/DATABASE?sslMode=REQUIRED`. Keep credentials in environment variables or your host's secret settings; do not commit them.

For local development, set these values in the PowerShell session used to start Spring Boot. Replace the URL, username, and password with the Aiven values. Set `GEMINI_API_KEY` if you want the backup provider enabled:

```powershell
$env:SPRING_DATASOURCE_URL = "jdbc:mysql://HOST:PORT/DATABASE?sslMode=REQUIRED"
$env:SPRING_DATASOURCE_USERNAME = "avnadmin"
$secureDbPassword = Read-Host "Aiven MySQL password" -AsSecureString
$env:SPRING_DATASOURCE_PASSWORD = [System.Net.NetworkCredential]::new("", $secureDbPassword).Password

$secureGroqKey = Read-Host "Groq API key" -AsSecureString
$env:GROQ_API_KEY = [System.Net.NetworkCredential]::new("", $secureGroqKey).Password
$secureGeminiKey = Read-Host "Gemini API key" -AsSecureString
$env:GEMINI_API_KEY = [System.Net.NetworkCredential]::new("", $secureGeminiKey).Password

cd system
./mvnw.cmd spring-boot:run
```

### Run from IntelliJ IDEA

Open the `system` Maven project, then use **Run → Edit Configurations** and select the `SystemApplication` run configuration. Open the **Environment variables** editor and add these as separate name/value entries, replacing the placeholders with values from Aiven and your API dashboards:

```text
SPRING_DATASOURCE_URL = jdbc:mysql://HOST:PORT/DATABASE?sslMode=REQUIRED
SPRING_DATASOURCE_USERNAME = avnadmin
SPRING_DATASOURCE_PASSWORD = your Aiven password
GROQ_API_KEY = your Groq key
GEMINI_API_KEY = your Gemini key
```

Then run `SystemApplication`. IntelliJ will launch the existing Maven application; Flyway applies any pending migration when it connects. Keep this run configuration local and do not commit or share its secret values.

The app uses `SPRING_DATASOURCE_URL`, `SPRING_DATASOURCE_USERNAME`, and `SPRING_DATASOURCE_PASSWORD`. The Groq mentor URL and model can be overridden with `GROQ_URL` and `GROQ_MODEL`; Gemini can be overridden with `GEMINI_URL` and `GEMINI_MODEL`. Set the same variables as secrets in your backend hosting platform. The default mentor endpoints are Groq's OpenAI-compatible chat completions endpoint and Google's Gemini OpenAI-compatible endpoint.

## Database migrations

Flyway applies versioned SQL migration files from `system/src/main/resources/db/migration` when the app starts, and records each applied version in `flyway_schema_history`. The new mentor history table is created by `V10__create_mentor_messages.sql`. Existing migrations are retained. Hibernate validates the schema, so Flyway remains the source of schema changes and Hibernate reports mismatches instead of silently changing tables.

## Build the production container

From the repository root:

```powershell
docker build -t debugging-system ./system
```

The container listens on port `7860`. Configure the database and LLM environment variables in the container host before starting it.

## Mentor API

The code editor sends the latest problem text, code, output, and chat message to `POST /api/mentor/chat`. The browser stores a session ID locally and can restore saved messages from `GET /api/mentor/history/{sessionId}/{problemId}`. The mentor tries Groq first, then Gemini on provider errors, and saves the reply (including a graceful offline reply) in MySQL.

## Deploy the code runner on Render

`render.yaml` defines the separate Docker web service for code execution. In Render, create a Blueprint from this repository and apply the `debugging-sandbox-runner` service. Render builds `sandbox-runner/Dockerfile`, installs Python, C++, and Java, and exposes the `/health` endpoint. The Blueprint generates `SANDBOX_SECRET`; keep it private.

After deployment, copy the runner's public `onrender.com` URL from its Render page and set these variables on the Spring Boot backend service:

```text
SANDBOX_URL=https://<runner-service>.onrender.com
SANDBOX_SECRET=<the generated secret from the runner service>
```

Use the same secret value on both services, save the backend variables, and redeploy the backend. The frontend's Run button calls `POST /api/analyze`, which uses this runner. Check that the runner's `/health` URL returns `{"status":"ok"}`. The free Render service may sleep after inactivity, so its first request can be delayed. This setup is for a limited demo: the current runner does not fully isolate untrusted programs or enforce all memory/process limits, so do not open public submissions to untrusted users until stronger isolation and abuse controls are added.
