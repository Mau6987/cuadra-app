# Spec 005 — Metas y Can I Afford It? (app)

## Contexto y objetivo
Dos pantallas que usan el motor de la spec 003. Las metas dejan al usuario apartar dinero hacia un objetivo concreto y ver a qué ritmo lo va a lograr. Can I Afford It? responde la pregunta "¿puedo permitirme esta compra?" con lo que realmente está disponible después de ingresos, gastos, pagos pendientes, ahorro y metas, y con el tiempo que falta para juntarla; muestra siempre los supuestos y sin decidir por el usuario. Las dos son estimaciones, no consejo financiero. Corresponde a FTR-010, FTR-018 y FTR-019 y a las secciones 6.12 y 6.13 del PRD 1.5; la API está en la spec 005 del backend.

## Usuarios / actores
- Usuario autenticado en iOS o Android, con al menos una cuenta.
- Usuario que quiere apartar dinero para un objetivo y saber si le alcanza para una compra.

## Historias de usuario
- H1: Como usuario quiero crear una meta con su monto objetivo y su fecha para saber hacia dónde voy.
- H2: Como usuario quiero registrar aportes a mi meta y ver cuánto llevo.
- H3: Como usuario quiero saber si al ritmo actual voy a llegar a mi meta y cuándo.
- H4: Como usuario quiero evaluar una compra antes de hacerla y ver cómo me deja.
- H5: Como usuario quiero que la app me muestre los supuestos y no me diga qué hacer.

## Requisitos funcionales (criterios de aceptación en EARS)
- ✅ RF-1: CUANDO el usuario crea una meta, EL SISTEMA pide nombre, monto objetivo, moneda, fecha objetivo y prioridad, y guarda la fecha completa (día, mes y año). El detalle muestra esa fecha completa, no solo el mes.
- ✅ RF-2: CUANDO el usuario abre una meta, EL SISTEMA muestra su avance con el monto actual sobre el objetivo y el porcentaje (por ejemplo "Fondo de emergencia Bs 2.500 / Bs 5.000 · 50%").
- ✅ RF-3: CUANDO el usuario registra un aporte a una meta, EL SISTEMA lo guarda con su fecha y actualiza el avance en el momento.
- ✅ RF-4: MIENTRAS una meta tenga aportes, EL SISTEMA calcula su aporte mensual promedio y estima la fecha de logro como la diferencia por lograr dividida entre ese promedio.
- ✅ RF-5: CUANDO el usuario abre una meta con aportes suficientes, EL SISTEMA muestra "Al ritmo actual, alcanzarás [nombre de la meta] en [mes y año]".
- ✅ RF-6: SI la meta todavía no tiene aportes, ENTONCES EL SISTEMA no muestra una fecha estimada y explica que hace falta un aporte para calcularla; SI ya tiene aportes pero la estimación queda a más de 100 años, ENTONCES explica que la fecha está muy lejos y que aporte más, en vez de decir que no hay aportes.
- ✅ RF-7: SI la fecha objetivo ya pasó y la meta no está cumplida, ENTONCES EL SISTEMA lo muestra como "Atrasada" con la nueva fecha estimada, sin juzgar al usuario.
- ✅ RF-8: CUANDO el usuario edita o borra una meta, EL SISTEMA lo pide confirmar y actualiza la lista; borrar una meta no borra los movimientos de las cuentas. SI la meta tiene saldo, ENTONCES no la borra: pide a qué cuenta vuelve el saldo, lo retira y después la borra (backend spec 005, RF-5 y `goal_has_saved`).
- ✅ RF-9: CUANDO el usuario tiene más de una moneda con metas, EL SISTEMA muestra las metas por moneda y nunca un total que las sume.
- RF-10: CUANDO el usuario abre Can I Afford It?, EL SISTEMA pide el monto de la compra y, opcionalmente, su categoría, y muestra el botón "Analizar".
- RF-11: CUANDO el usuario analiza una compra menor o igual a lo disponible, EL SISTEMA responde "Sí te alcanza" y muestra lo que quedaría después de todo, con el desglose del disponible: saldo de hoy, por pagar, ahorro planificado, metas, Safe to Spend, ingresos que faltan y gasto variable restante.
- RF-12: CUANDO el usuario analiza una compra mayor que lo disponible, EL SISTEMA muestra cuánto falta y, como información, cuánto saldría de cada meta afectada y cuántos meses retrasa cada una.
- RF-13: SI el sobrante mensual es positivo, ENTONCES EL SISTEMA estima en qué mes podría hacerse y dibuja una curva con el saldo proyectado hasta esa fecha; si es cero o negativo, explica que con los ingresos y gastos actuales no se junta.
- RF-14: CUANDO el usuario analiza una compra en otra moneda distinta de la principal, EL SISTEMA calcula en esa moneda y no convierte.
- RF-15: EL SISTEMA muestra junto al resultado los supuestos en una tabla "Al mes" (ingresos, gastos, metas, ahorro y sobrante) y el periodo, y en ninguna pantalla dice "te recomiendo", "deberías" ni "no puedes".
- RF-16: CUANDO el usuario analiza una compra, EL SISTEMA no guarda el resultado: al salir de la pantalla no queda registro.
- RF-17: MIENTRAS el modo privado está activo, EL SISTEMA muestra los montos de metas y de Can I Afford It? como "•••".
- RF-18: SI la API falla al analizar, ENTONCES EL SISTEMA muestra el error con un botón para reintentar y conserva el monto escrito.
- ✅ RF-19: CUANDO el usuario aporta a una meta, EL SISTEMA le pide de qué cuenta de la moneda de la meta sale el dinero, y esa cuenta baja en lo aportado (backend spec 005, RF-21).
- ✅ RF-20: CUANDO la meta tiene dinero acumulado, EL SISTEMA ofrece "Retirar": pide el monto, como máximo lo acumulado, y la cuenta a donde vuelve, que sube en lo retirado (backend spec 005, RF-20). SI el retiro la deja por debajo del objetivo, la meta vuelve a mostrarse activa y a estimar su fecha (backend spec 005, RF-7).

## Requisitos no funcionales
- Exactitud: `Money` (`Decimal` + moneda) en todo; nunca `double`.
- Velocidad: el análisis de Can I Afford It? responde en menos de 300 ms desde que el usuario pulsa "Analizar".
- Accesibilidad: cada monto con su etiqueta y su moneda; la barra de avance de una meta se lee como porcentaje en el lector de pantalla.
- Idioma: textos en español (es-BO) desde los ARB. El tono nunca juzga al usuario.
- Las metas no tienen cuenta vinculada: la moneda es una propiedad de la meta.

## Casos límite
- Meta sin aportes: sin fecha estimada, y se explica por qué (RF-6).
- Meta cumplida al 100 %: se muestra como cumplida y deja de estimar fecha; si un retiro la deja por debajo, vuelve a activa.
- Meta con saldo y borrado: no se borra hasta retirar todo a una cuenta; el diálogo pide la cuenta y ofrece "Retirar y borrar".
- Meta con aportes irregulares: el promedio usa los meses con aporte, no los meses calendario.
- Meta con fecha objetivo pasada: "Atrasada" (RF-7).
- Compra exactamente igual a lo disponible: se permite y lo que queda después es cero.
- Compra en una moneda en la que el usuario no tiene cuentas: se calcula igual, informando que no hay cuentas en esa moneda.
- Disponible negativo: cualquier compra muestra "Todavía no te alcanza" y, si hay sobrante mensual, el mes estimado.
- Usuario sin metas: una compra mayor al disponible no muestra impacto en metas y estima el mes con el sobrante mensual.
- Sobrante mensual cero o negativo: no se muestra una fecha y se explica por qué.
- Monto con punto en lugar de coma pegado desde otro lugar ("20.50"): se interpreta como 20,50.
- Sin conexión al analizar: se muestra el error y se conserva lo escrito (RF-18).

## Fuera de alcance
- Presupuestos por categoría y Spending Pace (V1.1). Can I Afford It? no compara contra un presupuesto de categoría.
- What If? y el Financial Forecast a 30, 60 y 90 días: están en la spec 010.
- La app no sugiere recortes de gastos ni evalúa si la compra es buena o mala.

## Criterios de finalización
- Cada RF con al menos un test de widget o de integración en verde.
- Una meta de Bs 5.000 con Bs 2.500 ahorrados muestra 50 % de avance (PRD §6.12).
- Con un aporte promedio de Bs 500 al mes, Goal Forecast estima 5 meses para esa meta (PRD §6.12).
- Con un Safe to Spend de Bs 1.000 y sin ingresos pendientes ni gasto variable, una compra de Bs 800 responde "Sí te alcanza" y muestra que quedan Bs 200.
- Un sueldo que falta llegar en el periodo suma al disponible y puede convertir un "todavía no" en "sí".
- Sin metas, una compra mayor al disponible muestra el mes estimado con el sobrante mensual.
- El impacto en metas se muestra como información, nunca como la forma de pagar.
- El resultado muestra los supuestos usados (periodo, ingresos, gastos, metas, ahorro y sobrante) y no decide por el usuario (PRD §6.13).
- Capturas de referencia (golden) de la lista de metas, el detalle de una meta y el análisis de una compra, en tema claro y oscuro.
- Demostración manual en iOS y Android.

## Estado de implementación (MM-109 · Metas, Nueva meta y Meta)
- ✅ RF-1: "Nueva meta" pide nombre, monto objetivo, moneda (la principal preseleccionada), fecha objetivo opcional y prioridad, y la guarda con `POST /v1/goals`. `409 plan_limit` explica que el plan no permite más metas activas y conserva lo escrito.
- ✅ RF-2: la meta muestra su porcentaje, lo ahorrado y el objetivo ("Bs 2.500 de Bs 5.000 · 50%"), con los montos y el avance de la API.
- ✅ RF-3: "Aportar" registra el aporte de hoy con `POST /v1/goals/{id}/contributions` e `Idempotency-Key`, y el avance se actualiza al volver; el Map también se vuelve a pedir (Safe to Spend cuenta los aportes del periodo).
- ✅ RF-8: editar corrige nombre, objetivo, fecha y prioridad (la moneda no cambia); borrar pide confirmar. Si la meta tiene saldo, el diálogo pide la cuenta a la que vuelve, ofrece "Retirar y borrar" y solo borra después del retiro; la API responde `goal_has_saved` si se intenta borrar con saldo (BUG-055).
- ✅ RF-19, RF-20 (bugs de QA, 2026-10-29): la hoja de "Aportar" y la de "Retirar" son la misma, con chips de las cuentas en la moneda de la meta (la predeterminada elegida). Sin cuentas en esa moneda ofrece crear una. Un retiro mayor que lo acumulado se avisa y no se envía; la API responde `goal_insufficient` si igual llega. Después se vuelven a pedir las metas, las cuentas y el Map.
- ✅ RF-9: la lista agrupa por moneda, la principal primero, sin totales que sumen monedas.
- 🟡 RF-17: los montos de las metas usan `MoneyText` y se ocultan en modo privado; Can I Afford It? queda fuera.
- Fuera: Goal Forecast (RF-4 a RF-7). `GET /v1/goals` no trae la fecha estimada ni el historial de aportes, y calcular el promedio en la app sería lógica de negocio fuera de la API. Tampoco "Simular" ni el aporte mensual del mockup.
- Prioridad (MM-147): como el mockup "Nueva meta", Alta, Media y Baja, que se guardan como 1, 3 y 5; una meta con 2 o 4 se muestra en la más cercana y lo conserva hasta que se cambie.
- Probado con `flutter test` (repositorio, lista por moneda, alta, límite del plan, aporte, edición, borrado, error con reintento y texto al 200 %).

## Estado de implementación (MM-110 · Can I Afford It?)
- ✅ RF-10: la pestaña "Escenarios" pide el precio y, opcional, una categoría de gasto; "Analizar" se habilita con un monto válido y llama a `POST /v1/affordability-checks`.
- ✅ RF-11 a RF-13: la app muestra lo que responde la API (`affordable`, `not_yet`): el desglose del disponible (saldo, por pagar, ahorro, metas, Safe to Spend, ingresos y gasto variable), lo que queda o cuánto falta, el mes estimado y una curva con el saldo proyectado. Las metas se muestran como información.
- ✅ RF-14: la moneda se elige entre Mis monedas y la consulta va en esa moneda, sin convertir. Decidido el 2026-10-23: como las metas y los presupuestos, no se ofrece una moneda que el usuario no agregó.
- ✅ RF-15: debajo del resultado va la tabla "Al mes" (ingresos, gastos, metas, ahorro y sobrante) y "Es una estimación, no un consejo"; ningún texto decide por el usuario.
- ✅ RF-16: el resultado vive solo en la pantalla; al salir de la pestaña no queda.
- ✅ RF-17: los montos del resultado se ocultan en modo privado, también dentro de las frases.
- ✅ RF-18: si la API falla, "Reintentar" repite la consulta y el precio queda escrito.
- What If? se muestra en el selector pero avisa que llega pronto (V1.1, sin endpoint).
- Probado con `flutter test` (contrato del repositorio, la tarjeta del resultado y la pantalla, también con texto al 200 %).
- Pedido de QA (2026-10-30): el veredicto pasa a dos (`affordable` / `not_yet`); el disponible incluye los ingresos que faltan llegar y resta el gasto variable que falta gastar; el tiempo sale del sobrante mensual real. Cambia el PRD §6.13 y la spec 005 del backend. Pendiente: actualizar el mockup "Afford-Excede" con esta jerarquía.

## Bugs de QA (2026-10-30)
- ✅ BUG-030: "Nueva meta" y "Editar meta" avisan "Ya tienes una meta con ese nombre" (sin distinguir mayúsculas ni espacios) y no dejan guardar. La API responde `goal_name_taken` (backend #103).
- ✅ BUG-026 (revisado): aportar pide la cuenta, con su saldo, y no deja pasar el saldo (#82; la API lo frena con `account_insufficient` desde el backend #101).
- ✅ BUG-046: la fecha objetivo se guarda completa y el detalle muestra el día ("31 dic 2026"), no solo "Dic 26". Si hay aportes pero la estimación de la API queda en null (más de 100 años), el detalle dice que la fecha está muy lejos y que aporte más, en vez de "Haz un aporte".
- ✅ BUG-051: una meta cumplida que recibe un retiro por debajo del objetivo vuelve a activa y a estimar la fecha (backend migración 0022).
- ✅ BUG-055: borrar una meta con saldo ya no pierde el dinero; pide la cuenta, retira todo y después borra (backend `goal_has_saved`).

## Bugs de QA (2026-10-31)
- ✅ BUG-006: el nombre de una meta necesita letras o números; "🏠" o "-" solos muestran "Escribe un nombre con letras o números…" y no se guarda (backend #121).

## Tickets

| RF | Ticket | Estado |
|---|---|---|
| RF-1 a RF-9 | MM-36 · FTR-018 Metas y MM-37 · FTR-019 Goal Forecast (app en MM-109) | Por hacer |
| RF-10 a RF-18 | MM-35 · FTR-010 Can I Afford It? (app en MM-110) | En revisión |

## Dudas abiertas
- [NECESITA ACLARACIÓN] ¿El aporte mensual promedio se calcula sobre los meses con aporte o sobre todos los meses desde que se creó la meta?
- [NECESITA ACLARACIÓN] ¿Las metas archivadas o cumplidas siguen apareciendo en la lista por defecto?
- [NECESITA ACLARACIÓN] En la información de metas, si una compra afecta varias, ¿se reparte proporcionalmente entre ellas o se toma por prioridad? Hoy se informa por prioridad.
- [NECESITA ACLARACIÓN] ¿La prioridad de una meta es un número del 1 al 5, un orden manual, o solo alta, media y baja?
