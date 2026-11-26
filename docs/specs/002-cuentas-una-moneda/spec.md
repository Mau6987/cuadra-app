# Spec 002 — Cuentas y movimientos en una sola moneda (app)

## Contexto y objetivo
En MoneyMap cada cuenta tiene una sola moneda y la app nunca convierte: no hay tipo de cambio, no se pasan dólares a bolivianos y no se suman monedas distintas. La app tiene que hacer esto evidente y cómodo: el usuario elige la moneda una vez, al crear la cuenta; después registra montos sin pensar en monedas y ve un total por cada moneda. Esta spec cubre la moneda principal en el onboarding, el alta de cuentas, Quick Add, las transferencias, los totales del Map, los selectores de moneda de los reportes, Mis monedas y el caso del registro por voz que menciona otra moneda. Corresponde a FTR-003, FTR-004, FTR-006, FTR-007 y FTR-012 y a las secciones 6.4, 6.5 y 6.7 del PRD 1.4; la API está en la spec 002 del backend.

## Usuarios / actores
- Usuario autenticado en iOS, Android o web.
- Usuario que maneja una sola moneda (la mayoría) y usuario que maneja dos o más (Bs y USD).

## Historias de usuario
- H1: Como usuario nuevo quiero elegir mi moneda principal al empezar para que todo se muestre primero en ella.
- H2: Como usuario quiero crear una cuenta eligiendo su moneda una sola vez.
- H3: Como usuario quiero registrar un gasto escribiendo solo el monto y ver en qué moneda queda.
- H4: Como usuario quiero pasar dinero de una cuenta a otra de la misma moneda, como un retiro de cajero o el pago de la tarjeta.
- H5: Como usuario con Bs y USD quiero ver cuánto tengo en cada moneda por separado.
- H6: Como usuario quiero ver Safe to Spend, Money Flow y Money Story de mi moneda principal y poder cambiar a otra moneda.

## Requisitos funcionales (criterios de aceptación en EARS)
- RF-1: CUANDO el usuario llega al primer paso del onboarding, EL SISTEMA le pide su moneda principal con Bs (BOB) preseleccionado y muestra "Puedes tener cuentas en otras monedas. MoneyMap no convierte entre ellas".
- ✅ RF-2: CUANDO el usuario crea una cuenta, EL SISTEMA muestra el selector de moneda con la moneda principal preseleccionada, luego Mis monedas y luego el resto del catálogo activo, con buscador por código o nombre.
- 🟡 RF-3: SI el plan del usuario no permite otra tarjeta, ENTONCES EL SISTEMA muestra "Tu plan permite N tarjeta(s)" con un botón a los planes, en lugar de guardar la cuenta.
- ✅ RF-4: CUANDO el usuario registra un gasto o un ingreso en Quick Add, EL SISTEMA no muestra selector de moneda: junto al monto muestra el símbolo de la cuenta elegida y lo cambia si el usuario cambia de cuenta.
- ✅ RF-5: CUANDO el usuario escribe un monto, EL SISTEMA acepta tantos decimales como tiene la moneda de la cuenta (2 en BOB y USD, ninguno en CLP o PYG) y usa la coma como separador decimal en es-BO.
- ✅ RF-6: CUANDO el usuario edita un movimiento, EL SISTEMA solo ofrece cuentas de la misma moneda; si quiere otra moneda, explica "Para usar otra moneda, borra este movimiento y regístralo en una cuenta de esa moneda".
- RF-7: CUANDO el usuario elige la cuenta de origen de una transferencia, EL SISTEMA solo ofrece como destino sus cuentas activas de la misma moneda; SI no tiene ninguna, ENTONCES muestra "No tienes otra cuenta en USD" con un botón para crearla.
- RF-8: CUANDO el usuario abre el Map, EL SISTEMA muestra el total de la moneda principal (tengo, debo, neto) y debajo una tarjeta por cada otra moneda con cuentas, nunca un total que las sume.
- RF-9: CUANDO el usuario abre Safe to Spend, Money Flow, Money Story o Can I Afford It?, EL SISTEMA muestra la moneda principal y, si el usuario tiene cuentas en otras monedas, un selector para cambiar de moneda.
- RF-10: EL SISTEMA muestra cada monto con su moneda (Bs 1.234,50; USD 20,00 si el usuario también tiene otra moneda con símbolo $).
- ✅ RF-11: CUANDO un dictado dice otra moneda ("gasté 20 dólares") y el usuario tiene una cuenta en esa moneda, EL SISTEMA preselecciona esa cuenta en la confirmación.
- ✅ RF-12: SI el dictado dice otra moneda y el usuario no tiene cuentas en ella, ENTONCES EL SISTEMA pregunta "No tienes una cuenta en USD. ¿Crear una o registrarlo en otra cuenta?"; si elige otra cuenta, deja el monto vacío para que escriba lo que realmente pagó en esa moneda.
- RF-13: CUANDO el usuario cambia la moneda principal en Ajustes, EL SISTEMA confirma con "Tus montos no cambian: solo cambia qué moneda ves primero".
- RF-14: CUANDO el usuario abre Mis monedas, EL SISTEMA deja agregar monedas del catálogo y quitar las demás; MIENTRAS una moneda sea la principal o tenga cuentas activas, muestra el botón de quitar deshabilitado con el motivo.
- ✅ RF-15: CUANDO el usuario intenta cambiar la moneda de una cuenta que ya tiene movimientos, EL SISTEMA muestra que no se puede y ofrece crear otra cuenta; MIENTRAS la cuenta no tenga movimientos, deja corregirla.
- RF-16: SI la API responde `currency_mismatch`, `transfer_currency_mismatch` o `account_currency_locked`, ENTONCES EL SISTEMA muestra su mensaje en español y conserva lo que el usuario escribió.
- RF-17: EL SISTEMA no muestra en ninguna pantalla tipos de cambio, equivalencias en otra moneda ni totales que sumen monedas distintas.

## Requisitos no funcionales
- Velocidad: Quick Add registra un gasto en menos de 10 segundos desde que se abre.
- Exactitud: todo monto se maneja como `Money` (`Decimal` + moneda); nunca `double`. Lo que muestra la app es lo que devolvió la API.
- Accesibilidad: los lectores de pantalla leen el monto con su moneda ("mil doscientos treinta y cuatro bolivianos con cincuenta"); los selectores de moneda se operan con teclado y lector.
- Modo privado (spec 001): los totales por moneda también se ocultan.
- Idioma: textos en español (es-BO) desde los ARB.

## Casos límite
- Usuario con una sola moneda: la app no muestra selectores de moneda en ningún reporte.
- Una moneda de Mis monedas sin cuentas: no aparece en el Map.
- Moneda desactivada por el equipo: no aparece al crear cuentas, pero la cuenta que ya existe en esa moneda sigue funcionando y se muestra normal.
- Dos monedas con el mismo símbolo ($ de USD y de ARS): se muestran con su código.
- Tarjeta de crédito pagada de más: su saldo queda positivo y se muestra como saldo a favor, no como deuda.
- Sin conexión al guardar un gasto: se muestra el error, el formulario conserva los datos y el reintento no duplica el gasto.
- Monto con punto en lugar de coma pegado desde otro lugar ("20.50"): se interpreta como 20,50.

## Fuera de alcance
- Calculadora o conversor de monedas, equivalencias y cambio de divisas.
- Cuentas bancarias, billeteras, QR y cuentas con varias monedas.
- Presupuestos y Spending Pace (V1.1).

## Criterios de finalización
- Cada RF con al menos un test de widget o de integración en verde.
- Flujos de Maestro en verde: crear cuentas en Bs y en USD; gasto en cada una; transferencia en Bs; intento de transferir de USD a Bs sin destino posible; Map con un total por moneda.
- Capturas de referencia (golden) del Map con una y con dos monedas, en tema claro y oscuro.
- Demostración manual en iOS y Android.

## Estado de implementación (MM-52 · alta y edición de cuenta)
- ✅ RF-2: "Nueva cuenta" (mockup "Nueva cuenta") abre con la moneda principal; el selector muestra la principal, Mis monedas y el resto del catálogo activo, con buscador por código o nombre. Las monedas desactivadas no se ofrecen.
- 🟡 RF-3: `409 plan_limit` muestra "Tu plan no permite más tarjetas" con "Ver planes" (todavía "Disponible pronto") y no guarda. El error no trae el número de tarjetas del plan, así que no se muestra "N tarjeta(s)".
- ✅ RF-15: al editar se corrige el nombre y la moneda; si la cuenta ya se usó, `409 account_currency_locked` explica que no se puede y ofrece "Crear otra cuenta".
- ✅ RF-10, RF-17 en Cuentas: cada saldo con su símbolo (o su código si se repite) y agrupado por moneda, sin el total "Consolidado · USD" ni el "≈ $172" del mockup: los dos suman o convierten monedas.
- RF-16 en Cuentas: los errores muestran su texto y el formulario conserva lo escrito.
- Las tarjetas ofrecen los bancos del país cuya moneda local es la de la cuenta (`GET /v1/countries` + `GET /v1/institutions`); los últimos 4 son obligatorios y el banco es obligatorio cuando ese catálogo tiene opciones. Una tarjeta personalizada, en una moneda sin catálogo, puede no tener banco, pero nunca queda sin últimos 4 (backend spec 002, RF-3).
- Probado con `flutter test` (datos, validación y pantallas, también con texto al 200 % en un teléfono chico).
- [NECESITA ACLARACIÓN] ¿El mockup "Cuentas" cambia para sacar el consolidado y la equivalencia? Contradicen RF-17 y la constitución §2.
- [NECESITA ACLARACIÓN] Archivar una cuenta ("Archivadas (1)" en el mockup) no tiene endpoint ni RF.

## Estado de implementación (MM-53 · Quick Add)
- ✅ RF-4: Quick Add (mockup "Registrar · Quick Add") no tiene selector de moneda: junto al monto va el símbolo de la cuenta elegida y su código, y cambian al tocar otra cuenta. Empieza en la cuenta por defecto.
- ✅ RF-5: el teclado acepta solo los decimales de la moneda de la cuenta, con coma; en CLP o PYG la coma no aparece, y al pasar a una cuenta sin decimales se recortan los que sobran.
- Gasto o Ingreso: cada uno muestra solo sus categorías (spec 007, RF-19); las cuatro primeras y "Más" con el resto.
- Sin conexión, el formulario conserva el monto, la categoría y la cuenta, y el reintento usa el mismo `Idempotency-Key`: la API no registra el gasto dos veces.
- Después de guardar se vuelve a pedir el Map y las cuentas (spec 003, RF-7; spec 004, RF-9).
- Fuera: transferencias (RF-7, otra pantalla), "Repetir" (recurrente), dictado y escaneo del mockup (tickets MM-58 y MM-123), y la descripción del movimiento (se edita en Movimientos).
- Probado con `flutter test` (teclado, cuerpo del POST, clave de idempotencia y pantalla, también con texto al 200 %). El tiempo de menos de 10 segundos no se midió en un dispositivo.

## Estado de implementación (MM-107 · Movimientos, detalle y filtros)
- La pestaña Movimientos (mockup "Movimientos") muestra el historial de `GET /v1/transactions` por día ("Hoy", "Ayer" y la fecha), del más reciente al más viejo, de a 50 con "Ver más" (el cursor de la API se devuelve tal cual). Los gastos van en coral con "−", los ingresos en verde con "+" y las transferencias con "origen → destino".
- Filtros: "Todo · Gastos · Ingresos" sobre lo cargado y la cuenta, que se pide a la API (`account_id`); con una cuenta elegida, una transferencia que llega a ella se muestra como dinero que entra.
- ✅ RF-6: el detalle (mockup "Detalle de movimiento") corrige categoría (solo del mismo tipo), cuenta (solo de la misma moneda, con el texto de RF-6), fecha, descripción y monto, y manda solo lo que cambió. Borrar pide confirmación y usa `DELETE /v1/transactions/{id}`.
- Después de corregir o borrar se vuelven a pedir las cuentas, el Map y el historial.
- Fuera: las transferencias todavía no se abren en el detalle; "Recurrente" y "Agregar nota" del mockup (la nota es la descripción).
- [NECESITA ACLARACIÓN] El mockup "Filtros" filtra por fecha, categoría, monto, método y moneda, pero `GET /v1/transactions` solo filtra por cuenta. Filtrarlo en la app sobre páginas parciales daría resultados incompletos: hace falta que la API reciba esos filtros.
- [NECESITA ACLARACIÓN] El historial no tiene RF en esta spec (sí en la del backend, RF-26 y RF-27): conviene sumarlo.
- Probado con `flutter test` (repositorio, páginas, filtros, edición, borrado y texto al 200 %).

## Estado de implementación (MM-157 · varias monedas y filtros según el periodo)
- Filtros de Movimientos según el periodo financiero: la hoja "Filtros" suma "Esta semana / Semana anterior", "Esta quincena / Quincena anterior" o "Este periodo / Periodo anterior", según el periodo del usuario. El periodo actual sale de `period_starts_on` y `period_ends_on` de Safe to Spend (moneda principal) y el tipo, de su largo (7 días, unos 15 o un mes); el anterior se calcula en días, nunca en montos. Si el periodo es un mes calendario no se repite: ya están "Este mes" y "Mes pasado".
- Con cuentas en varias monedas, el filtro por cuenta muestra la moneda ("Efectivo · BOB", "Efectivo · USD").
- Revisión pantalla por pantalla con varias monedas y varias cuentas por moneda:

| Pantalla | Qué moneda se ve primero | Cómo se cambia | Suma monedas |
|---|---|---|---|
| Map | La principal | Pestañas por moneda y "Todas", una debajo de otra | No |
| Safe to Spend | La del Map | Abre en la moneda de la pestaña | No |
| Movimientos | Cada movimiento con la suya | Filtro por cuenta, con su moneda | No (no hay totales) |
| Quick Add | La de la cuenta elegida | Cambiando de cuenta | No |
| Money Flow | La del Map | Chips de moneda | No |
| Money Story | La principal | Selector de moneda | No |
| Metas | Agrupadas, la principal primero | — | No |
| Can I Afford It? | La principal | Botón de moneda | No |

- [NECESITA ACLARACIÓN] La API no devuelve `period_type` (solo se guarda con `PUT /v1/me/settings`): la app lo deduce del largo del periodo. Hace falta un `GET /v1/me/settings` o que Safe to Spend lo incluya.
- [NECESITA ACLARACIÓN] Money Flow y Money Story solo aceptan meses (`period=YYYY-MM`): para semanal o quincenal haría falta que el back acepte el periodo (`from` y `to` o el número de periodo). Queda para el back.
- [NECESITA ACLARACIÓN] `GET /v1/transactions` no filtra por moneda: con varias cuentas por moneda no se puede pedir "solo USD" sin filtrar en la app sobre páginas parciales.

## Bugs de QA (2026-10-30)
- ✅ BUG-029: "Transferir" muestra el saldo de cada cuenta de origen y no deja transferir más de lo que tiene: avisa "La cuenta no tiene saldo suficiente" y no habilita "Transferir". Si igual llega, la API responde `account_insufficient` (backend #103).
- ✅ BUG-052: crear una tarjeta exige los últimos 4 dígitos y, cuando la moneda tiene catálogo de bancos, la entidad financiera. El banco se limpia al cambiar de moneda y la API también rechaza una tarjeta sin `last4`.

- ✅ BUG-024 (decisión del 2026-10-31): Registrar no guarda un gasto mayor que el saldo de la cuenta elegida ("La cuenta no tiene saldo suficiente"); un ingreso no tiene límite. [NECESITA ACLARACIÓN] El backend todavía acepta ese gasto (la web puede registrarlo); falta decidir si también lo frena.

## Tickets

| RF | Ticket | Estado |
|---|---|---|
| RF-1 a RF-7, RF-10, RF-15 a RF-17 | MM-26 · FTR-003 Gestión multicuenta (app en MM-52, MM-53 y MM-107) | RF-2, RF-3, RF-15 en MM-52; RF-4, RF-5 en MM-53; RF-6 en MM-107; RF-7 y RF-16 (transferencias) en MM-151 |
| RF-8, RF-9 | MM-27 · FTR-012 Financial Position (Map) y MM-23 · FTR-013 Money Flow | Por hacer |
| RF-11, RF-12 | MM-40 · FTR-007 Registro por voz con IA | Hecho (spec 011) |
| RF-13, RF-14 | MM-33 · FTR-024 Ajustes de cuenta, moneda y preferencias | En MM-153: "Moneda y ahorro" en Ajustes |

## Dudas abiertas
- [NECESITA ACLARACIÓN] Si el usuario cambió dólares por bolivianos fuera de la app, ¿cómo lo registra? Hoy no hay forma; ¿un "ajuste de saldo" que no cuente en los reportes?
- [NECESITA ACLARACIÓN] Money Story: ¿solo la de la moneda principal o una por moneda con selector?
- [NECESITA ACLARACIÓN] Diseño del selector de moneda en reportes: chips sobre el gráfico o menú en el encabezado.
