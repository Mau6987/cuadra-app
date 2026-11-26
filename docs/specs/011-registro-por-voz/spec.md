# Spec 011 — Registro por voz (app)

## Contexto y objetivo
El usuario dicta o escribe lo que gastó o recibió ("almuerzo 35 con la Visa") y la app le muestra el movimiento prellenado para confirmarlo con un toque o corregirlo en Quick Add. La transcripción y la extracción las hace la API (spec 012 del backend); la app graba, envía, consulta el estado y guarda el movimiento con `POST /v1/transactions` (`source: "voice"`). Corresponde a FTR-007 (MM-40) y a los mockups `Voz` y `Voz-Confirmar`.

## Usuarios / actores
- Usuario autenticado en iOS o Android.

## Historias de usuario
- H1: Como usuario quiero dictar un gasto y confirmarlo con un toque.
- H2: Como usuario quiero escribir la frase si no puedo hablar.
- H3: Como usuario quiero corregir lo que la IA no entendió antes de guardar.

## Requisitos funcionales (criterios de aceptación en EARS)
- ✅ RF-1: CUANDO el usuario toca el micrófono en Registrar, EL SISTEMA abre "Registro por voz".
- ✅ RF-2: CUANDO el usuario toca el micrófono, EL SISTEMA pide el permiso si hace falta y graba hasta 60 segundos; SI no hay permiso, ENTONCES muestra "Para dictar, permite el micrófono en los ajustes del teléfono."
- ✅ RF-3: CUANDO el usuario detiene la grabación, EL SISTEMA envía el audio a `POST /v1/voice-entries`, muestra "Entendiendo lo que dijiste…" y consulta `GET /v1/voice-entries/{id}` hasta que el estado es `extracted` o `failed` (como mucho 180 s de reloj, aunque una consulta se cuelgue; en un servidor sin GPU una frase con varios movimientos puede pasar los 90 s; el primer dictado puede tardar unos 40 s si el modelo todavía no estaba cargado). Mientras procesa ofrece "Cancelar", que corta la espera, descarta el dictado en la API (no devuelve la cuota) y vuelve al micrófono.
- ✅ RF-4: CUANDO el usuario escribe la frase y la envía, EL SISTEMA usa `POST /v1/voice-entries/text` con el mismo flujo.
- ✅ RF-5: CUANDO la extracción llega, EL SISTEMA muestra "Revisa y confirma" con la frase, la descripción, el monto con el símbolo de la cuenta, el tipo, la categoría, la cuenta y la fecha; lo que falta dice "Falta".
- ✅ RF-6: CUANDO el usuario toca "Confirmar", EL SISTEMA guarda el movimiento con `source: "voice"` y lo enlaza con `POST /v1/voice-entries/{id}/confirm`. "Confirmar" solo se habilita con monto, categoría y cuenta.
- ✅ RF-7: CUANDO el usuario toca "Corregir" o un campo, EL SISTEMA abre Quick Add con lo dictado; al guardar ahí también se enlaza el dictado.
- ✅ RF-8: CUANDO el usuario vuelve atrás desde la confirmación, EL SISTEMA descarta el dictado (`/discard`) y vuelve al micrófono.
- ✅ RF-9: SI la API responde `plan_limit`, ENTONCES EL SISTEMA muestra "Ya usaste los dictados de tu plan este mes."; si la cola no está disponible, "El servicio de dictado no está disponible. Prueba de nuevo en un rato."; si todos los modelos fallan o la espera llega a 90 s, "No pudimos entender el dictado. Prueba de nuevo o escríbelo."
- ✅ RF-10: La moneda sigue la spec 002 (RF-11 y RF-12): la cuenta se elige entre las de la moneda dicha; sin ninguna, se pregunta si crear una o registrarlo en otra cuenta con el monto vacío.
- ✅ RF-11: SI la frase tiene varios movimientos (`movements` de la extracción, hasta cinco), ENTONCES EL SISTEMA los muestra todos juntos en una lista y "Confirmar 3" los registra de un toque; tocar uno lo abre en Quick Add y, guardado ahí, sale de la lista. Registrados todos, vuelve a donde se abrió Registrar. Cada uno se confirma igual que un dictado de un solo movimiento: nada se registra sin ese toque (H1 y RF-6). Reemplaza "una frase, un movimiento" del PRD §6.7 (decisión de producto del 2026-10-25).
- ✅ RF-12: EL SISTEMA muestra en el encabezado los dictados usados del mes y el límite del plan ("28 / 30"), tomados de `ai.voice_entries` en `GET /v1/me/plan`, y los actualiza después de cada dictado; con un plan ilimitado no lo muestra.
- ✅ RF-13: CUANDO el usuario toca el micrófono flotante de las pestañas (Mapa, Movimientos, Metas y Escenarios), EL SISTEMA abre "Registro por voz" ya grabando.
- ✅ RF-14: MIENTRAS graba, EL SISTEMA mueve las barras según el volumen de la voz, para que se vea que está escuchando.

## Requisitos no funcionales
- El audio vive solo en un archivo temporal que se borra al enviarlo; nunca va a logs, analítica ni Sentry.
- Accesibilidad: el micrófono y los campos tienen `Semantics`; la pantalla funciona con texto al 200 %.

## Estado de implementación (MM-40)
- ✅ RF-1 a RF-14, con tests en `test/features/voice/voice_test.dart` (modo demo con una IA simulada).
- El audio se graba en AAC (m4a, 16 kHz, mono, 32 kbps): un minuto pesa unos 240 KB.
- El campo "Método" del mockup `Voz-Confirmar` no se muestra: los movimientos no tienen método de pago en la API.

## Pedido del 2026-10-31
- ✅ El plan gratuito no incluye el registro por voz: la pantalla muestra "El registro por voz es de los planes de pago" con "Ver planes" en vez del micrófono (backend migración 0023).
