import React from "react";
import { createRoot } from "react-dom/client";
import { ShieldCheck } from "lucide-react";
import "./styles.css";

const apiBaseUrl = import.meta.env.VITE_API_BASE_URL ?? "http://localhost:8000";

function App() {
  return (
    <main className="app-shell">
      <section className="status-panel">
        <div className="brand">
          <ShieldCheck size={32} aria-hidden="true" />
          <div>
            <h1>MedGuard</h1>
            <p>Medication safety assistant scaffold</p>
          </div>
        </div>
        <dl>
          <div>
            <dt>Backend</dt>
            <dd>{apiBaseUrl}</dd>
          </div>
          <div>
            <dt>Health</dt>
            <dd>
              <a href={`${apiBaseUrl}/health`}>Open endpoint</a>
            </dd>
          </div>
          <div>
            <dt>API Docs</dt>
            <dd>
              <a href={`${apiBaseUrl}/docs`}>Open Swagger</a>
            </dd>
          </div>
        </dl>
      </section>
    </main>
  );
}

createRoot(document.getElementById("root")!).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>,
);
