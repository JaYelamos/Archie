# Archie — Arquitectura Multi-Agente para IaC (Terraform en Azure & AWS)

Configuración multi-agente con orquestador central (**Archie**) y cuatro subagentes especializados (**Terri**, **Cibie**, **Revie** e **Impro**), preparada de forma nativa para **Antigravity IDE / Antigravity 2.0** y lista para exportar a **Claude Code**, **Cursor**, **VS Code (GitHub Copilot)**, **Roo Code / Cline** y **OpenAI Codex**.

## Topología de Agentes y Separación de Modelos

```mermaid
flowchart LR
    U["Usuario"] --> A["Archie (Orquestador Central)\nModelo Medio"]
    A -->|"1. Diseño e IaC Terraform"| T["Terri (Generadora IaC)\nAzure & AWS + Zero Trust + FinOps"]
    T -->|"Módulos .tf + Matriz R-*"| A
    A <-->|"Post-tarea: revisa .md y Skills"| I["Impro (Mejora Continua)\nOptimiza Agentes (.md) y Skills"]
    A -->|"2. Análisis Estático y Seguridad"| C["Cibie (Analista IaC)\nModelo Grupo A (pro / opus / o3)"]
    C -->|"APROBADO_IA_ANALISIS"| A
    A -->|"3. Revisión Procedimental"| R["Revie (Auditora Independiente)\nModelo Grupo B != Cibie (flash / sonnet / gemini-pro)"]
    R -->|"APROBADO_PROCEDIMIENTO"| A
    A -->|"4. Ejecución y Entrega"| U
```

| Agente | Especificación Base | Responsabilidad | Política de Modelo |
| :--- | :--- | :--- | :--- |
| **Archie** | [`agents/archie.md`](./agents/archie.md) | Orquestador central que planifica, delega, coordina la mejora post-tarea y ejecuta las acciones finales aprobadas. | **Modelo Medio** (`Gemini Carbon Medium` / `sonnet` / `GPT-4.1`) |
| **Terri** | [`agents/terri.md`](./agents/terri.md) | Generación de Terraform para **Azure** y **AWS** siguiendo Zero Trust, Least Privilege, seguridad de redes/subredes, endurecimiento de elementos de red y FinOps. | `pro` / `sonnet` |
| **Cibie** | [`agents/cibie.md`](./agents/cibie.md) | Análisis estático y de seguridad sobre Infraestructura como Código (`terraform validate`, `tflint`, `trivy`, `checkov` e inspección HCL). | **Grupo A**: `pro` (Antigravity) / `opus` (Claude) / `o3` (Copilot/Codex) |
| **Revie** | [`agents/revie.md`](./agents/revie.md) | Revisión independiente de procedimientos ejecutados y evidencia de Skills afirmativas. | **Grupo B (siempre distinto al de Cibie)**: `flash` (Antigravity) / `sonnet` (Claude) / `Gemini 2.5 Pro` (Copilot) |
| **Impro** | [`agents/impro.md`](./agents/impro.md) | Revisión post-tarea tras cada subagente para optimizar el `.md` del agente ejecutado o las `SKILL.md` usadas, evitando errores y mejorando el rendimiento. | **Ágil / Analítico**: `flash` o `pro` (Antigravity) / `sonnet` (Claude) / `GPT-4.1` (Copilot/Codex) |

## Estructura del Proyecto

```text
Archie/
├── AGENTS.md                                       # Orquestación raíz universal (Antigravity, Codex, Cursor...)
├── CLAUDE.md                                       # Configuración del orquestador Archie en Claude Code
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
# Exportar agentes, skills y configuraciones de todos los IDEs a otro repositorio:
.\scripts\export-ide.ps1 -TargetDir "C:\ruta\a\proyecto-terraform" -Ide all

# Exportar solo para una herramienta concreta (antigravity | claude | cursor | vscode | roo | codex):
.\scripts\export-ide.ps1 -TargetDir "C:\ruta\a\proyecto-terraform" -Ide claude

# Resincronizar nuevas Skills creadas en skills/ dentro de este mismo repositorio:
.\scripts\export-ide.ps1 -Ide all
```

### Linux / macOS (Bash)
```bash
chmod +x ./scripts/export-ide.sh
./scripts/export-ide.sh /ruta/a/proyecto-terraform all
```
