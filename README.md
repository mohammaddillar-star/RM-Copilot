# RM Copilot Cloud Bridge

This separately deployable, unofficial WhatsApp Web connector uses a persistent headless Chromium session. The dashboard may be closed; the VPS/container must remain online. The dashboard is private. The connector uses authorized private Site service access and its separate bridge key. It never requires a public port.

## Setup
1. Choose a VPS/cloud container supporting Docker, persistent volumes, outbound HTTPS to WhatsApp, Site and (optionally) your model provider. A sleeping/free instance cannot provide guaranteed 24/7 listening. Start with a dedicated test account; WhatsApp Web automation is unofficial and may violate terms or result in account restrictions. For production choose the supported WhatsApp Business Platform Cloud API.
2. Extract this package, copy env.example to .env and set SITE_URL (your RM Copilot URL), SITES_SERVICE_TOKEN (authorized Site service-access bearer token; obtain from Site owner/service access configuration), and BRIDGE_KEY (from private dashboard AI & Koneksi). Never expose .env, pair QR or session volume. 
3. Set ALLOWED_NUMBERS to approved merchant numbers; group messages are always ignored. Set ALLOW_ALL_DIRECT=true only with consent for a dedicated business account. LID identities may not match phone-number allowlist; use dedicated test account if needed. Only incoming new text chats are handled; no historical import or manual phone outgoing sync.
4. Optional AI_API_KEY: user-supplied OpenAI API key from authorized business account, only after permission to process merchant messages with that provider. Without it, receive and reply manually. The model receives recent chat and active KB. Choose an accessible JSON-capable AI_MODEL.
5. Run docker compose up -d --build. View status and QR in the private dashboard (AI & Koneksi), scan via WhatsApp Linked devices. Volume persists authorization between restarts. Never share a QR or session directory. Use docker compose logs -f to check errors.
6. Test with an authorized merchant test number. New live merchants default to manual; global mode defaults to review. To enable automatic sending, explicitly enable global Auto-reply AND merchant auto mode. AI suggestions are not guaranteed correct.
7. To stop, docker compose down. Unlink the device from WhatsApp to revoke authorization. Keep .env/session encrypted and backups access-controlled. If a send is interrupted after a claim, it is not automatically retried; verify WhatsApp before resending to avoid duplicates.

This connector package was syntax-checked but not connected to a live WhatsApp account or tested with actual credentials. Set up the external cloud runtime and check end-to-end on a test number before use.

## Version 2 features
- Blast jobs are claimed sequentially; server checks the per-campaign delay. Text and up to five attachments (image, video, document, max 15 MB/file) are sent per recipient. Status "sent" means the WhatsApp Web client accepted the send; it is not a read/delivery receipt. Partial sends are marked failed/perlu konfirmasi, never retried automatically.
- Recipient consent is required; the connector's ALLOWED_NUMBERS still applies. Only use an authorized work account and approved contacts. Never send spam or bypass platform limits.
- The first paired number is linked to the workspace. Reconnect the same WhatsApp number after logout. A different phone is rejected; do not reuse one workspace for multiple accounts.
- Owner can explicitly request history sync: up to 40 approved direct chats and latest 15 available text messages per chat. Historical messages are never auto-replied to. The local session volume and dashboard database are independent.
- Public-gated dashboard may omit SITES_SERVICE_TOKEN when owner and bridge keys handle access; private deployment still needs the token.
