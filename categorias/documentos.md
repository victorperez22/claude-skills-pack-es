# Documentos y productividad

Skills para generar y editar documentos profesionales (PDF, Excel, PowerPoint, textos largos, notas).

[Volver al README](../README.md)

---

## 12. PDF + XLSX + PPTX (bundle oficial Anthropic)

Repo: [anthropics/skills](https://github.com/anthropics/skills)
Tipo: Skills oficiales

Bundle de 3 skills oficiales de Anthropic. Los trato como un solo bloque porque se complementan y vienen del mismo equipo.

### PDF

Generación y edición de PDFs profesionales: reportes, contratos, propuestas, facturas.

**Casos reales:** propuestas comerciales de Vystral, contratos de colaborador, one-pagers de proyecto.

### XLSX

Hojas de cálculo con fórmulas, formato, tablas dinámicas, gráficos. Claude entiende la estructura, no solo rellena celdas.

**Casos reales:** P&L mensual, pipelines comerciales, dashboards de KPIs.

### PPTX

Presentaciones completas: layouts, imágenes, notas del presentador, transiciones.

**Casos reales:** decks para clientes, presentaciones para video YouTube, pitches.

### Cuándo usarlas

- Entregables formales para cliente o inversor
- Plantillas reutilizables que Claude rellena con datos
- Reportes automáticos recurrentes (financials mensuales, informes de proyecto)

### Cuándo saltártelas

- Si tu salida habitual es Google Docs/Sheets/Slides, usa `gws` CLI y olvida los archivos binarios
- Documentos ultra-simples donde markdown basta

### Instalación

Clonar el monorepo oficial o instalar por Skill Creator. Ver [anthropics/skills](https://github.com/anthropics/skills).

---

## 13. Doc co-authoring

Repo: [anthropics/skills/doc-coauthoring](https://github.com/anthropics/skills)
Tipo: Skill oficial

Edición colaborativa de documentos largos. Gestiona estructura, estilo y coherencia en textos que no caben en una sola ventana de contexto.

### Cuándo usarla

- Libros, whitepapers, documentación técnica extensa (10K+ palabras)
- Propuestas largas con muchas revisiones
- Manuales, SOPs extensos, libros blancos
- Cuando la ventana de contexto no llega y necesitas un sistema que trocee bien el documento

### Cuándo saltártela

- Documentos cortos: ve directo, no añade valor
- Edición puntual de párrafos sueltos

---

## 14. Obsidian Skills

Repo: [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills)
Tipo: Repo open-source

Integración entre Claude Code y tu vault de Obsidian. Lee, escribe y reorganiza notas manteniendo los enlaces y el grafo.

### Cuándo usarla

- Tu "segundo cerebro" vive en Obsidian y quieres un agente que lo opere
- Procesar notas de reunión y enlazarlas con el resto del vault
- Auditorías del vault: notas huérfanas, duplicados, tags inconsistentes
- Consolidar notas dispersas en documentos canónicos

### Cuándo saltártela

- No usas Obsidian
- Tu conocimiento está en Notion (hay MCPs específicos mejores)
- Vault pequeño donde la gestión manual es rápida

### Instalación

Verificar en el repo original.

---

[Volver al README](../README.md)
