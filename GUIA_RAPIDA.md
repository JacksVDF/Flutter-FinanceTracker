# Guía Rápida - Finance Tracker MVP

## Cómo Ejecutar la Aplicación

### Requisitos Previos
- Flutter SDK instalado
- Un dispositivo físico o emulador configurado

### Pasos para Ejecutar

1. **Abrir Terminal en el directorio del proyecto:**
   ```bash
   cd ~/Projects/Mobile/FinanceTracker
   ```

2. **Obtener las dependencias:**
   ```bash
   flutter pub get
   ```

3. **Listar dispositivos disponibles:**
   ```bash
   flutter devices
   ```

4. **Ejecutar la aplicación:**
   ```bash
   flutter run
   ```
   
   O para un dispositivo específico:
   ```bash
   flutter run -d <device_id>
   ```

## Flujo de la Aplicación

### 1️⃣ Pantalla de Bienvenida
- Al iniciar la app, verás un diseño con degradado verde
- Ícono de billetera en el centro
- Título: "Finance Tracker"
- Botón "Comenzar" → Click para ir al formulario

### 2️⃣ Formulario de Inscripción
Debes completar todos los campos:
- **Nombre Completo**: Tu nombre
- **Correo Electrónico**: Debe contener @
- **Teléfono**: Tu número de teléfono
- **Ingreso Mensual**: Cantidad numérica
- **Categoría Principal**: Selecciona del menú desplegable
  - Alimentación
  - Transporte
  - Entretenimiento
  - Servicios
  - Salud
  - Educación
  - Otros
- **Notificaciones**: Activar/Desactivar con el switch

Click en "Registrarse" para continuar

### 3️⃣ Pantalla de Confirmación
- Muestra todos tus datos ingresados
- Ícono de verificación verde
- Mensaje de éxito
- Opciones:
  - **Volver al Inicio**: Regresa a la pantalla de bienvenida
  - **Comenzar a usar la App**: Placeholder para futuras funcionalidades

## Características Técnicas

### Validación de Formularios
- Todos los campos son obligatorios
- Email debe tener formato válido (@)
- Ingreso mensual debe ser numérico
- Mensajes de error en español

### Navegación
- **Push Navigation**: Para avanzar entre pantallas
- **Pop Navigation**: Para regresar
- **PopUntil**: Para volver al inicio desde cualquier pantalla

### NO Hay Persistencia
⚠️ **Importante**: Los datos NO se guardan en ninguna base de datos.
- Los datos solo se pasan entre pantallas
- Al cerrar la app, toda la información se pierde
- Esto es intencional para el MVP

## Comandos Útiles

```bash
# Analizar código
flutter analyze

# Ejecutar tests
flutter test

# Limpiar proyecto
flutter clean

# Obtener dependencias
flutter pub get

# Ver dispositivos
flutter devices

# Ejecutar en modo release
flutter run --release
```

## Próximos Pasos (Desarrollo Futuro)

1. Agregar persistencia de datos (SQLite/Firebase)
2. Pantalla principal para agregar gastos
3. Categorización de gastos
4. Gráficos y estadísticas
5. Configuración de presupuestos
6. Notificaciones reales

## Estructura de Archivos

```
lib/
├── main.dart                    # App principal
├── models/
│   └── user_data.dart          # Modelo de datos
└── screens/
    ├── welcome_screen.dart      # Pantalla 1
    ├── registration_screen.dart # Pantalla 2
    └── confirmation_screen.dart # Pantalla 3
```

## Soporte

Para más información sobre Flutter:
- [Documentación Flutter](https://docs.flutter.dev/)
- [API Reference](https://api.flutter.dev/)
- [Flutter en YouTube](https://www.youtube.com/c/flutterdev)
