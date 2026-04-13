# Investigación

Skills y MCPs para research serio: informes de mercado, análisis competitivo, due diligence, scraping a escala.

[Volver al README](../README.md)

---

## 9. autoresearch (Karpathy)

Repo: [karpathy/autoresearch](https://github.com/karpathy/autoresearch)
Tipo: Repo open-source

El sistema de investigación profunda de Andrej Karpathy. No es una búsqueda: es un mini-analista que planifica, busca, verifica fuentes y sintetiza.

### Por qué importa

La mayoría de "deep research" de la industria es un wrapper sobre una API de búsqueda + un resumen. autoresearch hace multi-paso real: divide la pregunta en sub-preguntas, investiga cada una, cruza fuentes y devuelve un informe con evidencia.

### Cuándo usarla

- Informes de mercado para decisiones importantes
- Análisis competitivo con 5-10 players
- Due diligence ligera antes de una inversión o partnership
- Preparar reuniones donde el brief tiene que estar sólido

### Cuándo saltártela

- Preguntas simples que se responden con una búsqueda (ahí basta Tavily)
- Temas donde ya tienes dominio y solo buscas un dato puntual

### Instalación

Verificar en el repo original.

---

## 10. Tavily MCP

Repo: [tavily-ai/tavily-mcp](https://github.com/tavily-ai/tavily-mcp)
Tipo: MCP

Búsqueda web optimizada para agentes. Resultados limpios, filtrados por relevancia, con snippets útiles.

### Por qué importa

Raspar Google da mierda. Bing API es cara y da poco. Tavily fue diseñado para que un agente lo consuma, no para que un humano haga clic.

### Cuándo usarla

- Research en tiempo real dentro de cualquier skill
- Base de casi cualquier workflow donde Claude necesita info actualizada
- Verificar hechos, obtener cotizaciones, noticias recientes

### Cuándo saltártela

- Ya usas Perplexity API u otra capa de búsqueda con sus ventajas
- Investigación que requiere acceder al HTML completo (ahí va Firecrawl)

### Instalación

```bash
claude mcp add tavily -- npx -y tavily-mcp
```

Requiere API key de Tavily (tienen plan gratis razonable).

---

## 11. Firecrawl

Repo: [mendableai/firecrawl](https://github.com/mendableai/firecrawl)
Tipo: Herramienta completa + MCP

Scraping a escala. Convierte webs en markdown limpio. Maneja JS, sitemaps, crawls multi-nivel, rate limiting.

### Cuándo usarla

- Investigación competitiva: scrapear la web completa de un competidor
- Alimentar RAGs, bases de conocimiento, embeddings
- Auditorías técnicas de contenido (detectar páginas sin H1, duplicados, etc.)
- Monitorizar cambios en sitios clave

### Cuándo saltártela

- Una URL casual: el fetch nativo de Claude vale
- Scraping pesado recurrente: considera una solución dedicada en servidor

### Instalación

```bash
claude mcp add firecrawl -- npx -y firecrawl-mcp
```

---

[Volver al README](../README.md)
