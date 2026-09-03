# Fase 0 de investigación de IA Sin Barreras — Plan de implementación

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

> **Alcance ampliado (2026-09-02):** Camilo aprobó explícitamente: «Apruebo el alcance Fase 0 de
> 5+5 con seis núcleos y cuatro satélites, incluyendo a Eloísa Wolf como núcleo especializado.» Ver
> `docs/superpowers/specs/2026-09-02-fase-0-5x5-tiered-design.md`. Las menciones de "seis referentes"
> y "3+3" que persisten en este plan describen el alcance original de Task 7 (2026-08-31) y quedan
> supersedidas donde el spec 5x5 tiered indique lo contrario; se conservan etiquetadas como historia.

**Goal:** Investigar con evidencia diez referentes —cinco en español y cinco en inglés, organizados
en dos niveles: seis núcleos de profundidad plena (25–35 piezas cada uno) y cuatro satélites de
contraste dirigido (8–10 piezas cada uno)— y producir decisiones accionables para el posicionamiento,
la arquitectura editorial y el sistema profesional del canal.

**Architecture:** `IA-Sin-Barreras` gobierna criterios, evidencia derivada y decisiones; `youtube-analyzer` funciona como motor hermano para inventario, muestreo, transcripción y análisis. Los datos crudos permanecen locales, mientras los snapshots estructurados y análisis trazables se versionan sin transcripciones completas.

**Tech Stack:** Python 3.11+, pytest, YouTube Data API v3, youtube-transcript-api, yt-dlp, Whisper, OpenAI API, Markdown, JSON, CSV, Git.

**Spec:** `docs/superpowers/specs/2026-08-31-fundacion-fase-0-design.md` (fundación y Fase 0 original);
alcance 5+5 tiered aprobado en `docs/superpowers/specs/2026-09-02-fase-0-5x5-tiered-design.md`.

## Global Constraints

- La selección final es 10 referentes: 5 canales en español y 5 en inglés, organizados en dos
  niveles — 6 núcleos de profundidad plena y 4 satélites de contraste dirigido. Eloísa Wolf es
  núcleo especializado por aprobación explícita de Camilo, no por puntaje dominante. **(Actualizado
  2026-09-02; ver Nota histórica al final de esta sección.)**
- El longlist contiene entre 10 y 15 candidatos con identidad confirmada.
- El inventario cubre el catálogo público disponible de los diez referentes y conserva `captured_at`; ausencia de métricas se representa como `null`, nunca como cero.
- La muestra profunda de los seis referentes núcleo contiene 25–35 piezas por canal, salvo catálogo
  menor documentado, y es regenerable desde un manifiesto. Los cuatro referentes satélite reciben un
  dossier dirigido de 8–10 piezas seleccionadas por una pregunta de contraste explícita, también
  regenerable desde manifiesto; un satélite nunca se presenta como muestra profunda equivalente al
  núcleo.
- No se versionan audio, video ni transcripciones completas de terceros.
- Cada afirmación importante conserva URL y dato de inventario o timestamp.
- La API oficial se usa para canal, playlist, videos, playlists y comentarios; subtítulos públicos y
  Whisper se usan únicamente para piezas seleccionadas. Los comentarios se muestrean por defecto sólo
  en referentes núcleo; un satélite sólo los recibe si una hipótesis explícita lo justifica y queda
  registrada.
- Los errores son resumibles: el manifiesto conserva éxito, fallo, causa y número de intentos por video.
- No se añade arquitectura multi-tenant ni UI; esta fase valida una necesidad interna de un proyecto.
- Claude audita evidencia y escribe solo en `docs/auditoria/CLAUDE-OUTBOX.md`; Camilo aprueba referentes y conclusión final.
- El motor `youtube-analyzer` debe extender `sample_selector.py`, el CLI y el manifiesto para
  soportar `tier=core|satellite` (nueva Task 8, TDD) antes de ejecutar inventario o muestra masiva de
  los diez referentes (Task 9).

**Nota histórica (2026-08-31 → 2026-09-02):** el alcance original de este plan fijaba una selección
final de 3 canales en español y 3 en inglés (Eloísa Wolf como candidata, no automática) y una muestra
uniforme de 25–35 piezas por canal para seis referentes en total (150–210 piezas). Task 7 ejecutó ese
alcance y produjo la propuesta 3+3 documentada en `docs/fase-0/02-matriz-seleccion.md` (a la fecha de
esta nota, en reauditoría, `EN_AUDITORIA`). El 2026-09-02 Camilo aprobó explícitamente: «Apruebo el
alcance Fase 0 de 5+5 con seis núcleos y cuatro satélites, incluyendo a Eloísa Wolf como núcleo
especializado», ampliando el alcance a 5+5 tiered según
`docs/superpowers/specs/2026-09-02-fase-0-5x5-tiered-design.md`. Las Tasks 8–12 de este plan (antes
8–11) reflejan el alcance ampliado; Task 7 permanece como registro histórico de lo ya ejecutado.

---

## Mapa de archivos

**`youtube-analyzer` — crear:**

- `youtube_data.py`: cliente inyectable de YouTube Data API y paginación.
- `channel_inventory.py`: modelos, normalización y exportación JSON/CSV.
- `sample_selector.py`: muestreo determinista por estratos.
- `reference_analyzer.py`: esquema y prompt de las ocho dimensiones editoriales.
- `reference_writer.py`: Markdown derivado sin transcripción.
- `phase0_cli.py`: comandos `inventory`, `sample` y `analyze-batch` con reanudación.
- `tests/{test_youtube_data.py,test_channel_inventory.py,test_sample_selector.py,test_reference_analyzer.py,test_reference_writer.py,test_phase0_cli.py}`.

**`youtube-analyzer` — modificar:**

- `config.py`: lector opcional e independiente de `YOUTUBE_API_KEY`.
- `.env.example`: variable de YouTube y ruta de salida.
- `.gitignore`: crudos y estados locales.
- `requirements.txt`: `requests>=2.32.0`.
- `README.md`: interfaz de Fase 0 y frontera entre repositorios.

**`IA-Sin-Barreras` — crear:**

- `docs/fase-0/00-metodologia.md`: criterios, puntuación, muestreo y trazabilidad.
- `docs/fase-0/01-longlist-referentes.md`: 10–15 identidades verificadas.
- `docs/fase-0/02-matriz-seleccion.md`: puntuaciones, justificación y gate de Camilo.
- `docs/fase-0/referentes/{es-dotcsv,es-midudev,es-eloisa-wolf,en-kurzgesagt,en-the-futur,en-statquest}/`
  (tier `core`): ficha, inventario, muestra 25–35, análisis y auditoría.
- `docs/fase-0/referentes/{es-quantumfracture,es-la-hiperactina,en-matt-wolfe,en-coldfusion}/` (tier
  `satellite`): ficha, inventario, dossier dirigido 8–10, pregunta de contraste, análisis y auditoría;
  sin comentarios por defecto.
- `docs/fase-0/comparativas/{posicionamiento,formatos-y-series,titulos-y-miniaturas,comunidad-y-distribucion,modelo-operativo,anexo-satelites}.md`.
- `docs/fase-0/youtube-capacidades-2026.md`: posibilidades verificadas de canal profesional.
- `docs/fase-0/conclusiones-para-ia-sin-barreras.md`: respuesta a la pregunta de cierre.
- `docs/fase-0/evidencias/manifest.json`: hashes, fechas, fuentes y estado de lotes.

---

### Task 1: Cerrar y migrar `youtube-analyzer` como repositorio hermano

**Files:**
- Audit only: `/Users/user/youtube-analyzer/.gitignore`
- Audit only: `/Users/user/youtube-analyzer/.github/`
- Audit only: `/Users/user/youtube-analyzer/AGENTS.md`
- Move: `/Users/user/youtube-analyzer` → `/Users/user/proyectos/youtube-analyzer`
- Modify: registros IgoTech que ya contengan la ruta antigua

**Interfaces:**
- Consumes: migrador DT-041 y los cambios preexistentes de otro autor.
- Produces: motor limpio y verificable en `/Users/user/proyectos/youtube-analyzer`.

- [ ] **Step 1: Inspeccionar sin absorber cambios ajenos**

Run:

```bash
git -C /Users/user/youtube-analyzer status --short
git -C /Users/user/youtube-analyzer diff -- .gitignore
git -C /Users/user/youtube-analyzer ls-files --others --exclude-standard .github AGENTS.md
```

Expected: identificar exactamente `M .gitignore`, `.github/` y `AGENTS.md`. No descartarlos ni incluirlos en un commit de Fase 0 sin determinar su origen. Si Camilo no confirma que se pueden cerrar como una unidad coherente, detener solo esta migración y conservar la ruta actual.

- [ ] **Step 2: Cerrar los cambios preexistentes de forma separada**

Verificar el contenido, ejecutar los checks relacionados y crear un commit cuyo mensaje describa únicamente esos cambios. Si no forman una unidad, dividirlos en commits selectivos. Nunca usar `git add -A`.

- [ ] **Step 3: Enrolar el motor antes de moverlo**

Usar:

```yaml
alias: youtube-analyzer
name: youtube-analyzer
path: /Users/user/youtube-analyzer
agenda_key: "youtube-analyzer — motor de investigación audiovisual"
line: tooling-investigacion
criticality: medium
```

Añadirlo a `fleet.repos`, guard, índice de portafolio y Agenda antes del dry-run.

- [ ] **Step 4: Ejecutar dry-run y migración**

Run:

```bash
SRC_ROOT=/Users/user /Users/user/IgoTech/scripts/migrar-proyecto.sh youtube-analyzer --class active
SRC_ROOT=/Users/user /Users/user/IgoTech/scripts/migrar-proyecto.sh youtube-analyzer --class active --apply
```

Expected: destino canónico, registros reconocidos, árbol limpio y sin symlink antiguo.

- [ ] **Step 5: Verificar la línea base**

Run:

```bash
cd /Users/user/proyectos/youtube-analyzer
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt -r requirements-dev.txt
.venv/bin/pytest -q
git status --short
```

Expected: 62 o más pruebas pasan y árbol limpio. Registrar el conteo real; no fijar 62 si el baseline ya creció.

### Task 2: Implementar el cliente oficial de YouTube Data API

**Files:**
- Create: `/Users/user/proyectos/youtube-analyzer/youtube_data.py`
- Create: `/Users/user/proyectos/youtube-analyzer/tests/test_youtube_data.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/config.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/requirements.txt`
- Modify: `/Users/user/proyectos/youtube-analyzer/.env.example`

**Interfaces:**
- Consumes: `YOUTUBE_API_KEY` y un transporte HTTP inyectable.
- Produces: `YouTubeDataClient.request(resource: str, params: Mapping[str, str]) -> dict`, `iter_pages(resource, params) -> Iterator[dict]`, `chunks(values, size=50) -> Iterator[list[str]]`, `get_youtube_api_key() -> str`.

- [ ] **Step 1: Escribir pruebas de paginación, lote y errores**

Las pruebas crean un `fake_transport(url: str, params: dict) -> dict` que devuelve dos páginas. Deben afirmar: `pageToken` solo aparece en la segunda llamada; `chunks(range(101), 50)` produce tamaños `[50, 50, 1]`; respuesta `error` lanza `YouTubeAPIError` con código y mensaje; `get_youtube_api_key()` no exige `OPENAI_API_KEY` ni vault.

- [ ] **Step 2: Ejecutar el fallo inicial**

Run: `.venv/bin/pytest tests/test_youtube_data.py -v`

Expected: FAIL con `ModuleNotFoundError: youtube_data`.

- [ ] **Step 3: Implementar las interfaces mínimas**

```python
class YouTubeAPIError(RuntimeError):
    pass

Transport = Callable[[str, Mapping[str, str]], dict]

class YouTubeDataClient:
    BASE_URL = "https://www.googleapis.com/youtube/v3"

    def __init__(self, api_key: str, transport: Transport | None = None) -> None:
        self.api_key = api_key
        self.transport = transport or self._http_get

    @staticmethod
    def _http_get(url: str, params: Mapping[str, str]) -> dict:
        response = requests.get(url, params=params, timeout=30)
        response.raise_for_status()
        return response.json()

    def request(self, resource: str, params: Mapping[str, str]) -> dict:
        payload = self.transport(
            f"{self.BASE_URL}/{resource}", {**params, "key": self.api_key}
        )
        if "error" in payload:
            detail = payload["error"]
            raise YouTubeAPIError(f"{detail.get('code')}: {detail.get('message')}")
        return payload

    def iter_pages(self, resource: str, params: Mapping[str, str]) -> Iterator[dict]:
        page_token = None
        while True:
            page_params = dict(params)
            if page_token:
                page_params["pageToken"] = page_token
            payload = self.request(resource, page_params)
            yield payload
            page_token = payload.get("nextPageToken")
            if not page_token:
                return

def chunks(values: Sequence[str], size: int = 50) -> Iterator[list[str]]:
    if size < 1:
        raise ValueError("size must be positive")
    for start in range(0, len(values), size):
        yield list(values[start:start + size])
```

La key se añade dentro de `request`; los logs nunca imprimen parámetros con `key`.

- [ ] **Step 4: Ejecutar pruebas y suite completa**

Run:

```bash
.venv/bin/pytest tests/test_youtube_data.py -v
.venv/bin/pytest -q
```

Expected: todas pasan.

- [ ] **Step 5: Commit**

```bash
git add youtube_data.py config.py requirements.txt .env.example tests/test_youtube_data.py
git commit -m "feat: add YouTube Data API client"
```

### Task 3: Construir inventarios reproducibles de canal

**Files:**
- Create: `/Users/user/proyectos/youtube-analyzer/channel_inventory.py`
- Create: `/Users/user/proyectos/youtube-analyzer/tests/test_channel_inventory.py`

**Interfaces:**
- Consumes: `YouTubeDataClient`, channel ID inequívoco y `captured_at` UTC.
- Produces: `ChannelInventory`, `VideoRecord`, `build_channel_inventory(client, channel_id, captured_at)`, `write_inventory_json()`, `write_inventory_csv()`.

- [ ] **Step 1: Escribir pruebas de normalización**

Probar: canal inexistente → `ChannelIdentityError`; IDs duplicados en playlist → un registro; métrica ausente → `None`; duración `PT1H2M3S` → `3723`; video privado conserva ID, `availability="unavailable"` y valores desconocidos en `None`; orden final por `published_at`, luego `video_id`.

- [ ] **Step 2: Ejecutar el fallo inicial**

Run: `.venv/bin/pytest tests/test_channel_inventory.py -v`

Expected: FAIL con módulo ausente.

- [ ] **Step 3: Crear los modelos estables**

```python
@dataclass(frozen=True)
class VideoRecord:
    video_id: str
    url: str
    title: str | None
    description: str | None
    published_at: str | None
    duration_seconds: int | None
    view_count: int | None
    like_count: int | None
    comment_count: int | None
    thumbnail_url: str | None
    live_broadcast_content: str | None
    availability: str

@dataclass(frozen=True)
class ChannelInventory:
    schema_version: str
    captured_at: str
    channel_id: str
    title: str
    custom_url: str | None
    uploads_playlist_id: str
    declared_public_video_count: int | None
    videos: Sequence[VideoRecord]
```

`schema_version` inicia en `1.0`. El tipo editorial largo/Short/podcast/serie no se infiere como verdad desde duración: queda en un archivo de clasificación curada posterior.

- [ ] **Step 4: Implementar adquisición y exportación**

Usar `channels.list(part=snippet,contentDetails,statistics,id=channel_id)`, `playlistItems.list(part=contentDetails,snippet,playlistId=uploads_playlist_id,maxResults=50)` y `videos.list(part=snippet,contentDetails,statistics,status,id=comma_joined_video_ids)` en lotes de 50. JSON se escribe con claves ordenadas y UTF-8; CSV conserva columnas en el orden del dataclass.

- [ ] **Step 5: Ejecutar pruebas**

Run:

```bash
.venv/bin/pytest tests/test_channel_inventory.py -v
.venv/bin/pytest -q
```

Expected: PASS.

- [ ] **Step 6: Commit**

```bash
git add channel_inventory.py tests/test_channel_inventory.py
git commit -m "feat: inventory complete YouTube channels"
```

### Task 4: Implementar muestreo profundo determinista

**Files:**
- Create: `/Users/user/proyectos/youtube-analyzer/sample_selector.py`
- Create: `/Users/user/proyectos/youtube-analyzer/tests/test_sample_selector.py`

**Interfaces:**
- Consumes: `ChannelInventory`, `as_of: date`, `target_size: int = 30`, y etiquetas editoriales opcionales `Mapping[str, set[str]]`.
- Produces: `SampleEntry(video_id, strata, rank_reason, metrics_snapshot)` y `select_sample(inventory, as_of, target_size, editorial_labels) -> list[SampleEntry]`.

- [ ] **Step 1: Escribir pruebas del algoritmo**

Fixture de 50 videos. Afirmar: resultado de 30 IDs únicos; 8 mayores por views; 6 recientes; 6 por velocidad `views/max(age_days, 1)` excluyendo menores de 14 días; hasta 4 de bajo desempeño mayores de 180 días; hasta 6 etiquetas editoriales `serie`, `directo`, `entrevista`, `podcast`, `short`, `conversion`; desempate por `video_id`; catálogos de 27 devuelven 27 con excepción `catalog_smaller_than_target`.

- [ ] **Step 2: Ejecutar fallo inicial**

Run: `.venv/bin/pytest tests/test_sample_selector.py -v`

Expected: FAIL con módulo ausente.

- [ ] **Step 3: Implementar selección y razones acumulables**

```python
@dataclass(frozen=True)
class SampleEntry:
    video_id: str
    strata: Sequence[str]
    rank_reason: str
    metrics_snapshot: dict[str, int | float | None]

def select_sample(
    inventory: ChannelInventory,
    as_of: date,
    target_size: int = 30,
    editorial_labels: Mapping[str, set[str]] | None = None,
) -> list[SampleEntry]:
    if not 25 <= target_size <= 35:
        raise ValueError("target_size must be between 25 and 35")
    labels = editorial_labels or {}
    selected: dict[str, set[str]] = {}
    ordered_ids: list[str] = []

    def age_days(video: VideoRecord) -> int:
        published = datetime.fromisoformat(video.published_at.replace("Z", "+00:00")).date()
        return max((as_of - published).days, 1)

    def add(videos: Sequence[VideoRecord], stratum: str, limit: int) -> None:
        for video in list(videos)[:limit]:
            if video.video_id not in selected:
                ordered_ids.append(video.video_id)
                selected[video.video_id] = set()
            selected[video.video_id].add(stratum)

    public = [v for v in inventory.videos if v.availability == "public"]
    by_views = sorted(public, key=lambda v: (-(v.view_count or 0), v.video_id))
    recent = sorted(public, key=lambda v: v.video_id)
    recent.sort(key=lambda v: v.published_at or "", reverse=True)
    velocity = sorted(
        [v for v in public if age_days(v) >= 14],
        key=lambda v: (-((v.view_count or 0) / age_days(v)), v.video_id),
    )
    low = sorted(
        [v for v in public if age_days(v) >= 180],
        key=lambda v: ((v.view_count or 0), v.video_id),
    )
    editorial = sorted(
        [v for v in public if labels.get(v.video_id)],
        key=lambda v: (-len(labels[v.video_id]), v.video_id),
    )

    add(by_views, "top_views", 8)
    add(recent, "recent", 6)
    add(velocity, "velocity", 6)
    add(low, "low_performance", 4)
    add(editorial, "editorial", 6)
    add(by_views, "fill_by_views", target_size)

    by_id = {video.video_id: video for video in inventory.videos}
    result = []
    for video_id in ordered_ids[:min(target_size, len(public))]:
        video = by_id[video_id]
        age = age_days(video)
        result.append(SampleEntry(
            video_id=video_id,
            strata=tuple(sorted(selected[video_id])),
            rank_reason=", ".join(sorted(selected[video_id])),
            metrics_snapshot={
                "views": video.view_count,
                "comments": video.comment_count,
                "age_days": age,
                "views_per_day": (video.view_count or 0) / age,
            },
        ))
    return result
```

Importar `datetime` y añadir estratos en el orden `top_views`, `recent`, `velocity`, `low_performance`, `editorial`; deduplicar conservando todas las razones; completar hasta 30 por views si los estratos no alcanzan. El manifiesto de la CLI registra `catalog_smaller_than_target` cuando el resultado contiene menos piezas que `target_size`.

- [ ] **Step 4: Ejecutar pruebas y commit**

```bash
.venv/bin/pytest tests/test_sample_selector.py -v
.venv/bin/pytest -q
git add sample_selector.py tests/test_sample_selector.py
git commit -m "feat: select reproducible channel samples"
```

### Task 5: Implementar análisis editorial sin versionar transcripciones

**Files:**
- Create: `/Users/user/proyectos/youtube-analyzer/reference_analyzer.py`
- Create: `/Users/user/proyectos/youtube-analyzer/reference_writer.py`
- Create: `/Users/user/proyectos/youtube-analyzer/tests/test_reference_analyzer.py`
- Create: `/Users/user/proyectos/youtube-analyzer/tests/test_reference_writer.py`

**Interfaces:**
- Consumes: transcript local, `VideoRecord`, metadatos de muestra y API key OpenAI.
- Produces: `ReferenceAnalysis` JSON validado y Markdown que contiene fuente/timestamps, nunca el transcript completo.

- [ ] **Step 1: Escribir pruebas del esquema**

Exigir claves: `problem_topic`, `title_thumbnail_promise`, `opening_hook`, `narrative_structure`, `depth_evidence`, `presentation_production`, `call_to_action`, `ecosystem_business`, `audience_signals`, `claims`. Cada `claim` contiene `text`, `source_url`, `timestamp_seconds | null`, `evidence_kind`. JSON inválido o clave ausente lanza `ReferenceAnalysisError`.

- [ ] **Step 2: Ejecutar el fallo inicial**

Run: `.venv/bin/pytest tests/test_reference_analyzer.py tests/test_reference_writer.py -v`

Expected: FAIL por módulos ausentes.

- [ ] **Step 3: Implementar analizador con cliente inyectable**

```python
def analyze_reference(
    transcript: str,
    video: VideoRecord,
    api_key: str,
    completion_client: Callable[[list[dict]], str] | None = None,
) -> dict:
    text = transcript[:80_000]
    if completion_client is None:
        openai_client = OpenAI(api_key=api_key)
        completion_client = lambda messages: openai_client.chat.completions.create(
            model="gpt-4o-mini",
            messages=messages,
            response_format={"type": "json_object"},
            temperature=0.2,
        ).choices[0].message.content
    raw = completion_client([
        {"role": "system", "content": REFERENCE_SYSTEM_PROMPT},
        {"role": "user", "content": json.dumps({
            "video": asdict(video), "transcript": text
        }, ensure_ascii=False)},
    ])
    return validate_reference_analysis(json.loads(raw))

def validate_reference_analysis(data: dict) -> dict:
    required = {
        "problem_topic", "title_thumbnail_promise", "opening_hook",
        "narrative_structure", "depth_evidence", "presentation_production",
        "call_to_action", "ecosystem_business", "audience_signals", "claims",
    }
    missing = required - data.keys()
    if missing:
        raise ReferenceAnalysisError(f"missing keys: {sorted(missing)}")
    for claim in data["claims"]:
        claim_required = {"text", "source_url", "timestamp_seconds", "evidence_kind"}
        if claim_required - claim.keys():
            raise ReferenceAnalysisError("claim has missing evidence fields")
    return data
```

`REFERENCE_SYSTEM_PROMPT` enumera las diez claves exactas del validador, exige español, distingue observación de inferencia, prohíbe inventar timestamps y usa `null` cuando el transcript no tiene marcas temporales. Limitar texto a 80.000 caracteres como el analizador existente.

- [ ] **Step 4: Implementar escritor derivado**

```python
def render_reference_markdown(video: VideoRecord, sample: SampleEntry, analysis: dict) -> str:
    sections = [
        ("Problema y tema", "problem_topic"),
        ("Promesa de título y miniatura", "title_thumbnail_promise"),
        ("Hook inicial", "opening_hook"),
        ("Estructura narrativa", "narrative_structure"),
        ("Profundidad y evidencia", "depth_evidence"),
        ("Presentación y producción", "presentation_production"),
        ("Llamada a la acción", "call_to_action"),
        ("Ecosistema y modelo", "ecosystem_business"),
        ("Señales de audiencia", "audience_signals"),
    ]
    body = "\n\n".join(f"## {title}\n{analysis[key]}" for title, key in sections)
    claims = "\n".join(
        f"| {c['text']} | {c['source_url']} | {c['timestamp_seconds']} | {c['evidence_kind']} |"
        for c in analysis["claims"]
    )
    return (
        f"---\nvideo_id: {video.video_id}\nurl: {video.url}\n"
        f"estratos: {json.dumps(list(sample.strata), ensure_ascii=False)}\n"
        "estado: BORRADOR\n---\n\n"
        f"# {video.title}\n\n{body}\n\n## Afirmaciones trazables\n"
        "| Afirmación | Fuente | Segundo | Tipo de evidencia |\n|---|---|---:|---|\n"
        f"{claims}\n"
    )

def write_reference_markdown(
    output_dir: Path, video: VideoRecord, sample: SampleEntry, analysis: dict
) -> Path:
    output_dir.mkdir(parents=True, exist_ok=True)
    destination = output_dir / f"{video.video_id}.md"
    destination.write_text(
        render_reference_markdown(video, sample, analysis), encoding="utf-8"
    )
    return destination
```

El Markdown incluye frontmatter con `video_id`, URL, `captured_at`, estratos y estado `BORRADOR`; luego las ocho dimensiones y una tabla de afirmaciones. La prueba usa una frase de 500 caracteres del transcript y confirma que no aparece en el archivo.

- [ ] **Step 5: Ejecutar pruebas y commit**

```bash
.venv/bin/pytest tests/test_reference_analyzer.py tests/test_reference_writer.py -v
.venv/bin/pytest -q
git add reference_analyzer.py reference_writer.py tests/test_reference_analyzer.py tests/test_reference_writer.py
git commit -m "feat: analyze editorial reference videos"
```

### Task 6: Crear CLI resumible para inventario, muestra y lote

**Files:**
- Create: `/Users/user/proyectos/youtube-analyzer/phase0_cli.py`
- Create: `/Users/user/proyectos/youtube-analyzer/tests/test_phase0_cli.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/.gitignore`
- Modify: `/Users/user/proyectos/youtube-analyzer/README.md`

**Interfaces:**
- Consumes: `--project-root`, `--reference-id`, `--channel-id`, `--captured-at`, keys de entorno.
- Produces: comandos `inventory`, `sample`, `comments` y `analyze-batch`; `run-state.json` local con estados `pending|complete|failed`.

- [ ] **Step 1: Escribir pruebas CLI sin red**

Mockear cliente, transcriptor y analizador. Afirmar: `inventory` crea JSON/CSV; `sample` crea `sample.json`; `comments` consulta los 10 IDs estratificados y escribe solo en `data/raw`; segundo `analyze-batch` salta IDs `complete`; fallo conserva `error`, `attempts` y sigue con el siguiente ID; `--max-attempts 3` evita un cuarto intento.

- [ ] **Step 2: Ejecutar el fallo inicial**

Run: `.venv/bin/pytest tests/test_phase0_cli.py -v`

Expected: FAIL por módulo ausente.

- [ ] **Step 3: Implementar comandos y rutas**

Rutas exactas bajo el proyecto consumidor:

```text
docs/fase-0/referentes/<reference-id>/inventario.json
docs/fase-0/referentes/<reference-id>/inventario.csv
docs/fase-0/referentes/<reference-id>/sample.json
docs/fase-0/referentes/<reference-id>/analisis/<video-id>.md
data/raw/<reference-id>/run-state.json
data/raw/<reference-id>/comments.json
data/transcripts/<reference-id>/<video-id>.txt
```

Escribir archivos finales mediante temporal + `Path.replace()`. El lote llama a `transcribe(url)`; si Whisper falla, marca `failed` y no llama al analizador. `comments` selecciona 5 IDs con estrato `top_views`, 3 con `recent` y 2 con etiqueta `conversion`, deduplica por ID y llama a `commentThreads.list` con `part=snippet,replies`, `maxResults=20`, `order=relevance` y `textFormat=plainText`; cuando comentarios están desactivados registra `status: disabled`.

- [ ] **Step 4: Añadir exclusiones y documentación**

Ignorar `data/raw/`, `data/transcripts/`, `data/audio/` y `.env`. README debe mostrar comandos completos con `--project-root /Users/user/proyectos/IA-Sin-Barreras` y aclarar que el motor no posee la documentación de marca.

- [ ] **Step 5: Ejecutar suite y commit**

```bash
.venv/bin/pytest tests/test_phase0_cli.py -v
.venv/bin/pytest -q
git diff --check
git add phase0_cli.py tests/test_phase0_cli.py .gitignore README.md
git commit -m "feat: orchestrate resumable phase zero batches"
```

### Task 7: Formalizar metodología, longlist y selección 3+3 (histórico — completado bajo el alcance original)

> **Estado histórico:** esta Task se ejecutó y quedó auditada bajo el alcance original 3+3
> (`docs/fase-0/00-metodologia.md` a `03-ledger-evidencia-puntajes.md`, actualmente en revisión 3,
> `EN_AUDITORIA`). El 2026-09-02 Camilo amplió el alcance a 5+5 tiered (seis núcleos, cuatro
> satélites) — ver `docs/superpowers/specs/2026-09-02-fase-0-5x5-tiered-design.md`. Los pasos de
> abajo describen lo que ya ocurrió y no se re-ejecutan; la selección estratégica vigente para las
> Tasks 8–12 es la de esa spec, no la propuesta 3+3 de esta Task. La actualización de los cuatro
> documentos de Task 7 y del manifiesto se ejecuta en la revisión 3, antes de la Task 8.

**Files:**
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/00-metodologia.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/01-longlist-referentes.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/02-matriz-seleccion.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/evidencias/manifest.json`

**Interfaces:**
- Consumes: fuentes públicas actuales y criterios de la spec.
- Produces (histórico): 10–15 candidatos identificados por `channel_id`, puntuación 0–5 en diez criterios y propuesta 3+3 posteriormente sustituida por la aprobación 5+5.

- [x] **Step 1: Escribir la metodología antes de investigar candidatos**

Definir escala común: `0` sin evidencia, `1` débil, `2` limitada, `3` competente, `4` fuerte, `5` excepcional. Pesos: impacto verificable 15%; relevancia 15%; autoridad 10%; originalidad 10%; formatos 10%; comunidad 10%; marca personal 10%; conexión empresarial 10%; consistencia 5%; educación frente a promoción 5%. Guardar fórmula y fecha.

- [x] **Step 2: Investigar 10–15 candidatos con identidad inequívoca**

Para cada candidato registrar idioma, nombre, URL, `channel_id`, razón de inclusión y al menos dos fuentes públicas. Si URL/handle no resuelve a un ID único, marcar `IDENTIDAD_NO_CONFIRMADA` y excluirlo de la puntuación final hasta resolverlo.

- [x] **Step 3: Puntuar con evidencia, no por fama**

Cada celda 4–5 debe tener nota o enlace que la justifique. La matriz calcula total ponderado y añade `capacidad_referente`: por ejemplo comunidad, narrativa, formatos, prueba de impacto o conexión empresa-contenido.

- [x] **Step 4: Proponer 3+3 y pedir el gate de Camilo**

La propuesta debe explicar por qué cada finalista añade una capacidad distinta y por qué el siguiente candidato queda fuera. No ejecutar inventarios masivos hasta que Camilo escriba su aprobación o ajuste.

- [x] **Step 5: Abrir auditoría de selección**

Cambiar estado a `EN_AUDITORIA`, pedir a Claude verificar identidad, fuentes, aritmética y sesgos lingüísticos/comerciales. Resolver críticos/altos antes de registrar `APROBADO`.

- [x] **Step 6: Commit**

```bash
git add docs/fase-0/00-metodologia.md docs/fase-0/01-longlist-referentes.md \
  docs/fase-0/02-matriz-seleccion.md docs/fase-0/evidencias/manifest.json docs/auditoria
git commit -m "research: select six channel references"
```

### Task 8: Extender el motor para muestreo por nivel (`tier=core|satellite`)

> **Motivo:** Camilo aprobó el 2026-09-02 el alcance 5+5 tiered
> (`docs/superpowers/specs/2026-09-02-fase-0-5x5-tiered-design.md`). El selector, el CLI y el
> manifiesto actuales sólo conocen una muestra uniforme de 25–35 piezas sin distinguir núcleo de
> satélite. Esta Task es puramente de motor (TDD), se ejecuta en el worktree del motor y no toca
> `IA-Sin-Barreras/docs/fase-0`; los diez inventarios y muestras reales se ejecutan después, en la
> Task 9.

**Files:**
- Modify: `/Users/user/proyectos/youtube-analyzer/sample_selector.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/phase0_cli.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/tests/test_sample_selector.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/tests/test_phase0_cli.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/README.md`

**Interfaces:**
- Consumes: `ChannelInventory`, `as_of`, `tier: Literal["core", "satellite"] = "core"`, `contrast_question: str | None = None` (obligatorio sólo si `tier="satellite"`).
- Produces: `select_sample(inventory, as_of, target_size=30, editorial_labels=None, tier="core", contrast_question=None) -> list[SampleEntry]` con validación de rango por nivel; `sample.json` con `tier` y `contrast_question` en el sobre; CLI `sample --tier {core,satellite} --contrast-question TEXT`; CLI `comments` que omite satélites por defecto salvo `--force-comments`.

- [x] **Step 1: Escribir pruebas de rango, validación y CLI por nivel**

Añadir a `tests/test_sample_selector.py`: `tier="core"` conserva el rango `25–35` ya probado;
`tier="satellite"` acepta `target_size` entre `8` y `10` y rechaza fuera de rango con `ValueError`;
`tier="satellite"` sin `contrast_question` (o vacío) lanza `ValueError`; un `tier` fuera de
`{"core", "satellite"}` lanza `ValueError`; el resultado no cambia de forma (`SampleEntry` sin campos
nuevos).

Añadir a `tests/test_phase0_cli.py`: `sample --tier satellite --contrast-question "..."` escribe
`sample.json` con `"tier": "satellite"` y `"contrast_question"` igual al valor dado; `sample --tier
core` (o el valor por defecto) escribe `"tier": "core"` y `"contrast_question": null`; `comments` sin
`--force-comments` sobre una fila con `--tier satellite` no llama `commentThreads.list` y registra
`"status": "skipped_satellite_default"` en `run-state.json`; `comments --force-comments
--contrast-question "..."` sobre una fila satélite sí ejecuta el muestreo y registra la pregunta que
lo justifica; el comportamiento de `tier=core` no cambia frente a las pruebas existentes.

- [x] **Step 2: Ejecutar el fallo inicial**

Run:

```bash
.venv/bin/pytest tests/test_sample_selector.py tests/test_phase0_cli.py -v
```

Expected: FAIL — `select_sample()` y los comandos CLI no aceptan `tier` ni `contrast_question` todavía.

- [x] **Step 3: Implementar la validación por nivel**

```python
CORE_RANGE = range(25, 36)
SATELLITE_RANGE = range(8, 11)

def select_sample(
    inventory: ChannelInventory,
    as_of: date,
    target_size: int = 30,
    editorial_labels: Mapping[str, set[str]] | None = None,
    tier: str = "core",
    contrast_question: str | None = None,
) -> list[SampleEntry]:
    if tier not in {"core", "satellite"}:
        raise ValueError("tier must be 'core' or 'satellite'")
    if tier == "core" and target_size not in CORE_RANGE:
        raise ValueError("target_size must be between 25 and 35 for tier=core")
    if tier == "satellite":
        if target_size not in SATELLITE_RANGE:
            raise ValueError("target_size must be between 8 and 10 for tier=satellite")
        if not contrast_question or not contrast_question.strip():
            raise ValueError("contrast_question is required for tier=satellite")
    # ... cuerpo existente de estratos y relleno, sin cambios ...
```

En `phase0_cli.py`, el comando `sample` añade `--tier` (por defecto `core`) y `--contrast-question`, y escribe el sobre:

```python
sample_payload = {
    "tier": tier,
    "contrast_question": contrast_question if tier == "satellite" else None,
    "entries": [asdict(entry) for entry in entries],
}
```

El comando `comments` lee `tier` desde `sample.json`; si `tier == "satellite"` y no se pasó
`--force-comments`, escribe `{"status": "skipped_satellite_default"}` en `run-state.json` para ese
`reference-id` y no llama a la API. `--force-comments` exige `--contrast-question` para dejar
registrada la hipótesis que justifica el gasto de cuota.

- [x] **Step 4: Ejecutar pruebas y suite completa**

Run:

```bash
.venv/bin/pytest tests/test_sample_selector.py tests/test_phase0_cli.py -v
.venv/bin/pytest -q
```

Expected: todas pasan; el conteo total crece frente al baseline de la Task 6.

- [x] **Step 5: Documentar y commit**

Actualizar `README.md` con `--tier` y `--force-comments`. Run:

```bash
git add sample_selector.py phase0_cli.py tests/test_sample_selector.py tests/test_phase0_cli.py README.md
git commit -m "feat: add core/satellite tier to sample selection"
```

### Task 9: Inventariar y muestrear los diez referentes (seis núcleos, cuatro satélites)

**Files:**
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/referentes/<reference-id>/ficha.md`
- Generate: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/referentes/<reference-id>/inventario.{json,csv}`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/referentes/<reference-id>/clasificacion-editorial.json`
- Generate: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/referentes/<reference-id>/sample.json`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/evidencias/manifest.json`

**Interfaces:**
- Consumes: diez filas aprobadas por Camilo con `reference_id`, `channel_id` y `tier` — núcleos
  `es-dotcsv`, `es-midudev`, `es-eloisa-wolf`, `en-kurzgesagt`, `en-the-futur`, `en-statquest`;
  satélites `es-quantumfracture`, `es-la-hiperactina`, `en-matt-wolfe`, `en-coldfusion`.
- Produces: inventario contrastado de los diez canales; muestra núcleo regenerable de 25–35 videos;
  dossier satélite regenerable de 8–10 videos con pregunta de contraste registrada.

- [x] **Step 1: Ejecutar inventario por cada una de las diez filas aprobadas**

Preflight obligatorio: usar el motor versionado en `youtube-analyzer` hasta el commit `7a18849`, regenerar
las diez muestras en esta Task y no reutilizar un `sample.json` legado sin `tier`. Antes de ejecutar
comentarios, comprobar en los diez sobres que `tier` existe, coincide con la matriz aprobada y que
todo satélite conserva su `contrast_question` no vacía.

Para cada una de las diez filas:

```bash
/Users/user/proyectos/youtube-analyzer/.venv/bin/python \
  /Users/user/proyectos/youtube-analyzer/phase0_cli.py inventory \
  --project-root /Users/user/proyectos/IA-Sin-Barreras \
  --reference-id <valor-reference_id-de-la-matriz> \
  --channel-id <valor-channel_id-de-la-matriz> \
  --captured-at <fecha-UTC-ISO8601>
```

Los valores entre ángulos se leen literalmente de la fila aprobada; no se adivinan desde el nombre
visible. El inventario se ejecuta completo para los diez, incluidos los cuatro satélites.

- [x] **Step 2: Contrastar catálogo**

Comparar cantidad inventariada, `declared_public_video_count` y conteo visible para cada uno de los
diez canales. Diferencias se explican como privados, eliminados, restringidos o eventual
consistencia; nunca se corrige el snapshot manualmente.

- [ ] **Step 3: Clasificar formatos del inventario completo**

Crear `clasificacion-editorial.json` por `video_id` para el catálogo completo de cada referente, conforme
al [contrato editorial aprobado](../../fase-0/05-contrato-clasificacion-editorial.md). Las etiquetas
permitidas son `largo`, `short`, `directo`, `entrevista`, `podcast`, `serie`, `conversion`; cada una cita
playlist, URL o señal visible. Duración sola no prueba una etiqueta. Las 216 piezas candidatas anteriores
se preservan sólo como línea base para comparar el efecto del muestreo regenerado.

- [ ] **Step 4: Generar la muestra según el nivel de cada referente**

Antes de escalar, ejecutar y validar el piloto Dot CSV: persistir `as_of`, hash de inventario y commit del
motor; verificar cobertura, elegibilidad, unicidad y trazabilidad; y solicitar auditoría ciega de Claude.
La regeneración de los otros nueve canales queda bloqueada hasta cerrar ese piloto.

Para los seis núcleos:

```bash
/Users/user/proyectos/youtube-analyzer/.venv/bin/python \
  /Users/user/proyectos/youtube-analyzer/phase0_cli.py sample \
  --project-root /Users/user/proyectos/IA-Sin-Barreras \
  --reference-id <valor-reference_id-de-la-matriz> \
  --as-of <fecha-YYYY-MM-DD> --target-size 30 --tier core
```

Para los cuatro satélites, con la pregunta de contraste exacta de cada uno:

```bash
/Users/user/proyectos/youtube-analyzer/.venv/bin/python \
  /Users/user/proyectos/youtube-analyzer/phase0_cli.py sample \
  --project-root /Users/user/proyectos/IA-Sin-Barreras \
  --reference-id <valor-reference_id-de-la-matriz> \
  --as-of <fecha-YYYY-MM-DD> --target-size 9 --tier satellite \
  --contrast-question "<pregunta-de-contraste-de-la-fila>"
```

Preguntas de contraste fijadas por el spec 5x5 tiered:

| `reference_id` | Pregunta de contraste |
| --- | --- |
| `es-quantumfracture` | ¿Qué mecanismos hacen que una explicación de un asunto público complejo conserve rigor y narrativa? |
| `es-la-hiperactina` | ¿Qué cambia cuando la explicación debe ser especialmente prudente por su posible impacto en salud/servicios sensibles? |
| `en-matt-wolfe` | ¿Qué arquitectura canal–producto puede adaptarse éticamente y qué tácticas deben quedar fuera? |
| `en-coldfusion` | ¿Qué elementos de estructura documental hacen entendible un caso tecnológico/organizacional de mayor duración? |

Expected: núcleos con 25–35 IDs únicos o excepción explícita por catálogo menor; satélites con 8–10
IDs únicos y `contrast_question` no vacía en `sample.json`.

- [ ] **Step 5: Registrar hashes y commit**

El manifest guarda SHA-256, fecha, comando, cantidad y `tier` por archivo. Ejecutar `git
check-ignore` contra un transcript de prueba antes de commitear.

```bash
git add docs/fase-0/referentes docs/fase-0/evidencias/manifest.json
git commit -m "research: inventory and sample ten reference channels by tier"
```

### Task 10: Analizar las piezas y señales de audiencia por nivel

**Files:**
- Generate: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/referentes/<reference-id>/analisis/<video-id>.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/referentes/<reference-id>/audiencia.md` (sólo núcleos)
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/referentes/<reference-id>/patrones.md` (sólo núcleos)
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/referentes/<reference-id>/contraste.md` (sólo satélites)
- Local only: `/Users/user/proyectos/IA-Sin-Barreras/data/{raw,transcripts}/`

**Interfaces:**
- Consumes: diez `sample.json` (seis núcleo, cuatro satélite), subtítulos públicos o Whisper
  temporal, comentarios públicos muestreados sólo para núcleos por defecto.
- Produces: 150–210 análisis derivados de los núcleos, 32–40 análisis derivados de los satélites,
  seis síntesis de audiencia/patrones y cuatro fichas de contraste.

- [ ] **Step 1: Ejecutar lotes resumibles por referente**

```bash
/Users/user/proyectos/youtube-analyzer/.venv/bin/python \
  /Users/user/proyectos/youtube-analyzer/phase0_cli.py analyze-batch \
  --project-root /Users/user/proyectos/IA-Sin-Barreras \
  --reference-id <valor-reference_id-de-la-matriz> --max-attempts 3
```

Ejecutar para los diez referentes. Reanudar el mismo comando después de fallos. No borrar
`run-state.json` para forzar una apariencia de completitud.

- [ ] **Step 2: Auditar cobertura del lote**

Por canal, contabilizar `complete`, `failed` y `pending`. Un fallo conserva video, causa, ruta
intentada —subtítulo o Whisper— y fecha. No producir análisis si no existe contenido fuente
suficiente. Aplica a los diez referentes.

- [ ] **Step 3: Muestrear comentarios sólo para los núcleos**

Para cada uno de los seis núcleos ejecutar:

```bash
/Users/user/proyectos/youtube-analyzer/.venv/bin/python \
  /Users/user/proyectos/youtube-analyzer/phase0_cli.py comments \
  --project-root /Users/user/proyectos/IA-Sin-Barreras \
  --reference-id <valor-reference_id-de-la-matriz>
```

El comando toma hasta 20 comentarios de 10 videos: 5 de alto impacto, 3 recientes y 2 de conversión.
Los comentarios crudos van a `data/raw`; `audiencia.md` conserva patrones agregados, URLs y citas
breves. Los cuatro satélites **no** reciben este paso por defecto; si una hipótesis explícita lo
justifica, se ejecuta con `--force-comments --contrast-question "<misma-pregunta-del-sample>"` (Task
8) y la justificación queda registrada en `run-state.json`.

- [ ] **Step 4: Sintetizar patrones (núcleos) y contraste (satélites)**

`patrones.md` (núcleos) contiene: propuesta, formatos, hook/narrativa, evidencia, producción,
CTA/ecosistema, prácticas transferibles, prácticas a evitar y vacíos. Cada sección enlaza al menos
tres piezas cuando el catálogo lo permita.

`contraste.md` (satélites) responde explícitamente la pregunta de contraste de la fila aprobada,
citando al menos tres de las 8–10 piezas del dossier cuando el catálogo lo permita, y se marca como
**evidencia de contraste, no representación exhaustiva del canal**.

- [ ] **Step 5: Verificar propiedad intelectual y commit**

Run:

```bash
git status --short
git ls-files | rg "(^|/)(data/raw|data/transcripts|data/audio|data/video)/" && exit 1 || true
rg -n "Transcripción completa|^.{2000,}$" docs/fase-0/referentes
git diff --check
```

Expected: cero crudos versionados; cualquier coincidencia larga revisada manualmente; Markdown válido.

```bash
git add docs/fase-0/referentes docs/fase-0/evidencias/manifest.json
git commit -m "research: analyze ten reference channels by tier"
```

### Task 11: Sintetizar YouTube 2026 y la estrategia diferencial (seis núcleos + anexo de cuatro satélites)

**Files:**
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/youtube-capacidades-2026.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/comparativas/posicionamiento.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/comparativas/formatos-y-series.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/comparativas/titulos-y-miniaturas.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/comparativas/comunidad-y-distribucion.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/comparativas/modelo-operativo.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/comparativas/anexo-satelites.md`
- Create: `/Users/user/proyectos/IA-Sin-Barreras/docs/fase-0/conclusiones-para-ia-sin-barreras.md`

**Interfaces:**
- Consumes: diez inventarios, muestras/dossieres, análisis, señales de audiencia (núcleos) y fichas
  de contraste (satélites), y documentación oficial vigente de YouTube.
- Produces: decisiones `ADOPTAR`, `ADAPTAR`, `DELIMITAR` o `DESCARTAR` y el espacio diferencial de IA
  Sin Barreras.

- [ ] **Step 1: Investigar capacidades vigentes en fuentes primarias**

Cubrir formatos, podcasts, directos, Shorts, posts/comunidad, membresías, cursos u ofertas educativas disponibles, analítica, miniaturas/títulos y herramientas de traducción/doblaje que estén oficialmente documentadas en la fecha de captura. Citar ayuda oficial de YouTube/Google; marcar disponibilidad regional o de cuenta.

- [ ] **Step 2: Construir las cinco comparativas de núcleo y el anexo de satélites**

Cada uno de los cinco documentos de comparativa usa una tabla con filas de patrón y **seis**
columnas —una por núcleo—, evidencia y decisión para IA Sin Barreras. Una celda vacía se marca
`SIN_EVIDENCIA`, no se interpreta como ausencia real. `anexo-satelites.md` documenta, por cada uno
de los cuatro satélites, la respuesta a su pregunta de contraste y si esa evidencia confirma, matiza
o refuta algo de la comparativa de núcleos; nunca sustituye la tabla principal.

- [ ] **Step 3: Responder la pregunta de cierre**

`conclusiones-para-ia-sin-barreras.md` debe responder explícitamente: qué copiar, qué evitar y qué
espacio de impacto no ocupa ninguno de los diez referentes. Debe conectar el resultado con la
promesa “Menos promesas sobre IA. Más soluciones reales, construidas con organizaciones reales y
resultados verificables”, y proponer una sola vertical inicial, sin diseñar todavía la parrilla de
Fase 1.

- [ ] **Step 4: Crear un registro de decisiones accionables**

Para cada decisión: `ID`, `ADOPTAR|ADAPTAR|DELIMITAR|DESCARTAR`, evidencia, razón, efecto esperado,
costo operativo y gate de validación. `DELIMITAR` se usa cuando la práctica es útil pero su versión
comercial/de venta debe quedar fuera (por ejemplo, tácticas de `es-eloisa-wolf`, `en-the-futur` o
`en-matt-wolfe`). Las decisiones estratégicas quedan `PENDIENTE_CAMILO` hasta aprobación explícita.

- [ ] **Step 5: Commit**

```bash
git add docs/fase-0/youtube-capacidades-2026.md docs/fase-0/comparativas \
  docs/fase-0/conclusiones-para-ia-sin-barreras.md
git commit -m "research: synthesize phase zero channel strategy for ten references"
```

### Task 12: Auditar y cerrar la Fase 0

**Files:**
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/docs/auditoria/CLAUDE-OUTBOX.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/docs/auditoria/pendientes.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/memory/project_estado_real.md`
- Modify: `/Users/user/proyectos/IA-Sin-Barreras/memory/session_handover.md`
- Modify: `/Users/user/AGENDA-MAESTRO.md`

**Interfaces:**
- Consumes: todos los criterios de aceptación de investigación.
- Produces: `FASE_0_APROBADA` o estado honesto con bloqueos; autorización de Camilo para pasar a Fase 1.

- [ ] **Step 1: Ejecutar controles cuantitativos**

Verificar mediante script o `jq`: 10–15 candidatos en el longlist; exactamente 5 `es-*` y 5 `en-*`
entre los diez seleccionados; exactamente seis marcados `tier=core` (incluida `es-eloisa-wolf`) y
cuatro `tier=satellite`; 25–35 muestras por canal núcleo y 8–10 por dossier satélite salvo excepción
documentada; cada satélite con `contrast_question` no vacía; `captured_at` en inventarios;
`source_url` en claims; cero transcripciones rastreadas por Git.

- [ ] **Step 2: Solicitar auditoría integral a Claude**

Claude comprueba identidades, cobertura, aritmética, evidencia de claims, sesgos, propiedad intelectual y consistencia entre comparativas y conclusión. Solo escribe en outbox con IDs monotónicos.

- [ ] **Step 3: Resolver hallazgos críticos/altos**

Cada hallazgo se reproduce. Codex corrige o refuta con fuente; el ledger registra `APLICADO`, `DESCARTADO` o `AGENDADO`. Un crítico/alto que afecta la conclusión impide `FASE_0_APROBADA` aunque esté agendado.

- [ ] **Step 4: Obtener aprobación de Camilo**

Presentar un resumen ejecutivo con diez referentes (seis núcleos, cuatro satélites), espacio
diferencial, vertical recomendada y cinco decisiones de mayor impacto. Registrar fecha y texto de
aprobación o ajustes; sin este gate el estado máximo es `FASE_0_LISTA_PARA_DECISION`.

- [ ] **Step 5: Ejecutar cierre técnico**

Run:

```bash
cd /Users/user/proyectos/IA-Sin-Barreras
bash scripts/check_foundation.sh
npm run build
python3 /Users/user/IgoTech/scripts/cierre_check.py --repo /Users/user/proyectos/IA-Sin-Barreras
git diff --check
git status --short
```

En el repo motor:

```bash
cd /Users/user/proyectos/youtube-analyzer
.venv/bin/pytest -q
git diff --check
git status --short
```

Expected: gates verdes y cambios de cierre identificados.

- [ ] **Step 6: Actualizar memoria, agenda y commits selectivos; aplicar gate externo de integración**

```bash
git -C /Users/user/proyectos/IA-Sin-Barreras add \
  docs/auditoria memory/project_estado_real.md memory/session_handover.md
git -C /Users/user/proyectos/IA-Sin-Barreras commit -m "docs: close phase zero research"
```

Este plan no autoriza `merge` ni `push`. Tras `FASE_0_APROBADA`, la integración se decide con
`superpowers:finishing-a-development-branch`: confirmar qué rama contiene el trabajo de cada repo,
repetir sus gates desde la ruta canónica y elegir explícitamente la opción de integración. Antes de
publicar `main` de IA Sin Barreras, confirmar además el efecto de `.github/workflows/deploy.yml`, porque
ese push dispara GitHub Pages. Agenda conserva 3–4 líneas: estado real, decisión, bloqueo y siguiente
paso. La Fase 1 solo empieza después de `FASE_0_APROBADA`.
