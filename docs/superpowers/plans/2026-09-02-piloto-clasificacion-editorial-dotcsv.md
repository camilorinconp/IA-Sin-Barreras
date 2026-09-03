# Piloto Dot CSV de clasificación editorial — Plan de implementación

> **Para agentes de implementación:** ejecutar secuencialmente; durante el modo ahorro vigente hasta el 2026-09-09 usar Spark sólo para la unidad acotada asignada. No usar Terra ni Sol sin autorización explícita de Camilo.

**Objetivo:** Hacer reproducible el piloto Dot CSV mediante clasificación determinista con evidencia, selección editorial diversa y metadatos de procedencia en la muestra.

**Arquitectura:** `youtube-analyzer` obtiene reglas únicamente de `VideoRecord` (estado de emisión, título, descripción y URL) y escribe el sobre definido por el contrato de Fase 0. El selector consume únicamente las seis etiquetas editoriales de diversidad y `sample` incorpora la procedencia del inventario. No hay LLM ni red.

**Tecnología:** Python 3, `pytest`, entorno aislado `/Users/user/proyectos/youtube-analyzer/.venv`.

**Spec:** `docs/fase-0/05-contrato-clasificacion-editorial.md`

## Restricciones globales

- Sólo `serie`, `directo`, `entrevista`, `podcast`, `short` y `conversion` alimentan el estrato editorial; `largo` es descriptivo.
- La duración aislada nunca asigna `short` ni `largo`.
- Cada etiqueta conserva evidencia literal y URL; no se llama red, LLM ni secretos.
- La muestra persiste `as_of`, SHA-256 de `inventario.json` y commit del motor.
- No se tocan los otros nueve referentes hasta aprobar el piloto Dot CSV.

---

### Task 1: Clasificador determinista y sobre trazable

**Files:**

- Create: `/Users/user/proyectos/youtube-analyzer/editorial_classifier.py`
- Create: `/Users/user/proyectos/youtube-analyzer/tests/test_editorial_classifier.py`

**Interfaces:**

- Consumes: `ChannelInventory`, `reference_id`, hash/captura de inventario, commit y fecha de clasificación.
- Produces: `classify_inventory(...) -> dict[str, object]`, con sobre y lista `videos` del contrato.

- [ ] **Step 1: Write failing tests**

```python
def test_short_requires_explicit_signal_not_duration():
    output = classify_inventory(inventory([video("one", title="Resumen", description=None, duration_seconds=45)]), "es-dotcsv", "sha", "commit", "2026-09-02T00:00:00Z")
    assert output["videos"][0]["labels"] == []
    assert output["videos"][0]["ambiguity"]["status"] == "ambiguous"

def test_conversion_requires_a_verifiable_call_to_action():
    output = classify_inventory(inventory([video("course", title="Curso", description="Inscríbete aquí: https://example.test/curso")]), "es-dotcsv", "sha", "commit", "2026-09-02T00:00:00Z")
    assert output["videos"][0]["labels"] == ["conversion"]
```

- [ ] **Step 2: Confirm failure**

Run: `cd /Users/user/proyectos/youtube-analyzer && .venv/bin/pytest tests/test_editorial_classifier.py -q`

Expected: FAIL because module is absent.

- [ ] **Step 3: Implement pure rules**

Create immutable allowed-label constants and pure classifiers. `directo` uses emission state or literal signal; `short`, `entrevista`, `podcast`, `serie` and `conversion` require literal title/description/URL evidence; `largo` requires explicit format signal. Every assignment writes label, URL, literal quote, evidence type and date. No match records an explicit ambiguity.

- [ ] **Step 4: Verify focused suite**

Run: `cd /Users/user/proyectos/youtube-analyzer && .venv/bin/pytest tests/test_editorial_classifier.py -q`

Expected: PASS.

- [ ] **Step 5: Commit**

```bash
cd /Users/user/proyectos/youtube-analyzer
git add editorial_classifier.py tests/test_editorial_classifier.py
git commit -m "feat: add deterministic editorial classifier"
```

### Task 2: Command `classify` and validated label reader

**Files:**

- Modify: `/Users/user/proyectos/youtube-analyzer/phase0_cli.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/tests/test_phase0_cli.py`

**Interfaces:**

- Consumes: `phase0_cli.py classify --project-root --reference-id --engine-commit --classified-at` and local `inventario.json`.
- Produces: atomic `clasificacion-editorial.json`; `_editorial_labels()` reads only the six diversity labels while preserving legacy test input.

- [ ] **Step 1: Write failing CLI test**

```python
def test_classify_writes_traced_contract(tmp_path):
    write_inventory(tmp_path, "es-dotcsv", [video_payload("episode", title="Podcast: IA", description="")])
    assert main(["classify", "--project-root", str(tmp_path), "--reference-id", "es-dotcsv", "--engine-commit", "7a18849", "--classified-at", "2026-09-02T00:00:00Z"]) == 0
    output = json.loads((tmp_path / "docs/fase-0/referentes/es-dotcsv/clasificacion-editorial.json").read_text())
    assert output["source_inventory"]["inventory_sha256"]
    assert output["classifier"]["engine_commit"] == "7a18849"
```

- [ ] **Step 2: Confirm failure**

Run: `cd /Users/user/proyectos/youtube-analyzer && .venv/bin/pytest tests/test_phase0_cli.py::test_classify_writes_traced_contract -q`

Expected: FAIL because `classify` does not exist.

- [ ] **Step 3: Implement local command**

Add `classify`, calculate SHA-256 over the local inventory bytes, call `classify_inventory` and use `_atomic_write_json`. Validate new envelopes and filter `largo` from selector input. Preserve legacy mapping support for existing comments tests.

- [ ] **Step 4: Verify CLI suite**

Run: `cd /Users/user/proyectos/youtube-analyzer && .venv/bin/pytest tests/test_phase0_cli.py -q`

Expected: PASS.

- [ ] **Step 5: Commit**

```bash
cd /Users/user/proyectos/youtube-analyzer
git add phase0_cli.py tests/test_phase0_cli.py
git commit -m "feat: write traced editorial classifications"
```

### Task 3: Editorial diversity and sample provenance

**Files:**

- Modify: `/Users/user/proyectos/youtube-analyzer/sample_selector.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/phase0_cli.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/tests/test_sample_selector.py`
- Modify: `/Users/user/proyectos/youtube-analyzer/tests/test_phase0_cli.py`

**Interfaces:**

- Consumes: six-label mapping and classification provenance.
- Produces: up to six IDs covering distinct editorial labels before performance tie-breakers; `sample.json` records `as_of`, inventory hash and engine commit.

- [ ] **Step 1: Write failing diversity test**

```python
def test_editorial_selection_prioritizes_label_diversity_before_label_count():
    result = select_sample(fifty_video_inventory(), AS_OF, editorial_labels={
        "editorial-a": {"serie", "podcast", "conversion"},
        "editorial-b": {"short"}, "editorial-c": {"entrevista"}, "editorial-d": {"directo"},
    })
    editorial_ids = [entry.video_id for entry in result if "editorial" in entry.strata]
    assert editorial_ids[:4] == ["editorial-a", "editorial-b", "editorial-c", "editorial-d"]
```

- [ ] **Step 2: Confirm failure**

Run: `cd /Users/user/proyectos/youtube-analyzer && .venv/bin/pytest tests/test_sample_selector.py::test_editorial_selection_prioritizes_label_diversity_before_label_count -q`

Expected: FAIL with current count-first ordering.

- [ ] **Step 3: Implement diversity and provenance**

Select one candidate per fixed label order `serie, directo, entrevista, podcast, short, conversion`, tie-break by views descending then `video_id`; fill remaining editorial slots by the same deterministic order. Add `as_of`, SHA-256 and engine commit to `sample.json`; missing classification yields explicit null provenance and candidate status.

- [ ] **Step 4: Verify all tests**

Run: `cd /Users/user/proyectos/youtube-analyzer && .venv/bin/pytest -q`

Expected: PASS with more than 116 tests.

- [ ] **Step 5: Commit**

```bash
cd /Users/user/proyectos/youtube-analyzer
git add sample_selector.py phase0_cli.py tests/test_sample_selector.py tests/test_phase0_cli.py
git commit -m "feat: diversify editorial samples with provenance"
```

### Task 4: Local Dot CSV pilot and audit handoff

**Files:**

- Generate: `docs/fase-0/referentes/es-dotcsv/clasificacion-editorial.json`
- Regenerate: `docs/fase-0/referentes/es-dotcsv/sample.json`
- Modify: `docs/fase-0/evidencias/manifest.json`

**Interfaces:**

- Consumes: Dot CSV inventory captured at `2026-09-02T20:28:51Z` and the Tasks 1–3 engine.
- Produces: auditable pilot; no other reference is changed.

- [ ] **Step 1: Classify locally**

```bash
cd /Users/user/proyectos/youtube-analyzer
.venv/bin/python phase0_cli.py classify   --project-root /Users/user/proyectos/IA-Sin-Barreras/.worktrees/fase-0-investigacion   --reference-id es-dotcsv --engine-commit "$(git rev-parse --short HEAD)"   --classified-at "2026-09-02T00:00:00Z"
```

- [ ] **Step 2: Validate contract**

Verify 231 unique IDs, allowed labels only, evidence for every label, and that `S34mHkQ8yoI` never enters the sample.

- [ ] **Step 3: Regenerate core sample**

```bash
cd /Users/user/proyectos/youtube-analyzer
.venv/bin/python phase0_cli.py sample   --project-root /Users/user/proyectos/IA-Sin-Barreras/.worktrees/fase-0-investigacion   --reference-id es-dotcsv --as-of 2026-09-02 --target-size 30 --tier core
```

Expected: 25–35 unique eligible IDs, level `core`, and complete provenance.

- [ ] **Step 4: Update manifest and request Claude audit**

Record SHA-256, date, commands and counts. Open the object as `EN_AUDITORIA`; Claude writes only its independent blind audit to `docs/auditoria/CLAUDE-OUTBOX.md`.

- [ ] **Step 5: Commit pilot artifacts**

```bash
cd /Users/user/proyectos/IA-Sin-Barreras/.worktrees/fase-0-investigacion
git add docs/fase-0/referentes/es-dotcsv docs/fase-0/evidencias/manifest.json
git commit -m "research: pilot Dot CSV editorial classification"
```

## Plan self-review

- Coverage: deterministic rules, evidence, ambiguity, diversity, provenance, pilot and audit gate all map to the approved contract.
- Scope: excludes the other nine channels, network capture, comments and deep analysis.
- Interfaces: classifier writes the envelope, CLI validates it, selector receives only six diversity labels.

