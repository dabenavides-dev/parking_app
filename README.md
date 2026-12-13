# Parking App – Sistema de gestión de estacionamiento

## 1. Descripción del proyecto

Parking App es una aplicación móvil desarrollada con Flutter y Dart para facilitar la gestión de un estacionamiento. Permite registrar vehículos, consultar el tiempo de permanencia, calcular tarifas y generar códigos QR para el proceso de salida.

El proyecto fue desarrollado para la asignatura Programación IV.

## 2. Objetivo

Desarrollar una aplicación que permita organizar el ingreso y salida de vehículos mediante herramientas digitales, ofreciendo una interfaz sencilla y fácil de utilizar.

## 3. Funcionalidades principales

- Registro de entrada y salida de vehículos.
- Módulo de administrador.
- Módulo de cliente.
- Consulta de vehículos mediante su placa.
- Cálculo automático de tarifas.
- Simulación del proceso de pago.
- Generación de códigos QR.
- Lectura de códigos QR.
- Temporizador de 10 minutos para el código de salida.
- Modo claro y modo oscuro.
- Persistencia de las preferencias de visualización.
- Almacenamiento local de información.

## 4. Tarifas del estacionamiento

El sistema utiliza las siguientes tarifas:

- Primera hora: $1,50.
- Cada hora adicional: $1,00.

El valor se calcula de acuerdo con el tiempo de permanencia del vehículo.

## 5. Tecnologías utilizadas

- Flutter.
- Dart.
- Visual Studio Code.
- Android Studio.
- Git y GitHub.

### Dependencias principales

| Paquete | Utilidad |
|---|---|
| shared_preferences | Persistencia local |
| qr_flutter | Generación de códigos QR |
| mobile_scanner | Lectura de códigos QR |
| cupertino_icons | Iconos de interfaz |

## 6. Instalación y ejecución

Para ejecutar el proyecto se deben realizar los siguientes pasos:

1. Clonar el repositorio.
2. Abrir la carpeta del proyecto en Visual Studio Code.
3. Ejecutar:

```bash
flutter pub get
```

4. Conectar un dispositivo Android o iniciar un emulador.
5. Ejecutar:

```bash
flutter run
```

### Generar APK

Para crear la versión instalable:

```bash
flutter build apk --release
```

El archivo generado se encuentra en:

`build/app/outputs/flutter-apk/app-release.apk`

## 7. Pruebas realizadas

La aplicación fue ejecutada y comprobada en un dispositivo Android TECNO POVA 4.

Se verificaron los módulos principales, el funcionamiento del código QR, el temporizador de salida y la visualización en modo claro y oscuro.

## 8. Trabajo en equipo

El desarrollo principal de la aplicación y sus funcionalidades fue realizado en el repositorio del proyecto.

El compañero Walter Mosquera realizó un intento de mejora visual relacionado con el código QR en modo oscuro. 

La corrección final de la visualización del QR fue desarrollada e integrada posteriormente en el repositorio principal.

## 9. Versión final

**Versión:** v1.0.0

**Repositorio:** https://github.com/dabenavides-dev/parking_app

**Tecnología:** Flutter y Dart.

**Plataforma:** Android.

La versión final fue compilada, instalada y comprobada satisfactoriamente en un dispositivo móvil.

---

Proyecto académico desarrollado para la asignatura Programación IV.
