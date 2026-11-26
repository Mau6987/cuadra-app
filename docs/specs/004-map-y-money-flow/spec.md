# Spec 004 — Map y Money Flow (app)

## Contexto y objetivo
El Map es la pantalla principal de la app: al abrirla, el usuario ve cómo está su dinero este mes y, sobre todo, cuánto puede gastar. Muestra el mes en curso con el saldo disponible, los ingresos, los gastos y lo ahorrado, por moneda, con la principal primero, y con Safe to Spend como dato destacado (spec 003). Money Flow es el reporte que responde "¿dónde se fue mi dinero?": el recorrido desde los ingresos hacia Necesidades, Estilo de vida, Metas y lo que quedó disponible. Corresponde a FTR-012 y FTR-013 y a las secciones 6.9 y 6.11 del PRD 1.5; la API está en la spec 004 del backend.

## Usuarios / actores
- Usuario autenticado en iOS o Android.
- Usuario que maneja una sola moneda (la mayoría) y usuario que maneja dos o más.

## Historias de usuario
- H1: Como usuario quiero abrir la app y ver de un vistazo cómo está mi dinero este mes.
- H2: Como usuario quiero que el dato más visible sea cuánto puedo gastar, no mi saldo.
- H3: Como usuario quiero ver cuánto gané, cuánto gasté y cuánto ahorré este mes.
- H4: Como usuario quiero entender el recorrido de mi dinero y en qué categorías se fue.
- H5: Como usuario con Bs y USD quiero ver cada moneda por separado, sin que se sumen.

## Requisitos funcionales (criterios de aceptación en EARS)
- ✅ RF-1: CUANDO el usuario abre la app con su sesión, EL SISTEMA abre el Map.
- ✅ RF-2: CUANDO el usuario abre el Map, EL SISTEMA muestra el mes en curso con el saldo disponible, los ingresos, los gastos y lo ahorrado, y con Safe to Spend como dato destacado (spec 003).
- ✅ RF-3: EL SISTEMA muestra los datos del Map por moneda, con la moneda principal primero, y nunca un total que sume monedas distintas.
- 🔁 RF-4: CUANDO el usuario tiene cuentas en más de una moneda, EL SISTEMA muestra debajo del bloque principal una tarjeta por cada otra moneda con cuentas, con su saldo disponible y su Safe to Spend.
- ✅ RF-5: MIENTRAS el mes en curso no tenga movimientos, EL SISTEMA muestra los totales en cero y un texto que invita a registrar el primero.
- ✅ RF-6: CUANDO el usuario abre Money Flow, EL SISTEMA muestra el recorrido del dinero —Ingresos, y de ahí Necesidades, Estilo de vida, Metas y Disponible— con el monto de cada nodo.
- ✅ RF-7: CUANDO el usuario abre Necesidades o Estilo de vida, EL SISTEMA muestra sus categorías con sus montos, de mayor a menor.
- ✅ RF-8: EL SISTEMA garantiza que Necesidades, Estilo de vida, Metas y Disponible suman los ingresos del mes.
- 🟡 RF-9: CUANDO el usuario registra, edita o borra un movimiento, EL SISTEMA actualiza el Map y Money Flow al volver a la pantalla.
- ✅ RF-10: CUANDO el usuario tiene cuentas en más de una moneda, EL SISTEMA muestra un selector de moneda en Money Flow y en los reportes, con la principal preseleccionada.
- ✅ RF-11: MIENTRAS el modo privado está activo, EL SISTEMA muestra los montos del Map y de Money Flow como "•••".
- ✅ RF-12: EL SISTEMA muestra cada monto con su moneda: el símbolo, o el código cuando dos monedas del usuario comparten símbolo.
- ✅ RF-13: SI un nodo del Money Flow queda en cero, ENTONCES EL SISTEMA lo muestra igual, con su cero, y no lo esconde.
- ⚠️ RF-14: EL SISTEMA no muestra en el Map ni en Money Flow tarjetas de Presupuestos, Spending Pace ni Financial Forecast: esas funcionalidades no son de la V1.
- ✅ RF-15: SI la API falla al traer los datos, ENTONCES EL SISTEMA muestra el error con un botón para reintentar, y nunca un Map vacío con ceros.
- RF-16: EL SISTEMA no cuenta las transferencias entre cuentas de la misma moneda como ingreso ni como gasto.
- 🟡 RF-17: CUANDO el usuario toca el bloque de alguna moneda, EL SISTEMA la usa como filtro en Money Flow y en el historial.

## Requisitos no funcionales
- Velocidad: el Map abre con datos en menos de 1 segundo desde que la app está lista.
- Accesibilidad: cada dato del Map tiene etiqueta para lector de pantalla con su concepto y su moneda ("saldo disponible: mil doscientos treinta y cuatro bolivianos con cincuenta"); los nodos del Money Flow se leen como una lista jerárquica.
- Gráficos: el tipo de visual del Money Flow se define en los mockups (por ejemplo un diagrama Sankey) y se dibuja con `fl_chart` o `CustomPainter`.
- Idioma: textos en español (es-BO) desde los ARB. El nombre y el color de los grupos del Money Flow los define la app, no la API.

## Casos límite
- Mes sin movimientos: totales en cero y el texto de RF-5.
- Usuario sin ingresos registrados: Necesidades, Estilo de vida, Metas y Disponible muestran cero.
- Ingreso sin categoría: cae en el nodo Ingresos y no rompe la suma de RF-8.
- Transferencia entre cuentas de la misma moneda: no es ingreso ni gasto (RF-16).
- Gasto mayor que el ingreso del mes: Disponible queda negativo y se muestra en negativo.
- Usuario con una sola moneda: sin selector ni tarjetas de otras monedas.
- Moneda con cuentas pero sin movimientos: su tarjeta muestra el saldo y ceros en el resto.
- Dos monedas con el mismo símbolo: se muestran con su código.
- Categoría borrada por el usuario: sus movimientos pasan a "Sin categoría" y siguen sumando.

## Fuera de alcance
- Presupuestos y Spending Pace (V1.1). El Map no muestra esa tarjeta.
- Financial Forecast a 30, 60 y 90 días y What If?: fuera de la V1.
- Financial Insights y Financial Leaks: fuera de la V1. La app informa y no sugiere recortes.
- Tipos de cambio y equivalencias en la moneda principal.
- Elegir el mes que se muestra: el Map muestra siempre el mes en curso; el pasado vive en el historial (spec 002).

## Criterios de finalización
- Cada RF con al menos un test de widget o de integración en verde.
- Necesidades, Estilo de vida, Metas y Disponible suman los ingresos del mes (PRD §6.11).
- Abrir Necesidades o Estilo de vida muestra sus categorías con sus montos (PRD §6.11).
- Capturas de referencia (golden) del Map y de Money Flow con una y con dos monedas, en tema claro y oscuro.
- Flujos de Maestro en verde: abrir el Map, navegar a Money Flow y abrir una categoría.
- Demostración manual en iOS y Android.

## Estado de implementación (rama feat/MM-36-safe-to-spend)
- Solo el Map; Money Flow (RF-6 a RF-8, RF-10, RF-13) sigue por hacer (MM-26).
- MM-184: el Map usa la API (`GET /v1/balances`, `/v1/currencies`, `/v1/safe-to-spend`, `/v1/reports/position`, `/v1/accounts`, `/v1/forecast`). Las pestañas de monedas salen de `/v1/balances`: solo las monedas con cuentas activas. Los números del mockup "10 · Map" (`StaticMapRepository`) quedan solo para el modo demo.
- ✅ RF-1: al entrar (login u onboarding terminado) se abre el Map en `/home`, con la barra de cinco pestañas del mockup. Movimientos, Metas, Escenarios, Registrar, Ajustes y Avisos son "Disponible pronto".
- ✅ RF-2, RF-3: Safe to Spend destacado, con Ingresos, Gastos y Por pagar, por moneda y con la principal primero. Se sacó la pestaña "Todas" del mockup: sumaba monedas convertidas a Bs.
- ✅ Pedido de QA (2026-10-29): "Ahorrado" pasó a "Por pagar": los pagos fijos del periodo que faltan (`pending_recurring` de Safe to Spend), en rojo. El anillo suma un arco rojo con esa parte después del verde de lo libre. Tocar "Por pagar" abre los gastos fijos para registrarlos o corregirlos.
- 🔁 RF-4: por decisión del dueño del producto (2026-10-17), las otras monedas no van en tarjetas debajo del bloque principal sino en las pestañas de arriba, como el mockup. Cada pestaña muestra el Map de su moneda, y "Todas" las muestra una debajo de otra, sin sumarlas. Hay que corregir el RF.
- Vista "Todas": la última pestaña del selector muestra Safe to Spend y los totales del mes de cada moneda, uno debajo del otro y sin sumarlos. Reemplaza al "Todas" del mockup, que convertía todo a Bs.
- ✅ RF-5: sin movimientos en el mes, el Map pasa a la vista del mockup "10d · Map · sin datos": anillo punteado con "Bs —" y "Tu mapa está vacío", Efectivo y Tarjeta y "Completa tu mapa" con sus tres pasos (el ingreso y los gastos fijos salen de `GET /v1/onboarding`).
- Efectivo y Tarjeta, con o sin movimientos, debajo de Safe to Spend: dos bloques con la cuenta principal de cada tipo (`is_default`, o la primera) y cuántas más hay. Al tocar uno se despliegan las otras cuentas de ese tipo, con su saldo y "Ver todas las cuentas". Solo las cuentas de la moneda de la pestaña.
- Efectivo y Tarjeta usan `GET /v1/accounts`. En el modo demo, `--dart-define=MAP_EMPTY=true` muestra la vista vacía del mockup.
- 🟡 RF-9: se actualiza al deslizar hacia abajo; volver de Quick Add espera esa pantalla.
- ✅ RF-11, RF-12, RF-15: modo privado (también en las tarjetas nuevas), símbolo o código, y error con "Reintentar" en lugar de ceros en Safe to Spend. Las tarjetas de abajo se ocultan si su llamada falla: el Map no depende de ellas.
- ⚠️ RF-14: por decisión del dueño del producto (2026-10-17), el Map muestra Presupuestos, como el mockup "10 · Map"; Forecast se sacó el mismo día y sí cumple el RF. Presupuestos contradice este RF y el AGENTS.md (fuera de la V1): hay que corregir el RF o sacar las tarjetas.
- Diseño: vidrio líquido en toda la app desde el login, con un fondo de degradado azul celeste: cada página va sobre `GlassBackground` (lo pone el tema con `GlassPageTransitionsBuilder`), las tarjetas son `GlassCard` y los botones y chips usan blanco translúcido. También en tema oscuro.
- Todo lo del Map con datos que la API todavía no da se muestra con datos de muestra (`StaticMapRepository`): es solo visual hasta que el backend implemente sus endpoints.
- Debajo de Safe to Spend, en este orden: Efectivo y Tarjeta, Presupuestos (mockup "10 · Map") y Money Flow (Map web). Junto al título de Safe to Spend va el chip "Vas bien · quedan N días" del Map web.
- Endpoints que usa cada tarjeta. En el modo demo todas muestran los datos del mockup:
  - Presupuestos: `GET /v1/budgets?currency=XXX`. No existe; los presupuestos son V1.1.
  - Money Flow: `GET /v1/reports/money-flow?currency=XXX`. Planificado (spec 004 del backend).
- Pendiente: RF-17 (filtrar Money Flow y el historial por moneda) y capturas golden.


## Estado de implementación (MM-108 · Money Flow)
- ✅ RF-6, RF-8: la pantalla Money Flow (mockup "Money Flow") muestra Ingresos y sus cuatro nodos —Necesidades, Estilo de vida, Metas y Disponible— con el monto de `GET /v1/reports/money-flow` y una barra sobre el ingreso. La app no calcula ningún nodo: la API los hace sumar.
- ✅ RF-7: tocar Necesidades o Estilo de vida muestra sus categorías de mayor a menor (`/categories?group=`); las de categorías borradas salen juntas como "Sin categoría".
- ✅ RF-10: con más de una moneda, chips arriba con la principal preseleccionada; sin sumar monedas.
- ✅ RF-11, RF-12, RF-13: modo privado, símbolo o código, y los nodos en cero se muestran con su cero; un Disponible negativo va en rojo.
- 🟡 RF-17: la tarjeta de Money Flow del Map abre la pantalla en la moneda que se estaba viendo; falta el filtro del historial.
- fix(map): el Map lee Safe to Spend (`amount` y `breakdown`), la posición (`available_balance`) y Money Flow (`nodes`) como los devuelve `docs/api.md` de `develop`; antes esperaba los campos planos.
- Probado con `flutter test` (repositorio, nodos, grupos, moneda, modo privado y texto al 200 %).

## Estado de implementación (MM-148 · Money Flow como el mockup)
- ✅ RF-6: el recorrido es el Sankey del mockup: la barra de Ingresos a la izquierda y una banda por nodo hacia la derecha, tan ancha como su parte del ingreso, con el monto al lado. Una banda nunca es más fina que su nodo, así el texto al 200 % entra.
- ✅ RF-7: las categorías del grupo van en la grilla del mockup, cuatro por fila (dos con texto grande), con el ícono y el color de cada una del catálogo.
- La píldora "Oct ▾" del encabezado elige uno de los últimos doce meses (`period=YYYY-MM`); el mes en curso pide el periodo actual, como antes.
- Metas lleva a la pestaña Metas y Disponible a Safe to Spend.

## Pedido de QA (2026-10-30)
- ✅ El número del anillo es el **total** en las cuentas (`current_balance`), con la palabra "total"; antes era Safe to Spend ("libre"). Lo libre sigue siendo la parte verde y su desglose se abre al tocar el anillo.
- ✅ El anillo tiene dos colores: rojo, lo que falta pagar de los gastos fijos sobre el total (nunca menos del 6 % del anillo mientras haya algo, para que se vea), y verde, el resto de lo que tiene. Sin dinero en las cuentas, todo rojo. "Gastos" no tiene color propio en el anillo (se probó en naranja y se sacó a pedido, el mismo día).
- ✅ Arriba del Map, una tarjeta con los gastos fijos que vencen hoy o ya vencieron, cada uno con "Pagar", que pregunta con qué cuenta (efectivo o tarjeta, con su saldo). Desaparece al pagarlos.
- ✅ La tarjeta "En 30 días" también dice cuánto gasto del día a día descuenta la proyección (`variable_spending`), que antes no se veía y la hacía parecer una suma y resta de los fijos; y con poco historial avisa que la estimación mejora con más movimientos.
- [NECESITA ACLARACIÓN] Las notificaciones en el teléfono (push) no funcionan todavía: el backend deja los avisos en la campana, pero nadie los envía por FCM y la app no registra el dispositivo. Hace falta un proyecto de Firebase (google-services.json y la cuenta de servicio).

## Bug de QA (BUG-025, 2026-10-31)
- ✅ El chip del mes del Map abre los últimos 12 meses. Uno anterior muestra su resumen (ingresos, gastos, ahorrado y saldo al cierre, de `GET /v1/reports/position?period=AAAA-MM`) con "Ver los movimientos de {mes}", que abre Movimientos filtrado por ese mes, y "Volver a este mes". Safe to Spend, Por pagar y el Forecast son del mes actual, así que no se muestran en un mes pasado.

## Tickets

| RF | Ticket | Estado |
|---|---|---|
| RF-1 a RF-17 | MM-27 · FTR-012 Map (app en MM-80) y MM-23 · FTR-013 Money Flow (app en MM-108) | En curso |

## Dudas abiertas
- [NECESITA ACLARACIÓN] ¿Qué es exactamente "lo ahorrado" del Map: los aportes a metas del mes, el ahorro planificado, o los dos?
- Resuelto (2026-10-21): el Money Flow es un Sankey, como el mockup.
- [NECESITA ACLARACIÓN] ¿Un recurrente no registrado cuenta como gasto del mes en el Map, o solo entra cuando se registra?
- [NECESITA ACLARACIÓN] ¿El Map necesita navegación a meses anteriores, o el mes en curso y un acceso al historial alcanzan?
- Decisión (2026-10-17): las monedas se ven solo por las pestañas de arriba, con "Todas" al final, y no con tarjetas debajo del bloque principal como pide RF-4. El Map lleva Efectivo y Tarjeta con o sin movimientos.
- [NECESITA ACLARACIÓN] El contrato de `GET /v1/reports/position` no tiene ejemplo en `docs/api.md`. La app espera `currency`, `period`, `balance`, `income`, `expenses` y `saved`, todos como texto. Si el backend usa otros nombres, cambia solo `FinancialPosition.fromJson`.
- [NECESITA ACLARACIÓN] Listar cuentas (`GET /v1/accounts`) no tiene RF en el backend. La app espera la lista con los campos de `POST /v1/accounts` (`id`, `name`, `type`, `currency`, `current_balance`) más `last4` e `institution_short_name` ("BNB") para las tarjetas; sin el nombre corto muestra las tres primeras letras de la cuenta.
- [NECESITA ACLARACIÓN] La vista vacía muestra "Bs —" aunque la API pueda dar un Safe to Spend, como el mockup "10d". ¿Se queda así o muestra el número?
- Decisión (2026-10-17): el Map suma Presupuestos y Money Flow, a pedido del dueño del producto, tomando el mockup móvil y el web. Forecast, Metas y Últimos movimientos se probaron y se sacaron el mismo día: viven en sus pestañas.
- [NECESITA ACLARACIÓN] Contratos que la app asumió para las tarjetas nuevas; si el backend usa otros nombres, cambia solo el `fromJson` de cada modelo en `features/map/domain/map_models.dart`:
  - `budgets`: lista con `currency`, `category_name`, `category_icon`, `category_color`, `limit`, `spent` y `used_percent` (entero).
  - `money-flow`: `currency`, `period`, `income`, `needs`, `lifestyle`, `goals` y `available`, planos y no en una lista de nodos.
- [NECESITA ACLARACIÓN] Efectivo y Tarjeta necesitan `is_default` en la lista de `GET /v1/accounts` (ya viene en `POST /v1/accounts`). Sin él, la principal es la primera de la lista.
