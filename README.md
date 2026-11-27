# Archie — Arquitectura Multi-Agente para IaC (Terraform en Azure & AWS)

Configuración multi-agente optimizada en costes con orquestador central (**Archie**) y cuatro subagentes especializados (**Terri**, **Cibie**, **Revie** e **Impro**), preparada de forma nativa para **Antigravity IDE / Antigravity 2.0** y lista para exportar a **OpenCode**, **Claude Code**, **Cursor**, **VS Code (GitHub Copilot)**, **Roo Code / Cline** y **OpenAI Codex**.

## Topología de Agentes, Separación de Modelos y Optimización de Costes

```mermaid
flowchart LR
    U["Usuario"] --> A["Archie (Orquestador Central)\nModelo Ligero (Flash / GPT-4.1 mini)"]
    A -->|"1. Diseño IaC (pro) o Parche (flash)"| T["Terri (Generadora IaC)\nAzure & AWS + Zero Trust + FinOps"]
    T -->|"Módulos .tf + Matriz R-*"| A
    A <-->|"Triaje ultraligero (flash_lite / haiku / mini)"| I["Impro (Mejora Continua)\nOptimiza Agentes (.md) y Skills"]
    A -->|"2. Análisis Estático y Seguridad"| C["Cibie (Analista IaC)\nModelo Grupo A (pro / sonnet / o4-mini)"]
    C -->|"APROBADO_IA_ANALISIS"| A
    A -->|"3. Checklist Procedimental"| R["Revie (Auditora Independiente)\nModelo Ligero Grupo B != Cibie (flash / haiku / mini)"]
    R -->|"APROBADO_PROCEDIMIENTO"| A
    A -->|"4. Ejecución y Entrega"| U
```

| Agente | Especificación Base | Responsabilidad | Política de Modelo Optimizada (Coste / Complejidad) |
| :--- | :--- | :--- | :--- |
| **Archie** | [`agents/archie.md`](./agents/archie.md) | Clasifica dificultad, lee índices de `docs/`, delega sin volcar `.tf` pesados en su contexto y ejecuta acciones finales. | **Ligero**: `Gemini Flash` (Antigravity / OpenCode) / `haiku` o `sonnet` (Claude) / `GPT-4.1 mini` (Copilot / Codex) |
| **Terri** | [`agents/terri.md`](./agents/terri.md) | Generación de Terraform para **Azure** y **AWS** con Zero Trust, Least Privilege, redes segmentadas y FinOps. | **Dinámico**: `pro` / `sonnet` / `gpt-4.1` en arquitecturas nuevas; `flash` / `haiku` / `gpt-4.1-mini` (`terri-lite`) en parches menores |
| **Cibie** | [`agents/cibie.md`](./agents/cibie.md) | Análisis estático y de seguridad IaC (`terraform validate`, `tflint`, `trivy`, `checkov` e inspección HCL). | **Grupo A (Analítico)**: `pro` (Antigravity) / `sonnet` (Claude) / `o4-mini` (OpenCode / Copilot / Codex) |
| **Revie** | [`agents/revie.md`](./agents/revie.md) | Checklist independiente de procedimientos, evidencias `R-XX` y alineación con `docs/`. | **Grupo B Ligero (`!= Cibie`)**: `flash` o `flash_lite` (Antigravity) / `haiku` (Claude) / `Gemini 2.5 Flash` (OpenCode / Copilot) / `gpt-4.1-mini` (Codex) |
| **Impro** | [`agents/impro.md`](./agents/impro.md) | Triaje post-tarea tras cada subagente; edita `.md` o `SKILL.md` solo si evita errores o mejora el rendimiento. | **Ultraligero**: `flash_lite` (Antigravity) / `gemini-2.5-flash` (OpenCode) / `haiku` (Claude) / `GPT-4.1 mini` (Copilot / Codex) |

## Estructura del Proyecto

```text
Archie/
├── AGENTS.md                                       # Orquestación raíz universal (Antigravity, OpenCode, Codex, Cursor...)
├── CLAUDE.md                                       # Configuración del orquestador Archie en Claude Code
├── opencode.json                                   # Configuración del orquestador OpenCode (default_agent: archie)
├── .roomodes                                       # Modos personalizados para Roo Code / Cline
├── docs/                                           # Base de conocimiento y requisitos del proyecto (leída por los agentes)
│   └── README.md
├── agents/                                         # Definiciones canónicas (.md) de los 5 agentes
│   ├── archie.md
│   ├── terri.md
│   ├── cibie.md
│   ├── revie.md
│   └── impro.md
├── skills/                                         # Skills con reglas 100% afirmativas de implementación
│   ├── README.md
│   ├── _template/SKILL.md                          # Plantilla lista para copiar y crear nuevas Skills
│   ├── zero-trust-least-privilege/SKILL.md
│   ├── network-subnet-security/SKILL.md
│   ├── network-elements-hardening/SKILL.md
│   ├── cloud-resource-optimization/SKILL.md
│   ├── iac-static-security-analysis/SKILL.md
│   ├── execution-procedure-audit/SKILL.md
│   └── agent-skill-continuous-improvement/SKILL.md
├── .agents/                                        # Configuración nativa de Antigravity IDE / Antigravity 2.0
│   ├── skills.json                                 # Registra skills/ automáticamente (excluyendo _template)
│   ├── plugins.json                                # Registro explícito de plugins del workspace
│   └── plugins/archie-iac-suite/                   # Plugin con subagentes terri, cibie, revie, impro y reglas activas
├── .opencode/                                      # Agentes (.opencode/agents) y skills sincronizadas para OpenCode
├── .claude/                                        # Subagentes (.claude/agents) y skills sincronizadas para Claude Code
├── .cursor/rules/                                  # Reglas .mdc para Cursor IDE (00..40)
├── .github/                                        # Instrucciones y Custom Agents (.agent.md) para VS Code Copilot
├── .codex/                                         # Perfiles TOML y skills sincronizadas para OpenAI Codex CLI
└── scripts/                                        # Scripts para sincronizar o exportar a otros repositorios
    ├── export-ide.ps1
    └── export-ide.sh
```

## Exportación a Otros Proyectos o IDEs

### Windows (PowerShell)
```powershell
# Exportar agentes, skills y configuraciones de todos los IDEs/orquestadores a otro repositorio:
.\scripts\export-ide.ps1 -TargetDir "C:\ruta\a\proyecto-terraform" -Ide all

# Exportar solo para una herramienta concreta (antigravity | opencode | claude | cursor | vscode | roo | codex):
.\scripts\export-ide.ps1 -TargetDir "C:\ruta\a\proyecto-terraform" -Ide opencode

# Resincronizar nuevas Skills creadas en skills/ dentro de este mismo repositorio:
.\scripts\export-ide.ps1 -Ide all
```

### Linux / macOS (Bash)
```bash
chmod +x ./scripts/export-ide.sh
./scripts/export-ide.sh /ruta/a/proyecto-terraform all
```
