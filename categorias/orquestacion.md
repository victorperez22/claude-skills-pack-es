# Orquestación y automatización

Skills y herramientas para que varios agentes trabajen en paralelo, y para que tus automatizaciones corran 24/7 sin supervisión.

[Volver al README](../README.md)

---

## 15. Superpowers

Repo: [obra/superpowers](https://github.com/obra/superpowers)
Tipo: Repo open-source

Paquete multi-agente. Permite definir "roles" (planner, executor, reviewer, critic) que colaboran en tareas complejas.

### Cuándo usarla

- Flujos donde un solo agente se queda corto en alcance
- Research + redacción + revisión en paralelo
- Tareas donde el critic (un segundo agente que revisa) aporta calidad
- Proyectos largos con fases claras

### Cuándo saltártela

- Tareas lineales de una sola responsabilidad
- Curva de aprendizaje de multi-agente no compensa para el caso

### Instalación

Verificar en el repo original.

---

## 16. claude-squad

Repo: [smtg-ai/claude-squad](https://github.com/smtg-ai/claude-squad)
Tipo: Repo open-source

Corre varias instancias de Claude Code en paralelo, cada una en su worktree de git, con una UI de terminal para supervisar y cambiar entre ellas.

### Por qué importa

El mayor cuello de botella de Claude Code no es la velocidad del modelo: es que una tarea larga te bloquea. Con claude-squad arrancas otra instancia en otra rama y sigues avanzando.

### Cuándo usarla

- Proyectos grandes con features paralelas en ramas distintas
- Experimentos A/B: dos agentes resolviendo el mismo problema con estrategias distintas
- Evitar quedarte mirando el terminal mientras una tarea larga corre

### Cuándo saltártela

- Hardware limitado (cada instancia consume memoria y API calls)
- Trabajo lineal donde las tareas dependen unas de otras

### Instalación

```bash
brew install claude-squad
```

(verificar en el repo original)

---

## 17. n8n

Repo: [n8n-io/n8n](https://github.com/n8n-io/n8n)
Tipo: Herramienta completa

Automatización clásica con nodos visuales. Ya tiene nodos nativos de Claude/Anthropic y se integra con CRMs, WhatsApp, APIs, bases de datos.

### Por qué va en esta lista

Claude Code es brutal para diseñar automatizaciones. n8n es brutal para ejecutarlas 24/7. La combinación es: Claude Code diseña el flujo + n8n lo corre en bucle sin tu laptop abierta.

En Vystral lo usamos como motor de todo el stack (agentes WhatsApp, AI setters, seguimientos, integraciones con CRM).

### Cuándo usarla

- Automatizaciones de producción que deben correr 24/7
- Integraciones con CRMs (GHL, HubSpot, Pipedrive), WhatsApp Business API, webhooks
- Flujos que orquestan varias APIs y necesitan retries, logging, error handling
- Cuando quieres visualizar el flujo (útil para documentar o entregar a cliente)

### Cuándo saltártela

- Automatizaciones triviales de un paso (Zapier o cron + script basta)
- No tienes donde self-hostear y no quieres pagar n8n Cloud

### Instalación

Self-host en VPS (Hostinger, Hetzner, Contabo) vía Docker, o n8n Cloud. Ver documentación oficial.

---

[Volver al README](../README.md)
