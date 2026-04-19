# Casos de uso

Este laboratorio fue desarrollado sobre una infraestructura previamente validada en el proyecto `Wazuh-suricata-lab`, donde ya se había confirmado la conectividad entre los componentes, la operación de los agentes y la visualización de eventos en Wazuh.

A partir de esa base, los siguientes casos de uso se enfocan en la capa de detección personalizada.

# Casos de uso

## Caso de uso 1: Autenticación fallida
- Fuente del evento: agente Ubuntu
- Decoder: `labapp-auth`
- Regla: `100500`
- MITRE ATT&CK: `T1110`
- Objetivo: detectar eventos individuales de autenticación fallida.

## Caso de uso 2: Posible fuerza bruta
- Fuente del evento: agente Ubuntu
- Regla correlacionada: `100501`
- MITRE ATT&CK: `T1110`
- Objetivo: detectar múltiples fallos de autenticación desde la misma IP en un periodo corto.

## Caso de uso 3: Creación de usuario local
- Fuente del evento: agente Ubuntu
- Decoder: `labapp-user`
- Regla: `100510`
- MITRE ATT&CK: `T1136.001`
- Objetivo: detectar actividad asociada a creación de cuentas locales.

## Caso de uso 4: Ejecución con privilegios elevados
- Fuente del evento: agente Ubuntu
- Decoder: `labapp-priv`
- Regla: `100520`
- MITRE ATT&CK: `T1548`
- Objetivo: detectar comandos ejecutados exitosamente con privilegios elevados.