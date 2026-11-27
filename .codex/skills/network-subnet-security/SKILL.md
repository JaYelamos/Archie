---
name: network-subnet-security
description: >-
  Ejecutar estas reglas afirmativas al diseñar e implementar redes virtuales
  (AWS VPC y Azure VNet), segmentación de subredes, direccionamiento CIDR y
  enrutamiento en Terraform.
---

# Skill: Seguridad en Redes y Subredes (VPC & VNet)

Reglas afirmativas obligatorias para construir topologías de red aisladas y resilientes en **AWS** y **Azure**.

## Reglas Afirmativas de Ejecución

- **R-NET-01 (Segmentación Multicapa por Función)**: Dividir toda red virtual (`aws_vpc` / `azurerm_virtual_network`) en al menos tres niveles de subredes dedicadas:
  1. **Capa Perimetral / Pública**: Reservada exclusivamente para balanceadores públicos controlados, bastiones gestionados o NAT Gateways.
  2. **Capa Privada de Aplicación**: Destinada a cargas de cómputo, nodos Kubernetes, contenedores y servicios de backend con enrutamiento interno.
  3. **Capa Privada Aislada de Datos**: Dedicada a bases de datos, cachés y sistemas de almacenamiento con comunicación restringida únicamente desde la capa privada de aplicación.
- **R-NET-02 (Alta Disponibilidad Multi-Zona)**: Distribuir las subredes de cada capa a través de un mínimo de dos o tres Zonas de Disponibilidad (`availability_zone` en AWS; `zones` en recursos regionales de Azure) para garantizar continuidad operativa.
- **R-NET-03 (Asignación Controlada de Direcciones IP)**: Configurar todas las subredes con asignación explícita de direcciones IP privadas (`map_public_ip_on_launch = false` como estado explícito seguro en subredes AWS y asociación controlada de IP privadas estáticas o dinámicas internas en Azure).
- **R-NET-04 (Tablas de Enrutamiento Dedicadas por Capa)**: Crear y asociar explícitamente una tabla de rutas independiente (`aws_route_table` + `aws_route_table_association`; `azurerm_route_table` + `azurerm_subnet_route_table_association`) para cada nivel de subred, dirigiendo el tráfico saliente requerido hacia Gateways NAT o Firewalls centrales inspeccionados.
- **R-NET-05 (Validación de Bloques CIDR en Variables)**: Incluir bloques `validation` con `can(cidrhost(var.cidr, 0))` en `variables.tf` para garantizar que todos los rangos CIDR proporcionados sean matemáticamente válidos y coherentes con el plan de direccionamiento.
- **R-NET-06 (Resolución DNS Privada Interna)**: Habilitar soporte y nombres DNS internos en la red virtual (`enable_dns_support = true` y `enable_dns_hostnames = true` en AWS VPC; zonas privadas `aws_route53_zone` o `azurerm_private_dns_zone` vinculadas a la VNet en Azure).

## Verificación de Cumplimiento

1. Comprobar la existencia diferenciada de recursos de subred para capas perimetral, aplicación y datos.
2. Verificar que cada subred cuenta con su asociación explícita a una tabla de rutas dedicada.
3. Confirmar el vínculo de zonas DNS privadas con la VPC o VNet principal.
