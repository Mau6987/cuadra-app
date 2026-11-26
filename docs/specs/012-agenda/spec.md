# Spec 012 — Agenda (app)

## Contexto y objetivo
La Agenda es la pestaña nueva de la app: calendario mensual, vista de día por
horas, lista de eventos agrupada por día, alta y detalle de actividades con
recordatorio y repetición, filtros, sincronización con Google Calendar
(marcador) y su pantalla de configuración. Sale de los 8 mockups del pedido
del 2026-11-09. Habla con la spec 014 del backend (`/v1/agenda/events`).

Los pagos fijos se muestran como eventos de solo lectura con el chip "Pagos",
leyendo `GET /v1/recurring-rules` (spec 003). No hay entidad "deudas": ese chip
no entra en esta fase.

## Usuarios / actores
- Usuario autenticado en iOS o Android.

## Historias de usuario
- H1: Como usuario quiero ver mi mes en un calendario con puntos en los días
  que tienen eventos y la lista de próximos eventos.
- H2: Como usuario quiero ver un día en una línea de horas para ver cómo se
  reparte.
- H3: Como usuario quiero crear una actividad eligiendo tipo, fecha, hora,
  repetición y recordatorio.
- H4: Como usuario quiero editar o borrar una actividad desde su detalle.
- H5: Como usuario quiero filtrar por tipo de actividad y calendario.
- H6: Como usuario quiero elegir si la agenda abre en lista o en calendario y
  con cuánto tiempo de antelación me avisa.

## Requisitos funcionales (criterios de aceptación en EARS)
- RF-1: CUANDO el usuario toca la pestaña Agenda, EL SISTEMA abre la Agenda
  con la vista guardada en preferencias (`agenda_view`: `list` por defecto).
- RF-2: CUANDO la vista es lista, EL SISTEMA agrupa los eventos por "Hoy",
  "Mañana" y la fecha, con chips `Todo`, `Actividades` y `Pagos`; "Pagos"
  muestra los gastos fijos de `GET /v1/recurring-rules` como filas de solo
  lectura que abren su detalle.
- RF-3: CUANDO la vista es calendario, EL SISTEMA muestra el mes con el
  encabezado "Octubre 2026", flechas para cambiar de mes, el día de inicio de
  semana de `week_starts_on`, un punto por día con eventos, y debajo
  "Próximos eventos" con "Ver todos".
- RF-4: CUANDO el usuario toca un día del calendario, EL SISTEMA abre la vista
  de ese día con una línea de horas (08:00 a 20:00) y los eventos
  posicionados; al tocar un evento va a su detalle.
- RF-5: CUANDO el usuario toca el "+" del formulario o el botón "Crear
  Actividad", EL SISTEMA muestra "Nueva Actividad" con el segmento
  `Actividad|Recordatorio`, la grilla de tipos (Programar un pago*, Deporte,
  Estudio, Trabajo, Cita, Personal, Más), título, fecha, hora, "Repetir
  (opcional)" y "Recordatorio"; con `Actividad` son obligatorios tipo, título,
  fecha y hora, y con `Recordatorio` solo título y fecha/hora. (*"Programar un
  pago" abre Quick Add, no crea un evento.)
- RF-6: CUANDO el usuario guarda, EL SISTEMA llama `POST /v1/agenda/events`
  con `kind`, `activity_type`, `title`, `starts_at`, `ends_at`,
  `remind_minutes_before` y `recurrence`, y vuelve a la agenda recargada. La
  API responde `422` o `404`: se muestra el texto del `code` en español.
- RF-7: CUANDO el usuario abre un evento, EL SISTEMA muestra el detalle con
  icono y color del tipo, fecha, rango de horas, descripción, recordatorio y
  repetición, y las acciones "Editar" y "Eliminar"; eliminar pregunta antes con
  una hoja y llama `DELETE /v1/agenda/events/{id}`.
- RF-8: CUANDO el usuario cambia algún dato en "Editar actividad", EL SISTEMA
  llama `PATCH /v1/agenda/events/{id}` solo con lo cambiado.
- RF-9: CUANDO el usuario toca el ícono de filtros, EL SISTEMA abre una hoja
  con "Tipos de actividad" (grilla), "Calendarios" (Mi calendario,
  Google Calendar*) y "Aplicar filtros"; lo elegido filtra la lista y se
  refleja en `GET /v1/agenda/events?kind=&activity_type=`. *Google Calendar
  viene deshabilitado hasta la fase 2.
- RF-10: CUANDO el usuario entra a Sincronización, EL SISTEMA muestra la
  pantalla "Conecta tu calendario" con Google Calendar; el interruptor marca
  "próximamente" y no hace llamada externa (duda abierta, fase 2).
- RF-11: CUANDO el usuario entra a Configuración de la agenda, EL SISTEMA
  muestra el calendario externo (placeholder), "Recordatorios" con
  `agenda.reminder` (on/off desde `PUT /v1/me/notification-settings`),
  "Tiempo de anticipación" (guarda `agenda_reminder_minutes` con
  `PATCH /v1/me/preferences`) y "Vista por defecto" (guarda `agenda_view`).
- RF-12: SI la API responde `network`, ENTONCES EL SISTEMA muestra "Revisá tu
  conexión e intentá de nuevo" con "Reintentar"; los demás `code` usan el
  traductor `agenda_error_text`.
- RF-13: El registro por voz (micrófono flotante) sigue disponible en la
  pantalla raíz de Agenda.

## Requisitos no funcionales
- La vista de día y el calendario se dibujan con widgets propios: sin paquetes
  nuevos de calendario.
- Accesibilidad: `Semantics` en íconos y eventos, texto al 200 %, contraste AA.
- Los textos están en los 3 ARB (es, en, pt) y se generan con `flutter gen-l10n`.

## Criterios de finalización
- Cada RF tiene al menos un test en `test/features/agenda/`.
- `dart format`, `flutter analyze` y `flutter test` en verde.
- Navegación: la pestaña Agenda reemplaza a Escenarios (autorizado el
  2026-11-09); Escenarios queda en "Más".

## Trazabilidad
| RF | Ticket | Estado |
|---|---|---|
| RF-1 a RF-13 | Agenda (mockups 2026-11-09, sin ID) | Pendiente |

## Decisiones
- La tab bar queda: Map, Movimientos, +, Agenda, Metas. Escenarios sale de la
  barra y se alcanza desde "Más" (todas las pantallas).
- El chip "Deudas" del mockup no entra: no hay entidad deudas (decisión del
  2026-11-09).
- Google Calendar es solo UI en esta fase: sin paquete `googleapis`, sin OAuth.
- La fecha y hora se envían como ISO 8601 local con offset; el backend las
  guarda en UTC.

## Dudas abiertas
- [NECESITA ACLARACIÓN] Fase 2 de Google Calendar: importar, exportar o las dos
  cosas, y con qué permisos.
- [NECESITA ACLARACIÓN] El chip "Deudas" del mockup: requiere una entidad nueva
  en el backend.
