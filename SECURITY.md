# Security & Authorized Testing Policy

All security skills in `noir-and-blanco/ai-skill` are strictly for **authorized security assessments, code audits, and defensive hardening** on Noir & Blanco or client-owned assets.

## Mandatory Guardrails

1. **Explicit Authorization & Scope:** Never run active security tests against any store, domain, or API without documented written authorization and an explicit target scope.
2. **Never Test Production Customer Data:** Always run security checks against **development stores, staging environments, or local sandboxes**—never against live merchant stores or real customer PII.
3. **Safe Testing Defaults & Rate Limits:** Do not run high-volume fuzzing, brute-force, or denial-of-service / resource-exhaustion tests against live infrastructure.
4. **No Destructive Requests:** Never execute state-changing, data-deleting, or privilege-escalation payloads without explicit human approval.
5. **Shopify Partner Isolation:** Each engineer must authenticate `shopify` CLI using their own scoped Partner Team account, never a shared Owner account.
