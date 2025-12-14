# JWEAR - E-commerce App

JWEAR es una aplicación de comercio electrónico para la gestión de un inventario de ropa, desarrollada con Flutter como proyecto final. La aplicación permite a los usuarios ver un catálogo de productos y, a los administradores (usuarios registrados), gestionar el inventario.

## Tabla de Contenidos

- [JWEAR - E-commerce App](#jwear---e-commerce-app)
  - [Tabla de Contenidos](#tabla-de-contenidos)
  - [Acerca del Proyecto](#acerca-del-proyecto)
  - [Características](#características)
  - [Stack Tecnológico](#stack-tecnológico)
  - [Cómo Empezar](#cómo-empezar)
    - [Prerrequisitos](#prerrequisitos)
    - [Instalación](#instalación)
  - [Estructura del Proyecto](#estructura-del-proyecto)
  - [Localización](#localización)

## Acerca del Proyecto

Esta aplicación simula una tienda de ropa online donde se pueden listar, ver, crear, editar y eliminar prendas. Incluye un sistema de autenticación de usuarios para proteger las funciones de gestión y un escáner de códigos QR para buscar productos o añadirlos rápidamente. Los datos se persisten localmente en un archivo JSON.

## Características

- **Catálogo de Productos**: Visualiza una lista de todas las prendas disponibles.
- **Vista de Detalle**: Accede a una pantalla con información detallada de cada prenda.
- **Gestión de Inventario (CRUD)**: Los usuarios autenticados pueden añadir, editar y eliminar prendas.
- **Autenticación de Usuarios**: Sistema de registro e inicio de sesión.
- **Escáner de Códigos QR**:
    - Escanea un QR con el ID de una prenda para ver sus detalles.
    - Escanea un QR con formato JSON para pre-rellenar el formulario de una nueva prenda.
- **Soporte Multilingüe**: Disponible en Español, Catalán e Inglés.

## Stack Tecnológico

El proyecto está construido con las siguientes tecnologías y paquetes principales:

- **Framework**: [Flutter](https://flutter.dev/)
- **Gestión de Estado**: [Provider](https://pub.dev/packages/provider)
- **Escáner QR**: [mobile_scanner](https://pub.dev/packages/mobile_scanner)
- **Persistencia de Datos**: [path_provider](https://pub.dev/packages/path_provider) para almacenamiento local en JSON.
- **Generación de IDs**: [uuid](https://pub.dev/packages/uuid)
- **Localización**: [flutter_localizations](https://api.flutter.dev/flutter/flutter_localizations/flutter_localizations-library.html) e [intl](https://pub.dev/packages/intl)

## Cómo Empezar

Sigue estos pasos para tener una copia local del proyecto funcionando.

### Prerrequisitos

Asegúrate de tener el SDK de Flutter instalado en tu máquina. Puedes encontrar las instrucciones en la [documentación oficial de Flutter](https://docs.flutter.dev/get-started/install).

### Instalación

1.  Clona el repositorio:
    ```sh
    git clone https://URL_DEL_REPOSITORIO.git
    ```
2.  Navega al directorio del proyecto:
    ```sh
    cd treballfinalflutter
    ```
3.  Instala las dependencias:
    ```sh
    flutter pub get
    ```
4.  Ejecuta la aplicación:
    ```sh
    flutter run
    ```

## Estructura del Proyecto

El código fuente principal se encuentra en el directorio `lib/` y está organizado de la siguiente manera:

```
lib/
├── main.dart             # Punto de entrada de la aplicación
├── localization/         # Archivos de localización (.arb y .dart generados)
├── models/               # Modelos de datos (Prenda, User)
├── providers/            # Lógica de negocio y gestión de estado
├── screens/              # Widgets que representan las pantallas de la app
└── widgets/              # Widgets reutilizables (AppDrawer, PrendaCard, etc.)
```

## Localización

La aplicación utiliza el paquete `flutter_localizations` para gestionar el contenido en múltiples idiomas.

- Los textos se definen en archivos `.arb` dentro de `lib/localization`.
- El archivo de configuración es `l10n.yaml`.
- El idioma se puede cambiar desde el menú lateral de la aplicación.
