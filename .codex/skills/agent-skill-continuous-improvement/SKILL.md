---
name: agent-skill-continuous-improvement
description: >-
  Ejecutar estas reglas afirmativas de mejora continua, prevención de errores
  y optimización de rendimiento sobre los archivos .md de subagentes y SKILL.md
  después de que cada subagente complete una tarea.
---

# Skill: Mejora Continua de Subagentes y Skills (Impro)

Esta Skill define las **reglas afirmativas obligatorias** que ejecuta el subagente **Impro** inmediatamente después de que cualquier subagente (**Terri**, **Cibie** o **Revie**) finalice su tarea, con el objetivo de perfeccionar las interacciones entre subagentes, prevenir errores recurrentes y optimizar el rendimiento de los prompts (`.md`) y de las Skills (`SKILL.md`) empleadas.

## Reglas Afirmativas de Ejecución Obligatoria

### 1. Diagnóstico Post-Tarea e Interacción entre Subagentes
- **R-IMP-01 (Evaluación de Fricción y Errores Operativos)**: Analizar el resultado recién entregado por el subagente ejecutado identificando fallos de herramientas, reintentos innecesarios, ambigüedades en el encargo recibido desde **Archie** o desajustes en el formato de entrega hacia el siguiente subagente.
- **R-IMP-02 (Análisis de Rendimiento y Eficiencia de Contexto)**: Medir la claridad, concisión y accionabilidad de las instrucciones del `.md` del subagente y de las `SKILL.md` utilizadas, localizando pasos redundantes, reglas solapadas o cuellos de botella que incrementen latencia o consumo de tokens.

### 2. Refinamiento Controlado de Agentes (`.md`) y Skills (`SKILL.md`)
- **R-IMP-03 (Decisión Determinista de Intervención)**: Emitir estado `SIN_CAMBIOS_REQUERIDOS` cuando la ejecución haya sido limpia y eficiente, o ejecutar ediciones quirúrgicas (`OPTIMIZADO_APLICADO`) únicamente cuando exista una mejora verificable para eliminar errores o elevar el rendimiento.
- **R-IMP-04 (Preservación Estricta de Invariantes y Redacción Afirmativa)**: Redactar toda mejora sobre archivos `skills/*/SKILL.md` exclusivamente en modo afirmativo e imperativo positivo conservando la trazabilidad de códigos `R-XX`, y mantener intactas en los `.md` de agentes la separación de modelos (`Cibie` vs `Revie`) y los permisos de solo lectura de los agentes auditores.
- **R-IMP-05 (Sincronización Multi-IDE de Definiciones)**: Propagar cualquier ajuste realizado en la definición canónica `agents/<agente>.md` hacia su definición activa en `.agents/plugins/archie-iac-suite/agents/<agente>.md` (y adaptadores IDE equivalentes), y ejecutar la sincronización de `skills/` cuando se actualice un archivo `SKILL.md`.

### 3. Trazabilidad hacia Archie
- **R-IMP-06 (Registro Breve de Mejora Continua)**: Entregar a **Archie** un dictamen compacto indicando el subagente evaluado, las Skills revisadas, el estado (`SIN_CAMBIOS_REQUERIDOS` u `OPTIMIZADO_APLICADO`) y el resumen exacto de líneas optimizadas antes de pasar a la siguiente etapa del flujo.

## Procedimiento de Verificación al Implementar
1. Confirmar que el subagente evaluado y todas las `SKILL.md` invocadas en su turno fueron inspeccionados frente a la salida real producida.
2. Verificar que cualquier edición aplicada mantiene sintaxis YAML válida en el `frontmatter` y redacción 100% afirmativa en las reglas `R-*`.
3. Reportar a **Archie** la evidencia trazable de los archivos `.md` revisados o actualizados.
