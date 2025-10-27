# Finance Tracker - MVP

Una aplicación Flutter para el seguimiento de gastos personales.

## Características

Esta aplicación MVP incluye tres pantallas principales:

### 1. Pantalla de Bienvenida (Welcome Screen)
- Presenta la aplicación con un diseño atractivo
- Botón "Comenzar" para navegar al formulario de inscripción
- Degradado de colores verde
- Ícono de billetera

### 2. Formulario de Inscripción (Registration Screen)
- Campos de entrada:
  - Nombre completo
  - Correo electrónico
  - Teléfono
  - Ingreso mensual
  - Categoría principal de gastos (dropdown)
  - Notificaciones (switch)
- Validación de formularios
- Los datos NO se guardan en ninguna base de datos (solo se pasan a la siguiente pantalla)

### 3. Pantalla de Confirmación (Confirmation Screen)
- Muestra todos los datos ingresados por el usuario
- Confirmación visual con ícono de éxito
- Botones para:
  - Volver al inicio
  - Comenzar a usar la app (funcionalidad pendiente)
- Nota informativa: los datos no se almacenan (es un MVP)

## Categorías de Gastos

- Alimentación
- Transporte
- Entretenimiento
- Servicios
- Salud
- Educación
- Otros

## Ejecutar la Aplicación

```bash
# Navegar al directorio del proyecto
cd ~/Projects/Mobile/FinanceTracker

# Obtener las dependencias
flutter pub get

# Ejecutar en modo debug
flutter run

# O ejecutar en un dispositivo específico
flutter run -d <device_id>
```

## Estructura del Proyecto

```
lib/
├── main.dart                    # Punto de entrada de la aplicación
├── models/
│   └── user_data.dart          # Modelo de datos del usuario
└── screens/
    ├── welcome_screen.dart      # Pantalla de bienvenida
    ├── registration_screen.dart # Formulario de inscripción
    └── confirmation_screen.dart # Pantalla de confirmación
```

## Tecnologías

- Flutter SDK
- Material Design 3
- Dart

## Notas

- Esta es una versión MVP (Producto Mínimo Viable)
- Los datos del formulario NO se persisten en ninguna base de datos
- La información se pasa entre pantallas usando navegación de Flutter
- Se utiliza Material Design 3 para una UI moderna

## Próximas Características (Futuras)

- Persistencia de datos con SQLite o Firebase
- Pantalla principal para agregar gastos
- Visualización de gastos por categoría
- Gráficos y estadísticas
- Configuración de presupuestos
- Historial de transacciones
