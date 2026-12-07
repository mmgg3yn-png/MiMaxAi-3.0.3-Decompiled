# FreeLLMAPI gateway connection

This APK integrates the Android client side of FreeLLMAPI. It does **not** bundle or run the FreeLLMAPI gateway server.

## Configure in Mi_Max Ai

1. Open Settings → AI.
2. Enable **FreeLLMAPI automatic routing**.
3. Enter the gateway's full OpenAI-compatible chat endpoint in **FreeLLMAPI Gateway URL**, for example `https://your-host.example/v1/chat/completions`.
4. Enter the gateway's unified bearer token in the existing API key field.
5. Leave **FreeLLMAPI model** as `auto`, or enter a named route such as `auto:profile-name` if configured on that gateway.
6. Use **Test connection**. The app requests `/v1/models` using the supplied token.

The app sends the existing messages array, including the conversation history, and supports the gateway's OpenAI-compatible streaming response. Model selection, provider key management, rate limits, cooldowns, and provider failover are performed by the gateway.

## Important limitation

FreeLLMAPI is a self-hosted Node.js/Express gateway with its own persistent database and provider credentials. This Android APK is a client for an already-running gateway; it cannot provide the gateway's multi-provider service by itself. A reachable gateway URL and its unified token are required. No gateway URL or token is bundled in the APK.

The token uses the app's existing custom API-key preference storage. Do not use a sensitive account password as the token.
