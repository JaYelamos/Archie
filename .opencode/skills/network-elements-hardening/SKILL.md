---
name: network-elements-hardening
description: >-
  Ejecutar estas reglas afirmativas al configurar elementos de control y filtrado
  de red en Terraform (Security Groups, NSGs, NACLs, Firewalls, WAF, Private
  Endpoints y Flow Logs) en AWS y Azure.
---

# Skill: Seguridad en los Elementos de Red

Reglas afirmativas obligatorias para endurecer todos los dispositivos lógicos y controles de tráfico dentro de **AWS** y **Azure**.

## Reglas Afirmativas de Ejecución

- **R-ELM-01 (Reglas de Tráfico Deterministas por Puerto y Origen)**: Definir cada regla de filtrado (`aws_vpc_security_group_ingress_rule`, `aws_vpc_security_group_egress_rule`, `azurerm_network_security_rule`) especificando protocolo exacto (`tcp`, `udp`), puerto o rango mínimo indispensable y orígenes/destinos acotados a Security Groups específicos, Application Security Groups (`azurerm_application_security_group`) o bloques CIDR privados conocidos.
- **R-ELM-02 (Asociación Obligatoria de Controles a Subredes e Interfaces)**: Asociar un `azurerm_network_security_group` explícito a cada subred de Azure mediante `azurerm_subnet_network_security_group_association`, y asignar al menos un `aws_security_group` específico de función a cada interfaz o servicio en AWS.
- **R-ELM-03 (Conectividad Privada hacia Servicios PaaS)**: Conectar las cargas de trabajo con servicios gestionados (S3, DynamoDB, ECR, KMS, Secrets Manager en AWS; Key Vault, Storage Account, SQL, ACR en Azure) a través de `aws_vpc_endpoint` (Gateway/Interface) o `azurerm_private_endpoint` integrados con zonas DNS privadas, manteniendo habilitado el acceso exclusivo por red privada en el servicio destino (`public_network_access_enabled = false` en recursos PaaS de Azure y `aws_s3_bucket_public_access_block` con sus cuatro banderas activas en `true` en AWS).
- **R-ELM-04 (Protección Perimetral L7 y Firewall)**: Proteger todo punto de entrada HTTP/HTTPS expuesto mediante Application Load Balancer / Application Gateway acompañado de políticas activas de Web Application Firewall (`aws_wafv2_web_acl` o `azurerm_web_application_firewall_policy` en modo `Prevention`) con conjuntos de reglas administradas OWASP.
- **R-ELM-05 (Inspección del Tráfico Este-Oeste y Saliente)**: Canalizar los flujos entre segmentos críticos y salidas hacia internet a través de puntos centrales de inspección (`aws_networkfirewall_firewall` o `azurerm_firewall` con políticas de aplicación y red explícitas) en arquitecturas productivas.
- **R-ELM-06 (Telemetría de Flujos de Red Activa)**: Habilitar `aws_flow_log` sobre cada VPC (registrando tráfico aceptado y rechazado en CloudWatch Logs o S3 cifrado) y registros de flujo de red en Azure (`azurerm_network_watcher_flow_log` con Traffic Analytics hacia Log Analytics Workspace).
- **R-ELM-07 (Descripción Documentada en Cada Regla de Red)**: Añadir el atributo `description` en el 100% de los Security Groups, NSGs y reglas individuales documentando el flujo de negocio autorizado (ej. `"HTTPS desde ALB perimetral hacia API backend en puerto 8443"`).

## Verificación de Cumplimiento

1. Inspeccionar que todas las reglas de ingreso y egreso declaran puertos concretos, descripciones claras y referencias cruzadas entre grupos de seguridad o prefijos privados.
2. Confirmar la presencia de Private Endpoints / VPC Endpoints para todos los servicios PaaS de datos y secretos.
3. Comprobar la existencia del recurso de Flow Logs asociado a la red virtual.
