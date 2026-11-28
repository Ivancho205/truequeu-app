Datos prueba los pongo uso esta mala practica hasta ahora cuando lo califique lo quito para hacerlo mas facil
email: daniel099@pascualbravo.edu.co
password: barti321
TruequeU  Préstamo Colaborativo de Batas (I.U. Pascual Bravo)

TruequeU es una aplicación móvil desarrollada en Flutter y Dart dirigida a estudiantes de carreras tecnológicas e ingenierías de la Institución Universitaria Pascual Bravo para resolver de forma ágil la falta imprevista de bata de laboratorio mediante préstamos o alquileres entre compañeros dentro del campus.

1. Propuesta del Proyecto

Nombre de la app: TruequeU (Préstamo exprés de batas en la I.U. Pascual Bravo).

Usuario objetivo: Estudiantes de tecnologías e ingenierías de la I.U. Pascual Bravo que asisten a prácticas de laboratorio y olvidaron su bata, no tienen una propia o prefieren evitar prendas institucionales deterioradas o desgastadas.

Problema: Antes de entrar a laboratorio es común olvidar la bata, mientras las opciones de respaldo pueden estar gastadas o manchadas; al mismo tiempo, otros estudiantes en el campus llevan su bata limpia en el morral sin usarla en ese bloque horario.

Solución: Conecta a estudiantes dentro del campus para ofrecer o solicitar batas limpias y en buen estado, coordinando entrega y devolución de manera rápida entre compañeros en bloques como el Bloque 4.

2. Funcionalidades Implementadas y Flujo Actual

Autenticación con Firebase Auth: Inicio de sesión, creación de cuenta y cierre de sesión con control reactivo del estado de usuario.

Publicar o solicitar batas: Registro desde HomeScreen con las acciones Ofrecer Bata y Solicitar Bata, capturando talla (S, M, L, XL), ubicación/bloque y correo institucional (@pascualbravo.edu.co).

Validación y control de duplicados: Validación de campos obligatorios, formato de correo institucional (@pascualbravo.edu.co) y verificación en BataService para evitar registros duplicados activos del mismo tipo y talla para un mismo correo.

Checklist de confirmación: Casilla de verificación (Checkbox) obligatoria para confirmar los datos de la bata y el bloque antes de enviar el registro.

Persistencia en Cloud Firestore: Lectura y almacenamiento de registros en la colección batas ordenada cronológicamente.

Recorrido de uso

Acceso: El estudiante inicia sesión o se registra en la aplicación.

Registro o búsqueda: Completa los datos de talla, bloque y correo institucional (@pascualbravo.edu.co), o revisa el listado de batas publicadas.

Checklist y envío: Marca la casilla de verificación (Checkbox) para confirmar los datos y presiona Ofrecer Bata o Solicitar Bata.

Seguimiento en listado: Visualiza la oferta o solicitud registrada con su estado y datos principales en la pantalla principal.

3. Modelo de Datos y Arquitectura

Estructura del proyecto (mi_primeraappmovil_1)

lib

 models/       # Modelos de datos (Bata)
 
 screens/      # Vistas principales (LoginScreen, HomeScreen)
 
 services/     # Lógica de negocio y acceso a datos (BataService)
 
 main.dart     # Inicialización de Firebase y enrutamiento por sesión



Datos gestionados actualmente (Bata)

Talla: Talla de la bata (S, M, L, XL).

Ubicación / bloque: Punto de referencia dentro del campus (por ejemplo, Bloque 4).

Correo institucional: Correo del estudiante (@pascualbravo.edu.co).

Tipo de operación: Ofrecer o Solicitar, reflejado visualmente en el listado.

4. Compilación y Generación de APK

Instalar dependencias:

flutter pub get



Ejecutar en modo desarrollo:

flutter run



Generar APK de Android en modo release:

flutter build apk --release



El archivo generado queda disponible en:
build/app/outputs/flutter-apk/app-release.apk

5. Futuras Mejoras

Para llevar TruequeU a una operación completa y fluida en el día a día del campus, se contemplan las siguientes mejoras:

Gestión completa de préstamo y entidades adicionales: Integrar perfil extendido de usuario (nombre, programa académico y reputación), tarifas o modalidad gratuita por prenda y seguimiento formal del préstamo (prestador, solicitante, hora de inicio, hora estimada de devolución y estados Pendiente, Activo, Finalizado).

Alertas y confirmaciones visuales: Notificaciones claras al publicar una bata o enviar una solicitud, y avisos de confirmación al coordinar el intercambio.

Fotografía de la bata: Permitir adjuntar fotos de la prenda para verificar su estado físico y limpieza antes de aceptar el préstamo.

Gestión de ciclo de vida y eliminación: Poder eliminar una oferta o solicitud propia y retirar o actualizar automáticamente una bata del catálogo activo una vez sea prestada o finalice la devolución.

Filtros y flujo de devolución: Filtrar por talla y bloque en el campus y registrar el cierre formal del préstamo al devolver la bata.
