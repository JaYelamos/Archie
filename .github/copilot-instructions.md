# GitHub Copilot Instructions — Arquitectura Multi-Agente Archie

Este proyecto centraliza la **base de conocimiento y requisitos del proyecto en `docs/`** y utiliza seis agentes personalizados en `.github/agents/` coordinados por **Archie**:

1. `@archie` (`archie.agent.md` — Modelo Ligero `GPT-4.1 mini`): Orquestador central eficiente que lee `docs/`, clasifica complejidad, selecciona las Skills afirmativas de `skills/*/SKILL.md`, coordina las transiciones (invocando a `@impro` tras cada subagente) y ejecuta las acciones finales.
2. `@terri` (`terri.agent.md` — `Claude Sonnet 4.5` para diseño IaC; `GPT-4.1 mini` opcional en parches simples): Generador de código Terraform para Azure y AWS siguiendo Zero Trust, Least Privilege, seguridad en redes/subredes, seguridad en elementos de red y optimización.
3. `@cibie` (`cibie.agent.md` — `o4-mini`): Analista de seguridad y validación estática IaC con razonamiento profundo optimizado en coste.
4. `@revie` (`revie.agent.md` — `Gemini 2.5 Flash`, **modelo ligero y distinto al de Cibie**): Revisor independiente de cumplimiento procedimental y de Skills afirmativas.
5. `@impro` (`impro.agent.md` — `GPT-4.1 mini`): Especialista ligero en mejora continua que realiza triaje tras cada tarea de un subagente y optimiza su `.md` o Skills solo cuando evita errores o mejora el rendimiento.
6. `@codie` (`codie.agent.md` — `Claude Sonnet 4.5` o `GPT-4.1 mini` en parches simples): Especialista en revisar cambios de código general, aplicar ediciones quirúrgicas y ejecutar linters, builds y suites de pruebas.
