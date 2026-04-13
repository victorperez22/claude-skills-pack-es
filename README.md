<p align="center">
  <img src="banner.svg" alt="Claude Skills Pack ES" width="100%">
</p>

# Claude Skills Pack ES

Selección curada de las mejores skills, MCPs y repos para Claude Code en 2026. En castellano. Con la opinión de alguien que los usa a diario, no recomendaciones teóricas.

---

## Para quién es esta lista

- Emprendedores y solopreneurs que construyen con IA
- Agencias que quieren escalar entregables con Claude Code
- Desarrolladores que quieren dejar de perder tiempo probando skills que no sirven

No es una lista exhaustiva. Es una lista usable. Menos de 20 skills, cada una con cuándo usarla y cuándo saltártela.

---

## Instalación rápida del pack recomendado

Si solo quieres lo esencial instalado y listo para usar:

```bash
curl -fsSL https://raw.githubusercontent.com/victorperez22/claude-skills-pack-es/main/install-pack.sh | bash
```

Te pregunta qué skills quieres de cada categoría. Instala en 2 minutos.

---

## Categorías

- [Desarrollo con IA](#desarrollo-con-ia)
- [Marketing y contenido](#marketing-y-contenido)
- [Investigación](#investigacion)
- [Documentos y productividad](#documentos-y-productividad)
- [Orquestación y automatización](#orquestacion-y-automatizacion)
- [Menciones bonus](#menciones-bonus)

---

## Desarrollo con IA

Ficha completa en [`categorias/desarrollo.md`](categorias/desarrollo.md).

### 1. Context7 — [upstash/context7](https://github.com/upstash/context7)

Tipo: MCP

Trae documentación actualizada de librerías y frameworks directamente al contexto de Claude. Sin copy-paste de docs, sin alucinaciones de APIs que ya cambiaron.

**Cuándo usarla:**

- Cuando trabajas con librerías que cambian rápido (Next.js, LangChain, SDKs nuevos)
- Cuando Claude te inventa métodos que no existen
- Cuando el proyecto mezcla varias dependencias y quieres docs fiables para todas

**Cuándo saltártela:** si trabajas en un stack muy estable que ya conoces al dedillo, no aporta tanto.

```bash
claude mcp add context7 -- npx -y @upstash/context7-mcp
```

### 2. Task Master AI — [eyaltoledano/claude-task-master](https://github.com/eyaltoledano/claude-task-master)

Tipo: MCP

Divide proyectos complejos en subtareas manejables. Convierte un PRD o una idea en una lista estructurada y ejecutable.

**Cuándo usarla:**

- Arrancar un proyecto nuevo y no saber por dónde empezar
- Proyectos con más de 5-6 pasos donde pierdes el hilo
- Cuando necesitas que Claude trabaje en paralelo sin olvidar lo pendiente

**Cuándo saltártela:** para tareas de una o dos horas es sobreingeniería.

```bash
npm install -g task-master-ai
```

### 3. Playwright MCP — [executeautomation/mcp-playwright](https://github.com/executeautomation/mcp-playwright)

Tipo: MCP

Control de navegador desde Claude. Automatiza flujos web, tests E2E, scraping interactivo.

**Cuándo usarla:**

- Tests E2E que quieres generar con IA a partir de una descripción
- Automatizar tareas repetitivas en webs sin API
- Debug visual de flujos de usuario

**Cuándo saltártela:** si solo necesitas leer HTML, Firecrawl es más limpio.

```bash
claude mcp add playwright -- npx -y @executeautomation/playwright-mcp-server
```

### 4. gstack — [garrytan/gstack](https://github.com/garrytan/gstack)

Tipo: Repo open-source

Arranque full-stack opinado en un comando. Next.js, Postgres, auth, tipado end-to-end.

**Cuándo usarla:**

- MVPs que quieres tener en producción esta semana
- Proyectos que agradecen decisiones ya tomadas por ti

**Cuándo saltártela:** si ya tienes tu boilerplate pulido o trabajas con stack distinto (Python, Rails, etc.).

Ver repo para instrucciones exactas (verificar en el repo original).

---

## Marketing y contenido

Ficha completa en [`categorias/marketing.md`](categorias/marketing.md).

### 5. Marketing Claude Code — [victorperez22/marketing-claude-code](https://github.com/victorperez22/marketing-claude-code)

Tipo: Repo open-source

![MIT License](https://img.shields.io/badge/license-MIT-blue) ![Castellano](https://img.shields.io/badge/idioma-castellano-red)

14 skills de marketing orquestadas por 5 agentes paralelos. En castellano. Lo construí para operar el marketing de Vystral y MonetizIA sin depender de herramientas externas fragmentadas.

Cubre: investigación de mercado, ICP, calendarios editoriales, guiones de video, copy para LinkedIn, posts de Instagram, emails, landings, análisis competitivo y auditoría de funnel.

Es el mismo sistema que enseñé en el video anterior. Si este pack te gusta, el repo completo es el siguiente paso lógico.

- Video explicativo: link al video
- Repo: https://github.com/victorperez22/marketing-claude-code

**Cuándo usarla:**

- Eres emprendedor/agencia hispanohablante y no quieres skills traducidas a medias
- Quieres un sistema completo, no 14 skills inconexas
- Necesitas agentes paralelos para acelerar (ej. 5 agentes investigando 5 competidores a la vez)

**Cuándo saltártela:** si solo publicas en inglés o no trabajas marketing como función principal.

```bash
git clone https://github.com/victorperez22/marketing-claude-code ~/.claude/plugins/marketing-claude-code
```

### 6. Claude SEO — [AgriciDaniel/claude-seo](https://github.com/AgriciDaniel/claude-seo)

Tipo: Repo open-source

Auditoría SEO completa desde Claude Code. Revisa on-page, keywords, arquitectura, Core Web Vitals, oportunidades.

**Cuándo usarla:**

- Antes de lanzar una landing o web nueva
- Para auditar sitios de clientes sin pagar herramientas caras
- Cuando quieres un diagnóstico sistemático en vez de opiniones sueltas

**Cuándo saltártela:** si ya tienes Ahrefs/Semrush con su propia suite integrada.

Ver repo para instalación (verificar en el repo original).

### 7. Brand Guidelines — [anthropics/skills](https://github.com/anthropics/skills/tree/main/brand-guidelines)

Tipo: Skill oficial

Skill oficial de Anthropic para mantener consistencia visual y de voz de marca en los outputs.

**Cuándo usarla:**

- Generas assets para varias marcas y no quieres mezclar tonos
- Trabajas con equipo y necesitas que todos produzcan en el mismo registro

**Cuándo saltártela:** proyectos personales sin guía de marca formal.

Instalación vía Skill Creator o clonando del monorepo oficial.

### 8. Remotion — [remotion-dev/remotion](https://github.com/remotion-dev/remotion)

Tipo: Herramienta completa

Video programático en React. Claude puede generar composiciones, animaciones y renderizar videos desde código.

**Cuándo usarla:**

- Videos personalizados a escala (uno por lead, por cliente, por producto)
- Shorts/reels a volumen con mismo template y datos cambiantes
- Dashboards animados para reportes automáticos

**Cuándo saltártela:** para 1-2 videos sueltos, CapCut o Descript son más rápidos.

```bash
npx create-video@latest
```

---

## Investigación

Ficha completa en [`categorias/investigacion.md`](categorias/investigacion.md).

### 9. autoresearch — [karpathy/autoresearch](https://github.com/karpathy/autoresearch)

Tipo: Repo open-source

El sistema de investigación profunda de Karpathy. Multi-paso, con verificación cruzada y síntesis. No es una búsqueda, es un mini-analista.

**Cuándo usarla:**

- Informes de mercado, análisis competitivo, due diligence ligera
- Cuando necesitas algo mejor que "Tavily + resumen"
- Para preparar reuniones importantes con un brief sólido

**Cuándo saltártela:** preguntas simples que se responden con una búsqueda.

Ver repo para setup (verificar en el repo original).

### 10. Tavily MCP — [tavily-ai/tavily-mcp](https://github.com/tavily-ai/tavily-mcp)

Tipo: MCP

Búsqueda web optimizada para agentes. Más limpia que raspar Google, más fiable que Bing API.

**Cuándo usarla:**

- Investigación en tiempo real dentro de cualquier skill
- Base de casi cualquier workflow de research

**Cuándo saltártela:** si ya usas Perplexity API u otra capa de búsqueda.

```bash
claude mcp add tavily -- npx -y tavily-mcp
```

Requiere API key de Tavily.

### 11. Firecrawl — [mendableai/firecrawl](https://github.com/mendableai/firecrawl)

Tipo: Herramienta completa + MCP

Scraping escalable. Convierte webs completas en markdown limpio, maneja JS, sitemaps, crawls profundos.

**Cuándo usarla:**

- Investigación competitiva (scrapear toda la web de un competidor)
- Alimentar RAGs o bases de conocimiento
- Auditorías técnicas de contenido

**Cuándo saltártela:** para una sola URL casual, el fetch nativo de Claude vale.

```bash
claude mcp add firecrawl -- npx -y firecrawl-mcp
```

---

## Documentos y productividad

Ficha completa en [`categorias/documentos.md`](categorias/documentos.md).

### 12. PDF + XLSX + PPTX (bundle oficial Anthropic) — [anthropics/skills](https://github.com/anthropics/skills)

Tipo: Skills oficiales

Bundle de 3 skills oficiales de Anthropic para generación y edición de documentos profesionales:

- **PDF:** reportes, contratos, propuestas
- **XLSX:** hojas de cálculo con fórmulas, tablas dinámicas, dashboards
- **PPTX:** presentaciones completas con layouts, imágenes, notas del presentador

Los trato como un solo bloque porque se complementan y están mantenidos por el mismo equipo.

**Cuándo usarlas:**

- Cualquier entregable "formal" para cliente o inversor
- Plantillas reutilizables que Claude rellena con datos
- Reportes automáticos (ej. financials mensuales)

**Cuándo saltártelas:** si tu salida normal es Google Docs/Sheets, usa `gws` CLI y olvida los archivos.

Clonar el monorepo o instalar por Skill Creator. Ver [anthropics/skills](https://github.com/anthropics/skills).

### 13. Doc co-authoring — [anthropics/skills/doc-coauthoring](https://github.com/anthropics/skills)

Tipo: Skill oficial

Edición colaborativa de documentos largos. Mantiene estructura, estilo y coherencia en textos de 10K+ palabras.

**Cuándo usarla:**

- Libros, whitepapers, documentación técnica extensa
- Propuestas largas que pasan por varias revisiones
- Cuando la ventana de contexto no llega y necesitas un sistema que trocee bien

**Cuándo saltártela:** documentos cortos, mejor ir directo.

### 14. Obsidian Skills — [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills)

Tipo: Repo open-source

Integración entre Claude Code y tu vault de Obsidian. Lee, escribe y reorganiza notas manteniendo el grafo.

**Cuándo usarla:**

- Tu "segundo cerebro" vive en Obsidian y quieres agente que lo opere
- Procesar notas de reunión y enlazarlas con el resto del vault
- Auditorías del vault: detectar notas huérfanas, duplicados, tags inconsistentes

**Cuándo saltártela:** si no usas Obsidian. (Para Notion hay MCPs mejores).

Ver repo para instalación (verificar en el repo original).

---

## Orquestación y automatización

Ficha completa en [`categorias/orquestacion.md`](categorias/orquestacion.md).

### 15. Superpowers — [obra/superpowers](https://github.com/obra/superpowers)

Tipo: Repo open-source

Paquete multi-agente pensado para tareas complejas que requieren varios especialistas trabajando a la vez.

**Cuándo usarla:**

- Investigación + redacción + revisión en paralelo
- Cuando un solo agente se queda corto en alcance
- Flujos donde quieres "roles" (planner, executor, reviewer)

**Cuándo saltártela:** tareas lineales de una sola responsabilidad.

Ver repo para setup (verificar en el repo original).

### 16. claude-squad — [smtg-ai/claude-squad](https://github.com/smtg-ai/claude-squad)

Tipo: Repo open-source

Corre múltiples instancias de Claude Code en paralelo, cada una en su worktree, con UI para supervisar.

**Cuándo usarla:**

- Proyectos grandes donde divides features en ramas paralelas
- Experimentos A/B: dos agentes resuelven el mismo problema con estrategias distintas
- Evitar bloqueos cuando una tarea larga corre y quieres seguir trabajando

**Cuándo saltártela:** si no tienes hardware para correr varios agentes o la tarea es lineal.

```bash
brew install claude-squad
```

(verificar en el repo original)

### 17. n8n — [n8n-io/n8n](https://github.com/n8n-io/n8n)

Tipo: Herramienta completa

Automatización clásica con nodos visuales. Ya tiene nodos nativos de Claude y se integra perfectamente con outputs de agentes.

**Cuándo usarla:**

- Automatizaciones de producción que deben correr 24/7 sin tu laptop abierta
- Integraciones con CRMs, WhatsApp, APIs externas
- Cuando Claude Code diseña el flujo y n8n lo ejecuta en bucle

**Cuándo saltártela:** automatizaciones triviales de un paso (Zapier basta).

Self-host en VPS (Hostinger, Hetzner) o n8n Cloud.

---

## Menciones bonus

### Skill Creator — [anthropics/skills/skill-creator](https://github.com/anthropics/skills)

Para crear tus propias skills sin pelearte con el frontmatter. Oficial, mantenida, imprescindible cuando empiezas a construir las tuyas.

### promptfoo — [promptfoo/promptfoo](https://github.com/promptfoo/promptfoo)

Testing sistemático de prompts. Compara modelos, versiones, estrategias. Si tus skills van a producción, esto no es opcional.

### Awesome Claude Skills — [travisvn/awesome-claude-skills](https://github.com/travisvn/awesome-claude-skills)

Lista exhaustiva de la comunidad. Cuando quieras explorar más allá de este pack curado.

### Skill Creator dentro del propio Claude Code

La skill `skill-creator` que viene con Claude Code. La uso a diario para crear, auditar y mejorar las skills del Business OS. Empieza por aquí antes de buscar alternativas.

---

## Cómo elegir qué instalar

Tres perfiles, tres combos. Elige el tuyo y dejas el resto para después.

### Perfil Dev

Construyes software, MVPs, integraciones para clientes.

- Context7
- Task Master AI
- Playwright MCP
- gstack
- claude-squad
- Skill Creator

### Perfil Marketer

Produces contenido, campañas, copy, SEO para ti o para clientes.

- Marketing Claude Code (el pack completo)
- Claude SEO
- Brand Guidelines
- Remotion
- Firecrawl
- Tavily MCP

### Perfil Investigador

Análisis, informes, due diligence, research profundo.

- autoresearch (Karpathy)
- Tavily MCP
- Firecrawl
- Doc co-authoring
- Obsidian Skills
- PDF + XLSX + PPTX

---

## Créditos

- A la comunidad de Anthropic y al equipo de Claude Code por mantener el monorepo oficial de skills.
- Al canal Dubibubii por el video "The Only Claude Skills You Need in 2026" que fue el punto de partida para revisar y curar esta lista.
- A los autores de cada repo linkado. Todos los créditos son de ellos.

---

## Contribuir

PRs bienvenidas. Criterios para añadir una skill:

1. La has usado en producción más de 2 semanas.
2. Explicas cuándo usarla y cuándo saltártela (honesto, no marketing).
3. Está mantenida (último commit en los últimos 6 meses).
4. No duplica algo que ya está en la lista.

Abre un issue primero si no tienes claro si encaja.

---

## Licencia

MIT. Usa, copia, traduce, remixa. Si te sirve, dilo públicamente — así más gente hispana llega a Claude Code.
