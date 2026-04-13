# Desarrollo con IA

Skills y MCPs para escribir, diseñar y desplegar software con Claude Code sin perder días en setup o alucinaciones.

[Volver al README](../README.md)

---

## 1. Context7

Repo: [upstash/context7](https://github.com/upstash/context7)
Tipo: MCP

Trae documentación actualizada de librerías al contexto de Claude. En vez de copiar-pegar docs de la web o confiar en lo que Claude recuerda del cutoff, Context7 consulta en vivo.

### Por qué importa

Los SDKs y frameworks cambian rápido. Next.js cambia de router cada dos años, LangChain rompe APIs cada sprint, los providers de IA tienen métodos nuevos cada mes. Claude sin Context7 te genera código de versiones viejas y te hace perder 30 minutos debuggeando errores fantasma.

### Cuándo usarla

- Trabajas con librerías que cambian rápido (Next.js, LangChain, Vercel AI SDK, SDKs de OpenAI/Anthropic)
- Claude te inventa métodos que no existen o usa sintaxis deprecada
- Proyecto con muchas dependencias: quieres docs fiables sin pelear con cada una

### Cuándo saltártela

- Stack muy estable que ya dominas (Django, Rails maduros)
- Proyectos donde usas siempre las mismas 3 librerías

### Instalación

```bash
claude mcp add context7 -- npx -y @upstash/context7-mcp
```

---

## 2. Task Master AI

Repo: [eyaltoledano/claude-task-master](https://github.com/eyaltoledano/claude-task-master)
Tipo: MCP

Divide proyectos complejos en subtareas ejecutables. Convierte un PRD, una idea o un "quiero construir X" en una estructura de trabajo clara.

### Por qué importa

El mayor fallo de los agentes no es escribir código: es perder el hilo en proyectos grandes. Task Master fuerza una descomposición explícita y mantiene el estado entre sesiones.

### Cuándo usarla

- Proyecto nuevo, hoja en blanco, no sabes por dónde empezar
- Más de 5-6 pasos y quieres que Claude no se olvide de nada
- Paralelizar trabajo (varios agentes tomando tareas independientes)

### Cuándo saltártela

- Tareas de 1-2 horas: sobreingeniería
- Bugs puntuales: ve directo al código

### Instalación

```bash
npm install -g task-master-ai
```

Ver repo para la configuración del MCP en Claude Code.

---

## 3. Playwright MCP

Repo: [executeautomation/mcp-playwright](https://github.com/executeautomation/mcp-playwright)
Tipo: MCP

Control de navegador desde Claude. Abrir páginas, clicar, rellenar formularios, hacer screenshots, extraer datos de SPAs.

### Cuándo usarla

- Tests E2E generados desde una descripción en lenguaje natural
- Automatizaciones de webs sin API (portales antiguos, intranets)
- Scraping de sitios con mucho JS que no ceden a un fetch simple
- Debug visual de flujos de usuario

### Cuándo saltártela

- Si solo necesitas el HTML, Firecrawl es más limpio y rápido
- Trabajos puntuales: curl + parsing manual

### Instalación

```bash
claude mcp add playwright -- npx -y @executeautomation/playwright-mcp-server
```

---

## 4. gstack

Repo: [garrytan/gstack](https://github.com/garrytan/gstack)
Tipo: Repo open-source

Arranque full-stack opinado: Next.js + Postgres + auth + tipado end-to-end en un comando. Las decisiones ya están tomadas para que te centres en el producto.

### Cuándo usarla

- MVPs que quieres en producción esta semana
- Side projects donde cada día perdido en setup es un día menos de iteración
- Cuando no quieres decidir entre 5 ORMs, 3 auth providers y 4 libs de UI

### Cuándo saltártela

- Ya tienes tu boilerplate pulido
- Stack distinto (Python, Go, Rails, Laravel)
- Proyectos grandes donde las decisiones opinadas te estorban

### Instalación

Verificar en el repo original.

---

[Volver al README](../README.md)
