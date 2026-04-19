#!/bin/bash

echo "[+] Iniciando generación de eventos de prueba para Wazuh Detection Lab..."

logger -t labapp-auth "user=alice srcip=192.168.56.10 result=fail"
sleep 1

logger -t labapp-user "actor=root action=create target=testuser"
sleep 1

logger -t labapp-priv "user=alice action=sudo result=success"
sleep 1

echo "[+] Generando secuencia de autenticaciones fallidas para simular posible fuerza bruta..."
for i in {1..5}; do
  logger -t labapp-auth "user=alice srcip=192.168.56.10 result=fail"
  sleep 2
done

echo "[+] Eventos enviados correctamente."