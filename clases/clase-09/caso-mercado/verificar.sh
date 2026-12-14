#!/usr/bin/env bash
# Clase 9 · Pruebas de aceptación de Mercado Raíces (las mismas que cita el README versión B).
# Uso: bash verificar.sh            (por defecto http://localhost:9000)
#      URL=http://localhost:9100 bash verificar.sh
export MSYS_NO_PATHCONV=1
URL="${URL:-http://localhost:9000}"
fallas=0
prueba() { # NOMBRE ESPERADO OBTENIDO
  if [ "$2" = "$3" ]; then printf '  ✔ %s (%s)\n' "$1" "$3"; else printf '  ✘ %s: esperaba %s y llegó %s\n' "$1" "$2" "$3"; fallas=$((fallas+1)); fi
}
cod() { curl -s -o /tmp/mr_cuerpo -w '%{http_code}' --max-time 10 "$@"; }

echo "Probando $URL"
prueba "M1 · /salud responde" 200 "$(cod "$URL/salud")"
cod "$URL/productos" >/dev/null
prueba "M2 · el catálogo trae Papa criolla" sí "$(grep -q 'Papa criolla' /tmp/mr_cuerpo && echo sí || echo no)"
prueba "M3 · un pedido pequeño se rechaza" 422 "$(cod -X POST "$URL/pedidos" -H 'Content-Type: application/json' -d '{"cliente":"Prueba","items":[{"producto":"papa-criolla","cantidad":1}]}')"
grep -o 'Pedido mínimo[^"]*' /tmp/mr_cuerpo | sed 's/^/      mensaje: /'
prueba "M4 · un pedido válido se crea" 201 "$(cod -X POST "$URL/pedidos" -H 'Content-Type: application/json' -d '{"cliente":"Prueba","items":[{"producto":"papa-criolla","cantidad":10}]}')"
id="$(grep -oE '"id": ?"[0-9a-f]+"' /tmp/mr_cuerpo | grep -oE '[0-9a-f]{8}' | head -1)"
prueba "M5 · el pedido creado se puede consultar" 200 "$(cod "$URL/pedidos/${id:-0}")"

if [ "$fallas" -eq 0 ]; then echo "Resultado: 5 de 5 pruebas pasan."; else echo "Resultado: $fallas prueba(s) fallan."; exit 1; fi
