# hackathon_agi_house

## Quick Start

```bash
# 1. Set up environment variables
cp .env.example .env
# Edit .env with your API keys

# 2. Build and start the container
docker compose up -d --build

# 3. Open a shell inside the container
docker exec -it hackathon_agi_house bash

# 4. Run your code (from inside container)
python main.py
```

## Development Workflow

**Your code is live-mounted** — edit files locally in Cursor, they update instantly inside the container.

```bash
# Rebuild after changing requirements.txt
docker compose up -d --build

# View logs
docker compose logs -f

# Stop
docker compose down

# Restart
docker compose restart
```

## Ports

| Port | Service     |
|------|-------------|
| 8000 | FastAPI     |
| 8501 | Streamlit   |
| 7860 | Gradio      |
| 8888 | Jupyter     |
