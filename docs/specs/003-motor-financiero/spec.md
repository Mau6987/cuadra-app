# Spec 003 — Motor financiero: Safe to Spend (app)

## Contexto y objetivo
Safe to Spend es el número que responde "¿cuánto puedo gastar sin meterme en problemas?" y es el dato destacado del Map. Dice cuánto dinero queda libre después de las obligaciones del periodo que el usuario eligió (semana, quincena o mes). Es el motor financiero de la V1: Can I Afford It? (spec 005) y Goal Forecast reusan su cálculo. Se muestra siempre como una estimación con sus supuestos, nunca como consejo financiero. Corresponde a FTR-009 y a la sección 6.10 del PRD 1.5; la API está en la spec 003 del backend.

## Usuarios / actores
- Usuario autenticado en iOS o Android, con al menos una cuenta.
- Usuario que maneja una sola moneda (la mayoría) y usuario que maneja dos o más.

## Historias de usuario
- H1: Como usuario quiero saber cuánto puedo gastar en mi periodo sin quedarme corto para mis pagos.
- H2: Como usuario quiero entender de dónde sale ese número, para poder confiar en él.
- H3: Como usuario quiero decirle a la app cuánto quiero ahorrar por periodo.
- H4: Como usuario con Bs y USD quiero un Safe to Spend por moneda, sin que se mezclen.
- H5: Como usuario quiero que quede claro que es una estimación y no un consejo.

## Requisitos funcionales (criterios de aceptación en EARS)
- ✅ RF-1: CUANDO el usuario abre el Map, EL SISTEMA muestra Safe to Spend de su moneda principal como el dato destacado de la pantalla.
- ✅ RF-2: EL SISTEMA calcula Safe to Spend como el saldo actual menos los pagos recurrentes pendientes, menos el ahorro planificado y menos los aportes a metas del periodo.
- ✅ RF-3: CUANDO el usuario toca el valor de Safe to Spend, EL SISTEMA muestra su desglose: saldo actual, pagos recurrentes pendientes, ahorro planificado y aportes a metas, con el monto de cada concepto.
- 🟡 RF-4: SI el ahorro planificado no está definido, ENTONCES EL SISTEMA lo cuenta como cero y ofrece definirlo desde el desglose.
- 🟡 RF-5: CUANDO el usuario define o cambia su ahorro planificado, EL SISTEMA lo guarda como monto por periodo en su moneda principal y recalcula Safe to Spend en el momento.
- ✅ RF-6: EL SISTEMA calcula Safe to Spend por moneda, usando solo las cuentas, los recurrentes y las metas de esa moneda; el ahorro planificado se resta únicamente del Safe to Spend de la moneda principal.
- 🟡 RF-7: CUANDO el usuario registra, edita o borra un movimiento, una cuenta, un gasto recurrente o un aporte a una meta, EL SISTEMA recalcula Safe to Spend en el momento.
- 🟡 RF-8: CUANDO el usuario cambia su periodo financiero (semanal, quincenal o mensual) o su día de inicio, EL SISTEMA recalcula Safe to Spend con el periodo nuevo.
- ✅ RF-9: SI Safe to Spend queda en negativo, ENTONCES EL SISTEMA lo muestra en negativo con el texto "Tus obligaciones del periodo superan tu saldo disponible", sin ocultarlo ni redondearlo a cero.
- 🟡 RF-10: CUANDO el usuario consulta un concepto del desglose, EL SISTEMA abre su detalle: los recurrentes pendientes, las metas con aporte en el periodo, o el ahorro planificado para editarlo.
- ✅ RF-11: CUANDO el usuario tiene cuentas en más de una moneda, EL SISTEMA muestra un Safe to Spend por cada moneda con cuentas y nunca un total que las sume.
- ✅ RF-12: MIENTRAS el modo privado está activo, EL SISTEMA muestra los montos de Safe to Spend y de su desglose como "•••".
- ✅ RF-13: EL SISTEMA muestra cada monto con su moneda: el símbolo, o el código cuando dos monedas del usuario comparten símbolo ($ de USD y de ARS).
- ✅ RF-14: EL SISTEMA presenta Safe to Spend con el texto "Estimación basada en tus datos" y sus supuestos; en ninguna pantalla lo llama consejo, recomendación ni garantía.
- ✅ RF-15: SI la API no puede calcular Safe to Spend, ENTONCES EL SISTEMA muestra "No pudimos calcular tu Safe to Spend" con un botón para reintentar, en lugar de mostrar un cero.

## Requisitos no funcionales
- Exactitud: todo monto se maneja como `Money` (`Decimal` + moneda); nunca `double`. Lo que muestra la app es lo que devolvió la API.
- Velocidad: el Map abre con Safe to Spend calculado en menos de 300 ms desde la respuesta de la API.
- Accesibilidad: el lector de pantalla lee el monto con su moneda ("mil doscientos treinta y cuatro bolivianos con cincuenta") y el desglose como una lista de cuatro conceptos con su monto.
- Idioma: textos en español (es-BO) desde los ARB.
- Modo privado (spec 001): los montos de este motor también se ocultan.

## Casos límite
- Usuario sin gastos recurrentes: ese concepto muestra cero y el desglose lo explica.
- Usuario sin metas: los aportes a metas muestran cero.
- Meta sin aportes en el periodo: no resta.
- Recurrente cuya próxima fecha cae fuera del periodo: no resta.
- Ahorro planificado mayor que el saldo: Safe to Spend queda negativo (RF-9).
- Usuario con una sola moneda: no hay tarjetas de otras monedas ni selector.
- Moneda sin decimales (CLP o PYG): el monto se muestra sin decimales.
- Dos monedas con el mismo símbolo: se muestran con su código.
- El usuario registra un gasto mientras mira el Map: el número cambia sin recargar la pantalla.
- Ahorro planificado de cero definido a propósito: no se ofrece definirlo otra vez.

## Fuera de alcance
- Presupuestos y Spending Pace: son de la V1.1 y no restan de Safe to Spend.
- Financial Forecast a 30, 60 y 90 días y What If?: quedan fuera de la V1.
- Cualquier sugerencia de recorte de gastos: la app informa y no aconseja.
- Tipos de cambio y equivalencias en otra moneda.

## Criterios de finalización
- Cada RF con al menos un test de widget o de integración en verde.
- El caso del PRD §6.10 en verde: saldo de $2,500, recurrentes pendientes de $700, ahorro planificado de $500 y aportes a metas de $300 dan un Safe to Spend de $1,000, y el desglose muestra los cuatro conceptos.
- Registrar un gasto cambia Safe to Spend en el momento.
- Capturas de referencia (golden) del Map con Safe to Spend positivo y negativo, en tema claro y oscuro.
- Demostración manual en iOS y Android.

## Estado de implementación (rama feat/MM-36-safe-to-spend)
- MM-184: el Map pide `GET /v1/safe-to-spend?currency=XXX` a la API (`DioMapRepository`). Solo el modo demo usa los números del mockup (`StaticMapRepository`); antes eran el valor por defecto y un usuario con una moneda veía BOB, USD y EUR.
- ✅ RF-1, RF-11: Safe to Spend de la moneda principal como dato destacado del Map; cada otra moneda con su Safe to Spend en su tarjeta, en su pestaña y en la vista "Todas", nunca sumadas.
- ✅ RF-2, RF-6: la app no calcula nada; muestra el monto y los cuatro conceptos que devuelve la API. El ahorro planificado solo se ofrece editar en la moneda principal.
- ✅ RF-3: tocar el anillo abre el desglose (mockup "11 · Safe to Spend") con las barras y la lista de los cuatro conceptos.
- 🟡 RF-4, RF-5: "Definir" aparece solo si `planned_savings` llega en `null`; abre Ajustes, que todavía es "Disponible pronto". Guardarlo espera `PUT /v1/me/settings` con `planned_savings`.
- 🟡 RF-7, RF-8: el Map vuelve a pedir los datos al deslizar hacia abajo. Recalcular al registrar un movimiento espera Quick Add y el periodo espera la spec 003 del backend.
- ✅ RF-9, RF-15: el negativo se muestra con su texto, y un error de la API muestra "No pudimos calcular tu Safe to Spend" con "Reintentar" (sin reintentos automáticos de Riverpod).
- 🟡 RF-10: los recurrentes pendientes y las metas del periodo no tienen pantalla todavía; solo el ahorro planificado abre algo.
- ✅ RF-12, RF-13, RF-14: modo privado con "•••", símbolo o código según `GET /v1/currencies`, y "Estimación basada en tus datos" con el periodo en el desglose. En el Map, el pie de la tarjeta dice "Moneda principal" o el nombre de la moneda, como el mockup "10 · Map" (que ahí mostraba el tipo de cambio).
- El anillo del Map mide Safe to Spend sobre los ingresos del mes, como el mockup; sin ingresos, sobre el saldo. Es solo el dibujo: los montos son los de la API.
- Probado con `flutter test` (tests de `data/` y de widget del Map y del desglose: caso del PRD §6.10, negativo, error, modo privado, otra moneda y texto al 200 % en un teléfono chico). El flujo `.maestro/map.yaml` quedó escrito pero no se corrió: no había emulador ni Maestro en la máquina.
- Pendiente: capturas golden en claro y oscuro y la demostración en iOS y Android.


## Bugs de QA (2026-10-30)
- ✅ BUG-027: un gasto fijo nuevo ya no pide cuenta, solo su moneda (la de alguna cuenta del usuario). La cuenta se elige al marcarlo pagado, con el saldo de cada una; uno viejo que tiene cuenta la ofrece primero.
- ✅ BUG-028: al pagar un gasto, una cuenta con menos saldo que el monto avisa "La cuenta no tiene saldo suficiente" y no deja confirmar. La API responde `account_insufficient` si igual llega (backend #103).

## Bugs de QA (2026-10-31)
- ✅ BUG-012: no se guarda un gasto o ingreso fijo igual a otro (mismo nombre sin distinguir mayúsculas, monto, frecuencia y moneda): contaría dos veces en "Comprometido". Uno con otro monto o frecuencia sí.
- ✅ BUG-014: uno cuya fecha ya pasó sin pagarse dice "Vencido el …" en rojo, y el del día "Vence hoy", en vez de "Próximo".

## Tickets

| RF | Ticket | Estado |
|---|---|---|
| RF-1 a RF-15 | MM-34 · FTR-009 Safe to Spend (API en MM-54, app en MM-55) | En curso |

## Dudas abiertas
- [NECESITA ACLARACIÓN] El PRD habla "del periodo", pero el Map muestra el mes en curso. ¿Safe to Spend usa el periodo del usuario o el mes calendario?
- [NECESITA ACLARACIÓN] Si el usuario cambia su moneda principal, el ahorro planificado queda en la moneda anterior: ¿se conserva el monto, se pone en cero o se le pregunta?
- [NECESITA ACLARACIÓN] Los aportes a metas: ¿se miden por las contribuciones del periodo o por el aporte planeado de cada meta?
- [NECESITA ACLARACIÓN] ¿Safe to Spend se resume en las notificaciones push, o ahí solo van los avisos de la spec 006?
- [NECESITA ACLARACIÓN] El contrato de `GET /v1/safe-to-spend` no tiene ejemplo en `docs/api.md`. La app espera los nombres de `POST /v1/onboarding/complete`: `currency`, `period_starts_on`, `period_ends_on`, `safe_to_spend`, `current_balance`, `pending_recurring`, `planned_savings` (o `null` si nunca se definió) y `goal_contributions`. Si el backend usa otros, cambia solo `SafeToSpend.fromJson`.
- [NECESITA ACLARACIÓN] RF-14 pide "Estimación basada en tus datos" junto a Safe to Spend; el mockup del Map no lo tiene y quedó solo en el desglose. ¿Alcanza ahí o va también en el Map?
