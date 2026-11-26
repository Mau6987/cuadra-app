# Spec 010 — Financial Forecast y What If? (app)

## Contexto y objetivo
Dos pantallas que usan el motor financiero para mirar hacia adelante sin tocar los datos. El Forecast muestra cómo estaría el saldo de una moneda en 30, 60 y 90 días; What If? es un simulador por periodo: permite mover con un deslizador o escribir el monto de los gastos e ingresos por categoría y de los aportes a metas, y ver el total del periodo y cómo cambia el saldo general. Las dos son estimaciones, nunca recomendaciones. Corresponde a FTR-020 y FTR-011, a las secciones 6.18 y 6.19 del PRD 1.5 y a los tickets MM-122 y MM-121. La API está en las specs 010 y 009 del backend (`GET /v1/forecast` y `GET /v1/what-if/baseline`).

## Usuarios / actores
- Usuario autenticado en iOS o Android, con al menos una cuenta.

## Historias de usuario
- H1: Como usuario quiero saber cómo va a estar mi saldo en uno, dos y tres meses.
- H2: Como usuario quiero saber si en algún momento me quedaría en negativo y cuándo.
- H3: Como usuario quiero mover los gastos, los ingresos y los aportes a metas de mi periodo y ver al instante cuánto me queda y cómo cambia mi saldo general.

## Requisitos funcionales (criterios de aceptación en EARS)
### Forecast (MM-122)
- ✅ RF-1: CUANDO el usuario toca la tarjeta "En 30 días" del Map, EL SISTEMA abre el Forecast en la moneda que mostraba el Map, con 30 días elegido.
- ✅ RF-2: CUANDO el usuario elige 30, 60 o 90 días, EL SISTEMA muestra "Al [fecha] tendrás" con el saldo que da la API para esa fecha, cuánto es contra hoy y la línea de hoy a 90 días con ese punto marcado.
- ✅ RF-3: EL SISTEMA muestra los supuestos que devuelve la API (saldo de hoy, ingresos y pagos fijos de los próximos 30 días, aportes a metas y gasto del día a día de un mes) sin multiplicarlos ni calcular saldos.
- ✅ RF-4: SI la API responde `goes_negative_on`, ENTONCES EL SISTEMA avisa la fecha aproximada en que el saldo bajaría de cero, sin juzgar.
- ✅ RF-5: SI la API responde `limited_history: true`, ENTONCES EL SISTEMA avisa que la estimación mejora con más historial.
- ✅ RF-6: CUANDO el usuario tiene cuentas en más de una moneda, EL SISTEMA deja elegir la moneda y nunca suma monedas.
- ✅ RF-7: El Map muestra la tarjeta "En 30 días · [fecha]" con el saldo a 30 días, lo de hoy, lo que entra y los pagos fijos; si la consulta falla o carga, la tarjeta no aparece y el Map sigue.
- ✅ RF-8: SI la API falla, ENTONCES EL SISTEMA muestra el error con un botón para reintentar.
- ✅ RF-9: MIENTRAS el modo privado está activo, EL SISTEMA oculta los montos del Forecast y de su tarjeta.

### What If? (MM-121)
- ✅ RF-10: CUANDO el usuario elige What If? en Escenarios, EL SISTEMA pide el periodo (Mes, Quincena o Semana), la moneda (entre Mis monedas) y de dónde sale (todas las cuentas o una de esa moneda), y consulta `GET /v1/what-if/baseline`.
- ✅ RF-11: EL SISTEMA muestra los gastos y los ingresos del periodo: las 3 categorías de mayor monto de cada tipo y "Otros" con el resto, cada una con su ícono, un deslizador y un campo para escribir el monto. También muestra las metas activas de la moneda con su aporte del periodo.
- ✅ RF-12: CUANDO el usuario mueve un deslizador o escribe un monto, EL SISTEMA recalcula al instante el total del periodo (ingresos − gastos − metas) y el saldo general (el de hoy más la diferencia), sin volver a pedir la base. El total y la diferencia se muestran en el momento.
- ✅ RF-13: EL SISTEMA muestra, para cada meta, en cuántos meses llegaría con el aporte simulado, o "Nunca" si no aporta.
- ✅ RF-14: EL SISTEMA muestra "Restablecer" cuando hay cambios, el periodo usado y "No se guarda nada: es una estimación, no un consejo"; nunca dice "te recomiendo", "deberías" ni "no puedes".
- ✅ RF-15: CUANDO el usuario simula, EL SISTEMA no guarda nada: al salir de la pestaña no queda registro.
- ✅ RF-16: SI la API falla al cargar la base, ENTONCES EL SISTEMA muestra el error con un botón para reintentar.
- ✅ RF-17: MIENTRAS el modo privado está activo, EL SISTEMA oculta los montos del resultado y no deja escribir en los campos; los deslizadores siguen funcionando.
- ✅ RF-18: SI el usuario cambia el periodo, la moneda o la cuenta, ENTONCES EL SISTEMA vuelve a pedir la base y descarta los montos simulados.

## Requisitos no funcionales
- Exactitud: `Money` (`Decimal` + moneda) en todo; los montos se usan solo para ubicar los puntos del gráfico.
- Accesibilidad: el gráfico tiene una etiqueta con los montos; texto hasta 200 % en un teléfono pequeño.
- Idioma: textos en español (es-BO) desde los ARB. El tono nunca juzga.

## Casos límite
- Sin cuentas: el Forecast invita a agregar una.
- Saldo que baja de cero: el número y la línea en rojo, y el aviso de RF-4.
- Gasto del día a día sin meses completos: "Lo que va del mes, llevado a 30 días".
- What If? sin metas en la moneda: la tarjeta "Tus metas" explica que no hay.
- What If? sin cuentas en la moneda: la base responde ceros y solo se ofrece "Todas las cuentas".
- Un monto escrito fuera del rango del deslizador: el deslizador queda en el borde, pero el monto cuenta tal cual en el total.

## Fuera de alcance
- Guardar escenarios de What If? (V1.1, PRD §11).
- Recalcular en la API cada movimiento del deslizador: el total se calcula en la app y la base solo se pide al cambiar periodo, moneda o cuenta.

## Criterios de finalización
- Cada RF con al menos un test de widget en verde.
- Con saldo de Bs 2.500, ingreso de 3.000, fijos de 700, aportes de 300 y día a día de 1.500, el Forecast muestra Bs 3.000 a 30 días (PRD §6.18).
- Demostración manual en iOS y Android.

## Estado de implementación
- MM-122: Forecast en `/forecast?currency=` y la tarjeta "En 30 días" del Map, entre Presupuestos y Money Flow. En modo demo (`DemoForecastRepository`) usa el ejemplo del PRD §6.18.
- Diferencias con el mockup "Forecast": la lista "De dónde sale" muestra los supuestos de un mes (la API no da el desglose a 60 y 90 días) y no tiene la fila final "Tendrás", que ya está arriba. En la tarjeta del Map, "Gastas" es "Pagos fijos": sumar gasto variable y fijos sería calcular en la app.
- MM-121: What If? es el simulador de la web, adaptado a mobile: periodo, moneda y cuenta; total del periodo; gastos e ingresos por categoría (3 + Otros); metas; cada fila con deslizador y campo de monto. Usa `GET /v1/what-if/baseline` (spec 009 del back, RF-20 a RF-23) y calcula el total en la app con `Decimal`. En modo demo responde `DemoWhatIfRepository`.
- El `POST /v1/what-if` anterior queda como contrato del back, pero la app ya no lo usa en esta pantalla.
- Diferencias con el mockup "WhatIf" anterior: los deslizadores son de 0 a 3× el monto real (no de 0 a 500), así sirven para CLP y COP; y las metas muestran cuántos meses faltan, no el antes y después.

## Dudas abiertas
- [NECESITA ACLARACIÓN] La spec 004 (RF-14) sacó el Forecast del Map el 2026-10-17; MM-122 vuelve a poner la tarjeta "En 30 días". Falta confirmar con el dueño del producto. FTR-020 es MM-62 en Jira.
- [NECESITA ACLARACIÓN] El PRD §6.2 pone a Can I Afford It? y What If? bajo un cupo de 10 consultas al mes en el plan gratuito (backend spec 009). Si la API empieza a responder `plan_limit`, la app hoy lo muestra como error genérico.
