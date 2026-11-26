# Spec 006 — Money Story y notificaciones (app)

## Contexto y objetivo
Al cerrar cada mes la app le cuenta al usuario cómo le fue y le avisa con una notificación. Money Story muestra cuánto ganó, gastó y ahorró, su tasa de ahorro y la comparación con el mes anterior, con textos armados por plantillas y reglas, sin IA y sin juzgar. Las notificaciones push avisan cosas accionables y el usuario decide en Ajustes cuáles recibe. Corresponde a FTR-022 y FTR-023 y a las secciones 6.14 y 6.15 del PRD 1.5; la API está en la spec 006 del backend.

## Usuarios / actores
- Usuario autenticado en iOS o Android.
- Usuario que recibe el aviso de cierre de mes.
- Equipo de MoneyMap: mantiene las plantillas de los textos como dato, sin desplegar código.

## Historias de usuario
- H1: Como usuario quiero que al cerrar el mes la app me cuente cómo me fue, sin que yo tenga que ir a buscarlo.
- H2: Como usuario quiero compararme con el mes anterior para ver si mejoré o empeoré.
- H3: Como usuario quiero recibir avisos útiles y no spam, y poder apagar los que no quiero.
- H4: Como usuario quiero que los avisos respeten mi modo privado y no muestren mis montos en la pantalla de bloqueo.
- H5: Como usuario quiero que el tono no me haga sentir mal por cómo gasto.

## Requisitos funcionales (criterios de aceptación en EARS)
- RF-1: CUANDO cierra el mes, EL SISTEMA muestra la Money Story de ese mes con cuánto ganó, cuánto gastó, cuánto ahorró y su tasa de ahorro.
- RF-2: CUANDO existe un mes anterior con datos, EL SISTEMA compara con él: los ingresos, la mayor categoría de gasto, el ahorro y el avance de las metas.
- RF-3: MIENTRAS el mes sea el primero del usuario, EL SISTEMA muestra solo los totales y explica que todavía no hay un mes anterior para comparar.
- RF-4: EL SISTEMA arma los textos con plantillas y reglas, sin IA, y los lee desde los ARB.
- RF-5: EL SISTEMA usa un tono que informa y nunca juzga: "Aquí hay algo que quizás quieras mirar", y no "Estás malgastando tu dinero".
- RF-6: EL SISTEMA muestra la Money Story por moneda, con la moneda principal primero, y nunca un total que sume monedas distintas.
- RF-7: CUANDO el usuario abre Ajustes → Notificaciones, EL SISTEMA muestra cada tipo de aviso con un interruptor.
- RF-8: CUANDO el usuario apaga un tipo de aviso, EL SISTEMA deja de enviarlo en todos sus dispositivos.
- RF-9: CUANDO el usuario permite las notificaciones, EL SISTEMA registra el dispositivo para recibir avisos push en iOS y Android.
- RF-10: SI el usuario rechaza el permiso de notificaciones en el sistema operativo, ENTONCES EL SISTEMA no vuelve a pedirlo y explica cómo activarlo desde los ajustes del teléfono.
- RF-11: CUANDO el usuario registra un gasto recurrente, EL SISTEMA envía un aviso el día anterior a su próxima fecha, con la descripción del pago.
- RF-12: CUANDO una meta alcanza un hito de avance, EL SISTEMA envía un aviso con lo que falta para el próximo, sin repetirlo por el mismo hito.
- RF-13: CUANDO la Money Story de un mes está lista, EL SISTEMA envía un aviso con el mes al que se refiere.
- RF-14: MIENTRAS el modo privado está activo, EL SISTEMA no incluye montos en el texto de ninguna notificación, ni en el aviso ni en la pantalla de bloqueo.
- RF-15: EL SISTEMA nunca envía un aviso de presupuestos ni un resumen semanal: esas funcionalidades no son de la V1.
- RF-16: CUANDO el usuario toca una notificación, EL SISTEMA abre la pantalla correspondiente: la Money Story, el gasto recurrente o la meta.
- RF-17: SI llega el aviso después de que el usuario cambió el estado de una meta o de un recurrente, ENTONCES EL SISTEMA lo abre mostrando el estado actual y no el del momento del aviso.

## Requisitos no funcionales
- Privacidad: ninguna notificación lleva montos, saldos ni nombres de categorías cuando el modo privado está activo. Esto resuelve la duda abierta de la spec 001.
- Permisos: la app pide el permiso de notificaciones después del onboarding, no al abrir la app por primera vez.
- Accesibilidad: los interruptores de Ajustes se operan con teclado y lector de pantalla, y las notificaciones llevan texto alternativo.
- Idioma: textos en español (es-BO) desde los ARB.
- Modo privado (spec 001): los montos de la Money Story también se ocultan.

## Casos límite
- Primer mes del usuario: solo totales, sin comparación (RF-3).
- Mes sin movimientos: la historia muestra ceros y no se envía el aviso.
- Usuario sin metas: no hay avisos de hitos.
- Usuario sin recurrentes: no hay avisos de pagos próximos.
- Un recurrente con la próxima fecha mañana y otro también mañana: se agrupan en un solo aviso.
- Hito de meta ya avisado en el mismo mes: no se repite (RF-12).
- Modo privado activo: los avisos llegan sin montos (RF-14).
- Usuario con dos dispositivos y un tipo de aviso apagado: no llega en ninguno (RF-8).
- Usuario que apaga todos los avisos: la Money Story se sigue generando y se puede abrir desde el Map.
- Dos monedas con el mismo símbolo: se muestran con su código.

## Fuera de alcance
- Weekly Money Check-in (FTR-021) y su aviso: fuera de la V1.
- Presupuestos y Spending Pace (FTR-014, FTR-015) y sus dos alertas: V1.1.
- Textos generados con IA: la V1 usa plantillas y reglas.
- Financial Insights y Financial Leaks: fuera de la V1.

## Criterios de finalización
- Cada RF con al menos un test de widget o de integración en verde.
- Al cerrar el mes llega una notificación y la historia muestra cuánto ganó, gastó y ahorró el usuario (PRD §6.14).
- El primer mes muestra solo totales y desde el segundo compara con el mes anterior (PRD §6.14).
- Desactivar un tipo de aviso detiene ese aviso en todos los dispositivos del usuario (PRD §6.15).
- Capturas de referencia (golden) de la Money Story del primer mes y del segundo, en tema claro y oscuro.
- Flujo de Maestro en verde: recibir el aviso y abrir la Money Story.
- Demostración manual en iOS y Android, con el modo privado activo y desactivado.

## Estado de implementación (MM-118 · Money Story)
- ✅ RF-1: `/money-story` muestra el último mes cerrado (`GET /v1/money-story`) con lo que entró, salió y se ahorró, y la tasa de ahorro en un anillo.
- ✅ RF-2: "Vs. agosto" compara ingresos, gastos y ahorro con el mes anterior ("↑", "↓" o "= igual"), y muestra su mayor gasto y sus aportes a metas.
- ✅ RF-3: el primer mes en una moneda explica que todavía no hay con qué comparar.
- ✅ RF-4 y RF-5: las frases salen de los ARB con la `key` y los `params` de la API (no de su `text`), con los montos al estilo es-BO y los meses por nombre. Una clave desconocida no se muestra. El tono informa, no juzga.
- ✅ RF-6: una historia por moneda, la principal primero, con un selector si hay más de una; nunca suma monedas.
- Modo privado: los montos y la tasa se ocultan, también dentro de las frases.
- Se abre desde la tarjeta "Money Story" del Map, aunque los avisos estén apagados.
- Fuera: abrirla desde la notificación (RF-16 y RF-17, con MM-111) y ver meses anteriores (ver dudas abiertas).
- Probado con `flutter test` (contrato del repositorio y la pantalla, también con texto al 200 %).

## Bugs de QA (2026-10-30)
- ✅ BUG-022: la campana del Map muestra cuántos avisos hay sin leer (hasta "9+"), como la web, con `unread` de `GET /v1/me/notifications`. Se actualiza al volver al Map y al marcarlos leídos. Antes la app leía los avisos pero la campana no indicaba nada.

## Tickets

| RF | Ticket | Estado |
|---|---|---|
| RF-1 a RF-6, RF-16, RF-17 | MM-38 · FTR-022 Money Story (app en MM-118) | En revisión (RF-16 y RF-17 con MM-111) |
| RF-7 a RF-15 | MM-39 · FTR-023 Notificaciones (app en MM-111) | Por hacer |

## Dudas abiertas
- [NECESITA ACLARACIÓN] ¿La Money Story es una por moneda o solo la de la moneda principal con un selector? El PRD no lo define y la base guarda una por moneda con movimientos.
- [NECESITA ACLARACIÓN] ¿En qué momento exacto se envía el aviso de cierre de mes: al pasar medianoche del último día, en la mañana del día 1, o en el primer inicio de sesión del mes?
- [NECESITA ACLARACIÓN] ¿Los hitos de meta son porcentajes fijos (25 %, 50 %, 75 %) o los define cada meta?
- [NECESITA ACLARACIÓN] ¿El usuario puede volver a abrir la Money Story de meses anteriores, o solo se muestra la del último cierre?
