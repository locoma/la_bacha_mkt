# La Bacha Agent PoC

PoC de un agente de marketing para Instagram de una heladeria artesanal llamada La Bacha.

La idea no es partir con un bot que publica sin control. La version 0 crea un flujo seguro:

1. Genera una campana segun fecha, temporada y objetivo comercial.
2. Genera un brief de video y un MP4 vertical simple para validar el flujo.
3. Extrae o simula metricas de Instagram y propone mejoras.
4. Mantiene publicacion real desactivada por defecto con `dry-run` y aprobacion humana.

## Arquitectura

```text
Usuario / Scheduler
      |
      v
MarketingOrchestrator
      |
      +-- CampaignAgent: fecha + calendario + marca -> CampaignPlan
      +-- VideoAgent: CampaignPlan -> VideoBrief
      +-- FFmpegVideoRenderer: VideoBrief -> MP4 9:16 local
      +-- InstagramClient: publicacion e insights via Meta Graph API
      +-- MetricsAgent: metricas -> recomendaciones
      +-- SQLite Store: trazabilidad de planes, drafts y reportes
```

## Setup local

```bash
cp .env.example .env
python -m venv .venv
source .venv/bin/activate
pip install -e ".[dev]"
```

Para renderizar video instala FFmpeg:

```bash
# macOS
brew install ffmpeg

# Ubuntu/Debian
sudo apt-get install ffmpeg
```

## Ejecutar PoC en dry-run

```bash
labacha run --date today --objective "aumentar ventas de helado artesanal" --dry-run
```

Generar solo plan:

```bash
labacha plan --date 2026-05-16 --objective "aumentar ventas de tarde" --out outputs/plan.json
```

Renderizar video simple:

```bash
labacha render-video --plan outputs/plan.json --out outputs/reel.mp4
```

Analizar metricas mock:

```bash
labacha metrics --fixture src/labacha_agent/data/sample_metrics.json
```

## Publicacion real en Instagram

Para publicar de verdad necesitas:

- Instagram profesional Business o Creator.
- Cuenta conectada a una Facebook Page, segun el flujo de Meta para Content Publishing.
- Meta Developer App con permisos aprobados para el caso de uso.
- `INSTAGRAM_IG_USER_ID` y `INSTAGRAM_ACCESS_TOKEN` en `.env`.
- Video o imagen en una URL publica. Instagram no recibe archivos locales en el endpoint de publish.
- `REQUIRE_HUMAN_APPROVAL=true` hasta que la PoC sea estable.

El flujo tecnico para un Reel es:

1. Crear container: `POST /{ig-user-id}/media` con `media_type=REELS`, `video_url`, `caption`.
2. Polling del container hasta que este listo.
3. Publicar container: `POST /{ig-user-id}/media_publish` con `creation_id`.
4. Guardar `instagram_media_id`.
5. Consultar insights en ventanas posteriores.

## Roadmap sugerido

### Fase 1 - PoC local

- Dry-run completo.
- Calendario editable.
- Video template con FFmpeg.
- Metric agent con fixture.
- Revision humana obligatoria.

### Fase 2 - Integracion real Instagram

- OAuth correcto y token refresh.
- Upload a S3/R2/GCS para tener URL publica.
- Publish real con logs, retries y polling.
- Fetch diario de insights.

### Fase 3 - Aprendizaje

- Experimentos A/B por formato, horario, hook y CTA.
- Base de conocimiento de sabores, stock y precios.
- Dashboard simple con mejores posts y recomendaciones.

## Principios de seguridad

- Nunca publiques sin aprobacion humana en la PoC.
- Nunca inventes stock ni precios.
- No uses musica con copyright en videos generados automaticamente.
- Mantiene los access tokens fuera del repo.
- Guarda trazabilidad: prompt, plan, asset, fecha, media_id, metricas.
