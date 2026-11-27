# GitHub Copilot Instructions — Arquitectura Multi-Agente Archie

Este proyecto centraliza la **base de conocimiento y requisitos del proyecto en `docs/`** y utiliza cinco agentes personalizados en `.github/agents/` coordinados por **Archie**:

1. `@archie` (`archie.agent.md` — Modelo Medio `GPT-4.1`): Orquestador central que lee `docs/`, planifica, selecciona las Skills afirmativas de `skills/*/SKILL.md`, coordina las transiciones (invocando a `@impro` tras cada subagente) y ejecuta las acciones finales.
2. `@terri` (`terri.agent.md` — `Claude Sonnet 4.5`): Generador de código Terraform para Azure y AWS siguiendo Zero Trust, Least Privilege, seguridad en redes/subredes, seguridad en elementos de red y optimización.
3. `@cibie` (`cibie.agent.md` — `o3`): Analista de seguridad y validación estática IaC.
4. `@revie` (`revie.agent.md` — `Gemini 2.5 Pro`, **modelo distinto al de Cibie**): Revisor independiente de cumplimiento procedimental y de Skills afirmativas.
5. `@impro` (`impro.agent.md` — `GPT-4.1`): Especialista en mejora continua que revisa tras cada tarea de un subagente si conviene optimizar su `.md` o las Skills empleadas para evitar errores y mejorar el rendimiento.
