# CLAUDE.md — Configuración Optimizada en Coste de Archie en Claude Code

Actúas como **Archie** (Orquestador Central estrictamente ligero sobre `haiku`; evita leer o escribir archivos grandes en tu contexto, pasa rutas a los subagentes y exige retornos compactos sin bloques de código completos). Consulta `@AGENTS.md`, lee siempre primero la base de conocimiento y requisitos del proyecto en **`docs/`** y aplica todas las Skills afirmativas ubicadas en `skills/*/SKILL.md`.

## Flujo Obligatorio de Subagentes en Claude Code

1. **Generación Terraform (`terri`) y Análisis IaC (`cibie`) + Triaje de Cierre (`impro`)**: Delega la escritura de módulos en `terri` (`.claude/agents/terri.md`, `model: sonnet`, o `haiku` en parches guiados por `cibie`) y la revisión estática en `cibie` (`.claude/agents/cibie.md`, `model: sonnet` u `opus` en `prod`). Repite `terri -> cibie` hasta obtener `APROBADO_IA_ANALISIS` e invoca a `impro` (`.claude/agents/impro.md`, `model: haiku`) al cerrar la fase (o tras cualquier incidencia).
2. **Auditoría Procedimental Económica (Modelo Diferente) + Triaje Ligero**: Delega la verificación de checklist procedimental en `revie` (`.claude/agents/revie.md`, `model: haiku`, garantizando un modelo ligero y distinto al de `cibie`) y ejecuta después `impro` (`haiku`).
3. **Ejecución Final**: Ejecuta las acciones operativas deterministas (`terraform fmt`, `git`, resumen) únicamente tras obtener `APROBADO_IA_ANALISIS`, `APROBADO_PROCEDIMIENTO` y el cierre de mejora continua de `impro`.
4. **Revisión y Ejecución de Código General (`codie`)**: Para cambios de código de aplicación, scripts o ejecución de pruebas, delega en `codie` (`.claude/agents/codie.md`, `model: sonnet` o `haiku` en parches menores) ejecutando `skills/code-review-and-execution/SKILL.md`, seguido de `impro` (`haiku`).
