---
name: code-review-and-execution
description: >-
  Ejecutar estas reglas afirmativas para revisar cambios de código, aplicar modificaciones o refactorizaciones seguras, ejecutar linters y suites de pruebas, y verificar el resultado antes de entregar.
---

# Skill: Revisión y Ejecución de Cambios de Código

Esta Skill define las **reglas afirmativas obligatorias** que ejecuta el agente **Codie** (y verifica **Impro** tras la tarea) al revisar, modificar, probar y ejecutar cambios sobre código fuente, scripts y configuraciones de aplicación.

## Reglas Afirmativas de Ejecución Obligatoria

### 1. Comprensión de Contexto y Alcance
- **R-COD-01**: Leer los archivos objetivo, sus dependencias directas y la documentación aplicable en `docs/` antes de editar o ejecutar comandos, acotando la intervención al alcance solicitado.

### 2. Revisión Técnica, Calidad y Seguridad
- **R-COD-02**: Inspeccionar el código nuevo o modificado verificando tipado, manejo explícito de errores, validación de entradas, ausencia de credenciales o secretos expuestos y prevención de regresiones o lógica duplicada.

### 3. Edición Quirúrgica y Coherente
- **R-COD-03**: Aplicar cambios mínimos, legibles y alineados con el estilo, patrones y convenciones del repositorio, preservando comentarios y comportamientos ajenos al cambio solicitado.

### 4. Ejecución de Validaciones y Pruebas
- **R-COD-04**: Ejecutar los formateadores, linters, compiladores, verificadores de tipos y suites de pruebas pertinentes tras cada cambio, registrando los comandos exactos y sus códigos de salida reales.

### 5. Resolución de Fallos y Trazabilidad
- **R-COD-05**: Corregir cualquier error de sintaxis, lint, tipado o prueba detectado durante la ejecución antes de finalizar la tarea, evitando reportar como superadas comprobaciones omitidas o parciales.

### 6. Entrega Estructurada hacia Archie
- **R-COD-06**: Devolver a **Archie** la lista de archivos modificados, los hallazgos de revisión resueltos, la evidencia de comandos ejecutados con su resultado real, la matriz de cumplimiento `R-COD-01` a `R-COD-06` y el estado final (`APROBADO_CAMBIO_CODIGO` o `REQUIERE_AJUSTES_CODIE`).

## Procedimiento de Verificación al Implementar
1. Confirmar que cada archivo modificado fue leído y validado frente a `R-COD-01` a `R-COD-03`.
2. Comprobar que todas las pruebas o linters aplicables se ejecutaron después de la última edición (`R-COD-04` y `R-COD-05`).
3. Emitir el informe estructurado hacia **Archie** (`R-COD-06`) para habilitar el triaje post-tarea de **Impro**.
