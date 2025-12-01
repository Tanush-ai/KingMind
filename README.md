# KingMind

![KingMind Header](header.jpg)

[![Python](https://img.shields.io/badge/Python-3.9%2B-blue?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![React](https://img.shields.io/badge/React-18-61DAFB?style=for-the-badge&logo=react&logoColor=black)](https://reactjs.org)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.109%2B-009688?style=for-the-badge&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com)
[![Vite](https://img.shields.io/badge/Vite-5.0%2B-646CFF?style=for-the-badge&logo=vite&logoColor=white)](https://vitejs.dev)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

**KingMind** is an advanced AI orchestration platform that implements a "Council of LLMs" architecture. It leverages a multi-agent system to provide comprehensive, peer-reviewed answers by synthesizing insights from multiple top-tier Large Language Models.

---

## 🧠 How It Works

KingMind implements a sophisticated 3-stage deliberation process to ensure high-quality outputs:

```mermaid
graph TD
    User([User Query]) --> Stage1
    
    subgraph Stage1 [Stage 1: Initial Opinions]
        ModelA[Model A]
        ModelB[Model B]
        ModelC[Model C]
    end
    
    Stage1 --> Stage2
    
    subgraph Stage2 [Stage 2: Blind Peer Review]
        ReviewA[Anonymized Review]
        ReviewB[Anonymized Review]
        ReviewC[Anonymized Review]
    end
    
    Stage2 --> Ranking[Aggregate Rankings]
    Ranking --> Stage3
    
    subgraph Stage3 [Stage 3: Synthesis]
        Chairman[Chairman Model]
    end
    
    Chairman --> Final([Final Answer])
```

1.  **Stage 1: Initial Opinions** - The query is distributed to a diverse council of LLMs (e.g., GPT-4, Claude 3, Gemini Pro). Each model provides an independent response.
2.  **Stage 2: Blind Peer Review** - Models review each other's answers anonymously. They rank responses based on accuracy and insight, generating a "Street Cred" score.
3.  **Stage 3: Chairman Synthesis** - A designated Chairman model analyzes the original query, individual responses, and peer rankings to synthesize a definitive final answer.

---

## 🚀 Features

-   **Multi-Model Council**: Consults multiple state-of-the-art LLMs simultaneously.
-   **Blind Peer Review**: Eliminates bias by anonymizing responses during the review phase.
-   **Real-time Streaming**: Uses Server-Sent Events (SSE) for immediate feedback during the deliberation process.
-   **Transparent Process**: Users can inspect every stage of the process, from individual raw responses to the final synthesis.
-   **Local & Private**: Runs locally on your machine; your data stays with you (except for API calls to OpenRouter).

---

## 🛠️ Tech Stack

| Component | Technology | Description |
|-----------|------------|-------------|
| **Backend** | Python, FastAPI | High-performance async API handling council orchestration. |
| **Frontend** | React, Vite | Modern, responsive UI for interacting with the council. |
| **Networking** | HTTPX, SSE | Async requests and real-time streaming updates. |
| **Package Mgr** | `uv`, `npm` | Fast, reliable dependency management. |

---

## ⚡ Quick Start

### Prerequisites

-   **Python 3.9+**
-   **Node.js 18+**
-   **OpenRouter API Key**: [Get one here](https://openrouter.ai/)

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/yourusername/kingmind.git
    cd kingmind
    ```

2.  **Install Backend Dependencies:**
    ```bash
    uv sync
    ```

3.  **Install Frontend Dependencies:**
    ```bash
    cd frontend
    npm install
    cd ..
    ```

4.  **Configure Environment:**
    Create a `.env` file in the root directory:
    ```env
    OPENROUTER_API_KEY=sk-or-v1-your-key-here
    ```

### Running the Application

**Windows (Recommended):**
Simply double-click `start.bat` or run:
```cmd
start.bat
```

**Linux/Mac:**
```bash
./start.sh
```

Access the application at **http://localhost:5173**.

---

## 📂 Project Structure

```
KINGMIND/
├── backend/            # FastAPI application core
│   ├── council.py      # Orchestration logic
│   ├── main.py         # API endpoints & SSE
│   └── storage.py      # File-based persistence
├── frontend/           # React application
│   ├── src/
│   │   ├── components/ # Visualization components
│   │   └── App.jsx     # Main application logic
├── data/               # Conversation storage
├── pyproject.toml      # Python configuration
└── start.bat           # Windows launcher
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1.  Fork the project
2.  Create your feature branch (`git checkout -b feature/AmazingFeature`)
3.  Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4.  Push to the branch (`git push origin feature/AmazingFeature`)
5.  Open a Pull Request

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---
<p align="center">Created with ❤️ by <strong>Tanush</strong></p>

