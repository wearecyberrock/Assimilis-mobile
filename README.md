# 3MA — 3 Mobile Agents

Focused Android agent suite unifying **3 Mobile Agents**, one **Shared Model Library & RAM Cluster**, a **Local OpenAI Server**, and **A2A / Assimilis V2 Networking**:

1. **PrivateLM** — On-device GGUF inference (llama.cpp), local image generation, and shared model storage.
2. **PocketStrike** — Multi-step ReAct AI workstation with MCP servers, tools, cloud & shared local/Assimilis models.
3. **PrivateAgent** — Android Accessibility screen automation agent with skill memory and safety gate.

### Model Sharing & Agent Connections
- **Models & Links:** Connect to your **Assimilis V2** server/desktop, ChatGPT, or API keys — shared automatically across all 3 agents.
- **A2A Agent Network:** Discover and connect to Assimilis and other 3MA devices over Wi-Fi/Tailscale to share models (`generate`) and delegate phone tasks (`phone_task`).
- **RAM Cluster & Local OpenAI Server:** Pool RAM across devices to run larger GGUF models, or expose this phone's loaded model as an OpenAI-compatible API so Assimilis or external agents can use it.
