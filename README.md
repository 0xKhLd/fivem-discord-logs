# fivem-discord-logs

Sends server logs to a Discord channel using a webhook.

Logs:
- player join (license + discord)
- player leave with reason
- chat messages

## Setup

Add this to your server.cfg:

```
set discord_logs_webhook "https://discord.com/api/webhooks/..."
ensure fivem-discord-logs
```
