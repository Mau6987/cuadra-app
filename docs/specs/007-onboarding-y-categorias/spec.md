# Spec 007 — Onboarding y categorías (app)

## Contexto y objetivo
El onboarding aparece una sola vez, en el primer inicio de sesión, y solo pide lo esencial para calcular Safe to Spend: la moneda principal, el efectivo y la tarjeta con su saldo, el ingreso mensual y los gastos recurrentes. Termina mostrando Ingresos, Comprometido y Safe to Spend. Junto con el onboarding, el usuario recibe sus categorías iniciales de gasto e ingreso, que puede editar, y la app propone la categoría de un movimiento a partir de la descripción. Corresponde a FTR-002, FTR-005 y FTR-031 y a las secciones 6.3 y 6.6 del PRD 1.5; la API está en la spec 007 del backend.

## Usuarios / actores
- Persona nueva, de 18 años o más, que acaba de registrarse en iOS o Android.
- Usuario que crea, edita o borra sus categorías de gasto e ingreso.

## Historias de usuario
- H1: Como persona nueva quiero que la app me pida solo lo indispensable para empezar a usarla.
- H2: Como persona nueva quiero registrar mi efectivo y mi tarjeta con su saldo para que la app sepa cuánto tengo.
- H3: Como persona nueva quiero que la app me diga cuánto puedo gastar desde el primer día.
- H4: Como usuario quiero tener categorías listas y poder crear las mías.
- H5: Como usuario quiero que la app me proponga la categoría cuando escribo algo que ya registré antes.

## Requisitos funcionales (criterios de aceptación en EARS)
- RF-1: CUANDO la persona termina su registro, EL SISTEMA muestra el onboarding y no lo vuelve a mostrar en los siguientes inicios de sesión.
- RF-2: CUANDO el usuario llega al paso 1, EL SISTEMA le pide su moneda principal, con Bs preseleccionado, y muestra "Puedes tener cuentas en otras monedas. MoneyMap no convierte entre ellas" (spec 002 RF-1).
- RF-3: CUANDO el usuario llega al paso 2, EL SISTEMA le pide su efectivo y su tarjeta con su saldo actual, y deja la primera cuenta como su cuenta por defecto.
- RF-4: SI el plan del usuario es el gratuito, ENTONCES EL SISTEMA ofrece una sola tarjeta en el paso 2 y no una segunda.
- RF-5: CUANDO el usuario llega al paso 3, EL SISTEMA le pide su ingreso mensual.
- RF-6: CUANDO el usuario llega al paso 4, EL SISTEMA le pide sus gastos recurrentes, con alquiler, servicios y transporte como ejemplos.
- RF-7: CUANDO el usuario termina el último paso, EL SISTEMA muestra "Tu MoneyMap está listo" con Ingresos, Comprometido y Safe to Spend del periodo.
- RF-8: CUANDO el usuario termina el onboarding, EL SISTEMA lo lleva al Map.
- RF-9: EL SISTEMA deja saltear los pasos 3 y 4 y completarlos después; MIENTRAS falten, los muestra como pendientes en Ajustes y Comprometido queda en cero.
- RF-10: SI el usuario abandona el onboarding a la mitad, ENTONCES EL SISTEMA lo retoma en el paso donde quedó la próxima vez.
- RF-11: SI guardar un paso falla, ENTONCES EL SISTEMA muestra el error, conserva lo que el usuario escribió y deja reintentar sin duplicar lo ya guardado.
- RF-12: CUANDO el usuario termina el paso 1, EL SISTEMA crea sus categorías iniciales de gasto e ingreso, con ícono y color.
- RF-13: EL SISTEMA agrupa cada categoría de gasto en Necesidades o Estilo de vida, sin subcategorías.
- RF-14: CUANDO el usuario abre la lista de categorías, EL SISTEMA muestra las de gasto y las de ingreso por separado, con su ícono y su color.
- RF-15: EL SISTEMA distingue las categorías de ingreso: salario, trabajo independiente o emprendimiento, y mesada familiar.
- RF-16: CUANDO el usuario crea, edita o borra una categoría, EL SISTEMA la guarda solo para él y la deja disponible al registrar movimientos.
- RF-17: SI el usuario intenta borrar una categoría que ya tiene movimientos, ENTONCES EL SISTEMA pide confirmarlo y avisa que esos movimientos quedarán como "Sin categoría", sin perderse.
- RF-18: CUANDO el usuario escribe una descripción que coincide con un movimiento suyo anterior, EL SISTEMA le propone la categoría de ese movimiento, con reglas y sin IA, y el usuario la acepta o la cambia.
- RF-19: SI el usuario elige una categoría de ingreso para un gasto o al revés, ENTONCES EL SISTEMA no la ofrece en la lista y lo explica.
- RF-20: EL SISTEMA no ofrece presupuestos, ahorro planificado ni metas durante el onboarding: se agregan después, desde sus propias pantallas.
- RF-21: MIENTRAS el modo privado está activo, EL SISTEMA muestra los montos del onboarding y del resultado como "•••".

## Requisitos no funcionales
- Velocidad: un usuario nuevo termina el onboarding y registra su primera transacción en menos de 5 minutos (PRD §6.3).
- Autocompletado del sistema: `AutofillHints` de nombre y teclado numérico para los montos.
- Accesibilidad: cada paso se anuncia con su número y su total ("paso 2 de 5"); los campos tienen etiqueta para lector de pantalla; el texto escala hasta 200 % sin cortar los botones.
- Idioma: textos en español (es-BO) desde los ARB. Los nombres y colores de las categorías iniciales se leen de los datos, no se escriben en el widget.

## Casos límite
- El usuario saltea el ingreso y los recurrentes: el resultado muestra Comprometido en cero y los pasos quedan pendientes en Ajustes.
- El usuario no tiene tarjeta: el paso 2 solo pide el efectivo.
- El usuario cierra la app en el paso 3: al volver, retoma ahí (RF-10).
- Doble toque en "Siguiente": el botón se deshabilita mientras espera la respuesta.
- Sin conexión al guardar un paso: se muestra el error, se conserva lo escrito y el reintento no duplica la cuenta.
- Categoría duplicada por nombre dentro del mismo tipo: se acepta, siempre que no choque con una de ingreso.
- El usuario borra todas sus categorías de gasto: al registrar un movimiento se le ofrece "Sin categoría" y el botón de crear una.
- Descripción con tildes o mayúsculas distintas ("netflix" y "Netflix"): la propuesta de categoría no distingue mayúsculas.
- Moneda sin decimales (CLP o PYG): el saldo inicial se pide sin decimales.

## Fuera de alcance
- El paso "¿Qué quieres lograr?" y la creación de la primera meta dentro del onboarding (PRD §6.3).
- Presupuestos y ahorro planificado durante el onboarding.
- Aprendizaje automático de categorías: queda en el backlog. La sugerencia es por reglas.
- Subcategorías: solo hay categorías.
- Iniciar sesión con Apple (ver dudas de la spec 001).

## Criterios de finalización
- Cada RF con al menos un test de widget o de integración en verde.
- Un usuario nuevo encuentra las categorías iniciales de gasto e ingreso, con ícono y color (PRD §6.6).
- Si registra "Netflix" en una categoría, la próxima vez que escriba "Netflix" la app le propone esa categoría (PRD §6.6).
- Solo hay categorías, sin subcategorías, y un gasto no se registra en una categoría de ingreso (PRD §6.6).
- Flujo de Maestro en verde: registro → onboarding → Map en iOS y Android.
- Capturas de referencia (golden) de los 5 pasos y de la lista de categorías, en tema claro y oscuro.
- Demostración manual: un usuario nuevo termina el onboarding y registra su primer movimiento en menos de 5 minutos.

## Estado de implementación (MM-112 · Categorías)
- ✅ RF-13 y RF-14: "Ajustes → Categorías" separa gastos e ingresos, y los gastos en Necesidades y Estilo de vida, cada una con su ícono y su color.
- ✅ RF-16: crear y editar con nombre, tipo, grupo, ícono y color (`POST` y `PATCH /v1/categories`); `category_name_taken` y `category_type_in_use` se explican y la hoja queda abierta.
- ✅ RF-17: borrar pide confirmar y avisa que los movimientos quedan como "Sin categoría" (`DELETE /v1/categories/{id}`); si un recurrente la usa (`category_in_use`), se explica.
- Fuera: la sugerencia de categoría al escribir (RF-18, con `GET /v1/transactions/category-suggestion` en Quick Add), RF-19 y los pasos saltados del onboarding en Ajustes (RF-9).

## Tickets

| RF | Ticket | Estado |
|---|---|---|
| RF-1 a RF-11, RF-20, RF-21 | MM-30 · FTR-002 Onboarding guiado (app en MM-79) | Cumplido |
| RF-12 a RF-19 | Categorías en MM-112 (Ajustes); ingresos en MM-28 · FTR-031 | Por hacer (RF-12 y RF-13 los resuelve la API) |

## Estado (MM-30)

| RF | Estado | Prueba |
|---|---|---|
| RF-1 | Cumplido: el registro y el login pasan por `/onboarding`, que va al Map si ya terminó. | `onboarding_flow_test.dart`, `login_screen_test.dart` |
| RF-2 | Cumplido: Bs preseleccionado (sugerido por el país) y el aviso de que no se convierte. | `RF-2 the country suggests…` |
| RF-3, RF-4 | Cumplido: efectivo primero (cuenta por defecto) y una sola tarjeta, con sus datos en "Tu tarjeta" o "Tarjeta personalizada" (mockups Onb-Tarjeta y Onb-Tarjeta-Manual); "Solo efectivo por ahora" la deja sin tarjeta; `plan_limit` se explica. "Guardar tarjeta" no envía nada: la tarjeta vuelve a "¿Dónde está tu dinero?", donde el efectivo se puede seguir escribiendo, y "Continuar" guarda el efectivo y después la tarjeta (MM-145). | `the whole flow…`, `a custom card needs…`, `"Solo efectivo por ahora"…`, `RF-4 the free plan limit…`, `the cash can be written after the card is filled` |
| RF-5, RF-6 | Cumplido: ingreso mensual y gastos fijos (alquiler, servicios, transporte y los que agregue). | `the whole flow…`, `a custom fixed expense…` |
| RF-7, RF-8 | Cumplido: "Your MoneyMap is ready" con Ingresos, Comprometido, Saldo y Safe to Spend; "Ir al Map". | `the whole flow…` |
| RF-9 | Cumplido como en el mockup: "Omitir ingreso y gastos" en "¿Cada cuánto planificas?" salta los dos pasos y va al resultado; en ingresos y gastos, "Continuar" sin montos no guarda nada. Falta mostrarlos como pendientes en Ajustes (no hay pantalla de Ajustes todavía). | `RF-9 "Omitir ingreso y gastos"…`, `RF-9 income and expenses left empty…` |
| RF-10 | Cumplido: `GET /v1/onboarding` decide el paso. | `RF-10 resumes…` |
| RF-11 | Cumplido: el error queda junto a los botones, se conserva lo escrito y el reintento solo envía lo que falta. | `RF-11 …` (3 pruebas) |
| RF-20 | Cumplido: "Metas después" y "Presupuestos después", sin pedirlos. | `the whole flow…` |
| RF-21 | Cumplido: montos como "•••" en modo privado. | `RF-21 private mode…` |

Validaciones (`domain/onboarding_validation.dart`): montos que no son número, de más de 15 dígitos enteros o en cero donde deben ser positivos; nombre del banco personalizado y de los gastos agregados (obligatorio, con largo máximo); últimos 4 dígitos obligatorios y exactos. El teclado solo deja escribir números y un separador, sin decimales en CLP o PYG. Cada error se muestra junto a su campo y se anuncia al lector de pantalla.

Pantallas: país (05a), moneda (05), cuentas (05b), tu tarjeta / tarjeta personalizada, periodo, ingreso (05c), gastos fijos (05d) y resultado (05f) de los mockups: siete pasos en la barra de progreso, con la tarjeta dentro del paso de cuentas.

Decisión (2026-10-16): se agrega "¿Cada cuánto planificas?" (semanal, quincenal o mensual) como en el mockup. Es el periodo financiero de Safe to Spend (spec 003, RF-7), no un presupuesto: por eso el subtítulo dice "Así calculamos cuánto te queda libre en cada periodo" y no "Así armamos tu presupuesto" como el mockup (RF-20).

- [NECESITA ACLARACIÓN] El periodo queda en la app y no se envía: según `docs/api.md`, `PUT /v1/me/settings` solo recibe `main_currency` y el periodo (`period_type`, `period_start_day`) está en "Endpoints planificados" para la spec 003. Cuando la API lo acepte, la app lo manda con esa misma llamada (`weekly`, `semi_monthly` o `monthly`, desde el lunes, el 1 y 15, o el 1). Tampoco `GET /v1/onboarding` dice si el periodo se eligió, así que al retomar se vuelve a preguntar.
- Contrato (2026-10-16): todas las llamadas del onboarding siguen `docs/api.md` del backend; `onboarding_incomplete` vuelve al paso que falta e `invalid_amount` y `validation_error` se explican.

Flujo de Maestro: `.maestro/onboarding.yaml` (modo demo, con `nuevo@demo.com`). No hay golden tests todavía.

## Bugs de QA (2026-10-30)
- ✅ BUG-032: cada gasto fijo elegido muestra cada cuánto se repite (por defecto cada mes) y cuándo vence (por defecto hoy, se cambia con el calendario). Se mandan como `frequency` y `start_date`, así el recordatorio sale en la fecha correcta. La fecha no es obligatoria: hoy ya es un vencimiento válido y no alarga el onboarding.
- ✅ BUG-052: "Guardar tarjeta" queda deshabilitado hasta que haya 4 dígitos; el campo avisa "Escribe los últimos 4 dígitos". El banco personalizado sigue siendo obligatorio cuando se elige esa opción.

## Bugs de QA (2026-10-31)
- ✅ BUG-008: "Nueva categoría" muestra cómo quedará (ícono y nombre con el color elegido) y el ícono elegido toma ese color. El botón "Guardar" sigue con el color de acento de la app, como el resto.
- ✅ BUG-009: elegir "Estilo de vida", incluso yendo y viniendo entre los grupos, guarda el grupo elegido al crear y al corregir (con tests). No se pudo reproducir en la app; si sigue pasando, hacen falta los pasos exactos y la versión.
- ✅ BUG-010 y BUG-011: el nombre de una categoría, de gasto o de ingreso, necesita letras o números y no lleva emojis (ya tiene su ícono); "Guardar" queda desactivado y se explica por qué (backend #121).

- ✅ BUG-023: una tarjeta del onboarding necesita su saldo escrito (0 también vale) y sus últimos 4 dígitos; con el saldo vacío "Agregar tarjeta" espera y lo explica, en vez de agregarla con Bs 0.

## Dudas abiertas
- Decidido en MM-30 (a confirmar): el ingreso mensual del paso 3 es un recurrente de ingreso mensual en la cuenta por defecto.
- [NECESITA ACLARACIÓN] Los mockups agregan un paso de país (05a) antes de la moneda; la spec cuenta 4 pasos y el resultado. Se hizo con el país: 6 segmentos en la barra ("Paso 1 de 6").
- [NECESITA ACLARACIÓN] Los títulos "Let's map your money." y "Your MoneyMap is ready" están en inglés en los mockups y en el PRD; RF-7 dice "Tu MoneyMap está listo". Se usó el del mockup.
- [NECESITA ACLARACIÓN] ¿El usuario puede volver a abrir el onboarding desde Ajustes si salteó pasos, o los completa uno por uno?
- [NECESITA ACLARACIÓN] Las 12 monedas iniciales son una decisión del equipo; ¿la lista está cerrada antes de la V1?
- [NECESITA ACLARACIÓN] Al borrar una categoría inicial, ¿desaparece para siempre o se puede restaurar desde Ajustes?
