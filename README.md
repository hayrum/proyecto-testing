# 🧪 Pruebas Inventario API

## 📋 Descripción del Proyecto

Este es un **proyecto profesional de pruebas automatizadas de API REST** para validar y garantizar la calidad del sistema de **Gestión de Inventario**. Utiliza **Karate DSL** (basado en Gherkin/Cucumber), un framework poderoso que permite escribir pruebas legibles, mantenibles y eficientes **sin necesidad de escribir código Java complejo**.

### ¿Para qué sirve?
Es un **conjunto de pruebas automatizadas** que valida:
- ✅ Que los endpoints de la API funcionan correctamente
- ✅ Que las respuestas HTTP tienen el formato esperado
- ✅ Operaciones CRUD (Crear, Leer, Actualizar, Eliminar) productos
- ✅ Validaciones de datos y reglas de negocio
- ✅ Manejo de errores y casos excepcionales

### ¿Qué incluye?
- ✅ **3 suites de pruebas**: básico, ejemplos, productos
- ✅ **Pruebas sin dependencias externas** (basico.feature)
- ✅ **Pruebas de integración con API** (productos.feature)
- ✅ **Ejemplos de variables, funciones y validaciones**
- ✅ **Reportes HTML automáticos** de los resultados
- ✅ **Ejecución paralela** para tests más rápidos
- ✅ **Maven Wrapper incluido** (sin necesidad de instalar Maven)

---

## ⚡ Inicio Rápido (30 segundos)

Si tienes **Java 11+** instalado:

```cmd
cd c:\Users\IDS\Documents\proyecto\proyecto_testing\pruebas-inventario
mvnw.cmd test
```

✅ **¡Listo!** Los tests se ejecutarán automáticamente. Los resultados aparecerán en la terminal.

---

## 📦 Requisitos e Instalación

### 🔧 Paso 1: Verificar/Instalar Java

**En Windows CMD, verifica si tienes Java:**
```cmd
java -version
```

Si ves un error, necesitas instalar Java:
1. Descarga: https://www.oracle.com/java/technologies/downloads/
2. Elige **Java 11** o superior (versión LTS es recomendada)
3. Ejecuta el instalador (.exe)
4. Reinicia CMD y verifica nuevamente: `java -version`

### 🔧 Paso 2: Descargar dependencias (una sola vez)

Abre CMD y navega a la carpeta del proyecto:

```cmd
cd c:\Users\IDS\Documents\proyecto\proyecto_testing\pruebas-inventario
```

Descarga las dependencias:
```cmd
mvnw.cmd clean install
```

**¿Qué hace este comando?**
- Limpia compilaciones anteriores (`clean`)
- Descarga todas las librerías necesarias (`install`)
- Crea la carpeta `target/` con los archivos compilados

**Tiempo estimado**: 2-5 minutos en primera ejecución (depende de tu conexión)

---

## ⚙️ Instalación y Configuración - Guía Paso a Paso

### 🔧 Paso 1: Ubicarse en la carpeta del proyecto

Abre **CMD (Símbolo del Sistema)** y navega a la carpeta:

```cmd
cd c:\Users\IDS\Documents\proyecto\proyecto_testing\pruebas-inventario
```

### 🔧 Paso 2: Descargar dependencias (ejecutar una sola vez)

**Con Maven Wrapper (RECOMENDADO - sin instalación previa)**:
```cmd
mvnw.cmd clean install
```

**O si tienes Maven instalado globalmente:**
```cmd
mvn clean install
```

**¿Qué sucede?**
- Se descargarán ~500MB de dependencias la primera vez
- Esto puede tardar 5-15 minutos según tu conexión
- Se creará la carpeta `target/` con los archivos compilados
- Una vez terminado, verás: `BUILD SUCCESS`

### ✅ Paso 3: Verificar que todo está configurado

```cmd
mvnw.cmd test -Dtest=TestRunner
```

Deberías ver los tests ejecutándose sin errores. Espera a que se complete la ejecución.

---

## 🚀 Ejecutar Pruebas

### ✅ Opción 1: Ejecutar todas las pruebas básicas (SIN requiere servidor)

```bash
mvnw.cmd test
```

Esto ejecutará los tests en `basico.feature` y `ejemplos.feature` que no necesitan servidor externo.

### ✅ Opción 2: Ejecutar solo pruebas específicas

**Solo pruebas básicas:**
```bash
mvnw.cmd test -Dtest=TestRunner
```

**Solo pruebas de productos (requiere servidor):**
```bash
mvnw.cmd test -Dtest=ProductosTest
```

### ✅ Opción 3: Ejecutar pruebas en paralelo (más rápido)

```bash
mvnw.cmd test -Dkarate.options="--threads 5"
```

### ✅ Opción 4: Ejecutar pruebas omitiendo las marcadas con @Skip

```bash
mvnw.cmd test -Dkarate.options="--tags ~@Skip"
```

### ✅ Opción 5: Ejecutar con un ambiente específico

```bash
mvnw.cmd test -Dkarate.env=test
```

### ✅ Opción 6: Ejecutar en verbose (con más detalle)

```bash
mvnw.cmd test -Dkarate.options="--tags @basico -v"
```

---

## � Referencia Rápida de Comandos

| Comando | Descripción |
|---------|-------------|
| `mvnw.cmd clean install` | Descarga dependencias (ejecutar una sola vez) |
| `mvnw.cmd test` | Ejecuta todos los tests |
| `mvnw.cmd test -Dtest=TestRunner` | Ejecuta solo tests básicos |
| `mvnw.cmd test -Dtest=ProductosTest` | Ejecuta tests de API (si servidor activo) |
| `mvnw.cmd test -Dkarate.options="--threads 10"` | Ejecuta tests en paralelo (10 threads) |
| `mvnw.cmd test -Dkarate.options="--tags ~@Skip"` | Omite tests marcados con @Skip |
| `mvnw.cmd test -Dkarate.env=test` | Ejecuta con ambiente "test" |
| `mvnw.cmd test -Dkarate.options="--timeout 10000"` | Aumenta timeout a 10 segundos |
| `mvnw.cmd clean test` | Limpia y recompila antes de ejecutar tests |
| `java -version` | Verifica versión de Java instalada |

---

## �📝 Archivos de Features

### basico.feature
Contiene pruebas básicas que **no requieren un servidor ejecutándose**:
- Verificar que Karate funciona correctamente
- Trabajar con variables y objetos
- Trabajar con arrays
- Crear funciones reutilizables
- Validar fechas

**Estado**: ✅ Listas para ejecutar sin dependencias

### ejemplos.feature  
Contiene ejemplos de características de Karate:
- Uso de variables
- Funciones de utilidad
- Condicionales y validaciones

**Estado**: ✅ Listas para ejecutar sin dependencias

### productos.feature
Contiene pruebas de API CRUD (marcadas con @Skip):
- Obtener lista de productos
- Crear producto
- Obtener producto por ID
- Actualizar producto
- Eliminar producto

**Estado**: ⏸ Omitidas (requieren servidor API en localhost:8080)

**Para habilitarlas**: 
1. Asegúrate que tu servidor API esté ejecutándose en `http://localhost:8080`
2. Descomenta los tests en el archivo
3. Ejecuta: `mvnw.cmd test -Dkarate.options="--tags @Skip"`

---

## ➕ Crear Nuevas Pruebas

### 1. Crear un archivo Feature (.feature)

Crea un nuevo archivo en `src/test/resources/features/`:

```gherkin
Feature: Mi nueva prueba

  Scenario: Describir qué prueba
    * def variable = 'valor'
    * print 'Variable:', variable
    * assert variable == 'valor'
```

### 2. Actualizar TestRunner.java (opcional)

Si quieres ejecutar específicamente tus nuevos tests:

```java
@Karate.Test
Karate testMiNueva() {
    return Karate.run("classpath:features/miNueva.feature").relativeTo(getClass());
}
```

---

## ⚙️ Configuración de Karate

El archivo `karate-config.js` contiene la configuración base:

```javascript
var config = {
    baseUrl: 'http://localhost:8080',    // URL base de la API
    timeout: 5000,                        // Timeout en ms
    retryCount: 0,                        // Reintentos
    headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json'
    }
};
```

Personaliza según sea necesario.

---

## 📖 Sintaxis Básica de Karate

```gherkin
Feature: Descripción del feature

  Background:
    * url 'http://api.ejemplo.com'
    * header Content-Type = 'application/json'

  Scenario: Descripción del escenario
    Given path '/endpoint'
    And header Authorization = 'Bearer token'
    
    When method post
    And request { data: 'value' }
    
    Then status 200
    And match response.id == '#number'
    And match response.name == 'expected'
```

---

## 🎯 Variables Especiales de Karate

| Variable | Descripción |
|----------|-------------|
| `#number` | Cualquier número |
| `#string` | Cualquier string |
| `#boolean` | Cualquier booleano |
| `#array` | Cualquier array |
| `#object` | Cualquier objeto |
| `#null` | null |
| `##` | Ignorar campo en comparación |

---

## 📊 Reportes de Pruebas

Después de ejecutar las pruebas, los reportes se encuentran en:

```
target/surefire-reports/
```

Abre `target/surefire-reports/index.html` en tu navegador para ver un reporte visual.

---

## 🔍 Troubleshooting - Solución de Errores Comunes

### 🚨 Error 1: "No se reconoce como comando interno" (mvnw.cmd)

**Síntomas**:
```
'mvnw.cmd' no se reconoce como un comando interno o externo
```

**Causa**: No estás en la carpeta correcta del proyecto.

**Solución - Ejecuta estos comandos**:
```cmd
REM Navega a la carpeta correcta:
cd c:\Users\IDS\Documents\proyecto\proyecto_testing\pruebas-inventario

REM Verifica que el archivo existe:
dir mvnw.cmd

REM Luego ejecuta las pruebas:
mvnw.cmd test
```

---

### 🚨 Error 2: "javac: command not found" o "java: command not found"

**Síntomas**:
```
'java' no se reconoce como un comando interno o externo
'java' is not recognized as an internal or external command
```

**Causa**: Java no está instalado o no está en la variable PATH.

**Solución - Opción A (Instalar Java)**:
1. Descarga Java desde: https://www.oracle.com/java/technologies/downloads/
2. Elige **Java SE 11 LTS** o superior
3. Ejecuta el instalador descargado
4. Durante la instalación, copia la ruta de instalación (ej: `C:\Program Files\Java\jdk-11.0.15`)
5. Reinicia CMD y verifica: `java -version`

**Solución - Opción B (Agregar Java al PATH manualmente)**:
```cmd
REM Si Java está instalado pero no en PATH:
REM 1. Abre variables de entorno (busca "variables de entorno" en Windows)
REM 2. Agregaen PATH: C:\Program Files\Java\jdk-11\bin
REM 3. Reinicia CMD
REM 4. Verifica:
java -version
```

**Diagnóstico rápido**:
```cmd
REM Busca donde está Java instalado:
dir /s "java.exe" C:\Program Files

REM Verifica la versión:
java -version

REM Verifica que sea versión 11 o superior
```

---

### 🚨 Error 3: Descarga muy lenta o se queda stuck en "Downloading from central"

**Síntomas**:
```
Downloading from central: https://repo.maven.apache.org/maven2/...
(se queda esperando)
```

**Causa**: La primera ejecución descarga muchas librerías (~500MB). Conexión lenta o servidor no responde.

**Solución - Opción A (Esperar pacientemente)**:
```cmd
REM Simplemente espera - primera ejecución puede tardar 10-15 minutos
REM Si se cancela (Ctrl+C), ejecuta nuevamente:
mvnw.cmd clean install
```

**Solución - Opción B (Usar mirror más rápido)**:
```cmd
REM Intenta con un mirror diferente:
mvnw.cmd -Dmaven.repo.local=C:\maven-cache clean install
```

**Solución - Opción C (Sin limpiar si ya empezó)**:
```cmd
REM Si se canceló antes, solo instala sin limpiar:
mvnw.cmd install
```

---

### 🚨 Error 4: "Failed to connect to localhost:8080"

**Síntomas**:
```
Failed to connect to localhost:8080
Connection refused or timeout
```

**Causa**: El servidor API no está ejecutándose en el puerto 8080.

**Solución**:
```cmd
REM Opción 1: Ejecuta solo tests básicos (sin servidor):
mvnw.cmd test -Dtest=TestRunner

REM Opción 2: Verifica si algo está en el puerto 8080:
netstat -ano | findstr :8080

REM Opción 3: Si hay algo en 8080, mata el proceso:
taskkill /PID <PID> /F

REM Opción 4: Inicia tu servidor API en otra terminal:
REM (El comando depende de tu servidor)
java -jar tu-app.jar

REM Luego ejecuta tests nuevamente:
mvnw.cmd test
```

---

### 🚨 Error 5: "Tests compiled successfully but none were executed"

**Síntomas**:
```
Tests run: 0, Failures: 0, Errors: 0
```

**Causa**: Las pruebas están marcadas con `@Skip` o hay problema con TestRunner.

**Solución**:
```cmd
REM Ejecuta omitiendo @Skip:
mvnw.cmd test -Dkarate.options="--tags ~@Skip"

REM O ejecuta específicamente pruebas básicas:
mvnw.cmd test -Dtest=TestRunner

REM Verifica que los archivos .feature existan:
dir src\test\resources\features\*.feature
```

---

### 🚨 Error 6: "BUILD FAILURE - CompilationFailure"

**Síntomas**:
```
[ERROR] COMPILATION ERROR
[ERROR] symbol: class TestRunner not found
```

**Causa**: Hay un problema con la compilación del código Java.

**Solución**:
```cmd
REM Limpia todo y recompila desde cero:
mvnw.cmd clean compile

REM Si sigue fallando, descarga dependencias nuevamente:
mvnw.cmd clean install

REM Verifica que los archivos fuente existan:
dir src\test\java\com\inventario\tests\
```

---

### 🚨 Error 7: "Cannot find karate-config.js"

**Síntomas**:
```
Cannot find karate-config.js
FileNotFoundException: karate-config.js
```

**Causa**: El archivo no está en la ruta correcta.

**Solución**:
```cmd
REM Verifica que el archivo existe:
dir src\test\resources\karate-config.js

REM Si no existe, revisa la estructura:
dir src\test\resources\

REM El archivo debe estar en esta ruta exacta:
REM src/test/resources/karate-config.js
```

---

### 🚨 Error 8: Tests muy lentos o timeout

**Síntomas**:
```
java.net.SocketTimeoutException: timeout
Tests taking too long
```

**Causa**: Timeout muy bajo o servidor muy lento.

**Solución**:
```cmd
REM Aumenta el timeout (en milisegundos):
mvnw.cmd test -Dkarate.options="--timeout 10000"

REM Ejecuta con threads para paralelizar (más rápido):
mvnw.cmd test -Dkarate.options="--threads 10"

REM Combina ambas opciones:
mvnw.cmd test -Dkarate.options="--threads 10 --timeout 10000"

REM También puedes editar karate-config.js y cambiar:
REM timeout: 5000 → timeout: 10000
```

---

### 🚨 Error 9: "No tests were executed" (Maven 3.8+)

**Síntomas**:
```
[INFO] No tests to run
Tests run: 0
```

**Causa**: Maven 3.8+ requiere HTTP bloqueado, solo HTTPS.

**Solución**:
```cmd
REM Ejecuta con HTTPS habilitado:
mvnw.cmd clean install

REM O fuerza el uso del repositorio HTTPS:
mvnw.cmd test -Dmaven.repo.local=%USERPROFILE%\.m2\repository
```

---

### 🚨 Error 10: "OutOfMemory" o "Heap space"

**Síntomas**:
```
java.lang.OutOfMemoryError: Java heap space
```

**Causa**: La JVM no tiene suficiente memoria.

**Solución**:
```cmd
REM Aumenta la memoria disponible:
set MAVEN_OPTS=-Xmx1024m
mvnw.cmd test

REM O con más memoria:
set MAVEN_OPTS=-Xmx2048m
mvnw.cmd clean install
```

---

## 🔧 Diagnóstico Completo - Script para Verificar Todo

Copia y ejecuta este script en CMD para verificar toda la configuración:

```cmd
REM Script de diagnóstico para troubleshooting

echo === VERIFICACION DE ENTORNO ===
echo.

echo 1. Verificando Java...
java -version 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java no instalado o no está en PATH
) else (
    echo OK: Java encontrado
)

echo.
echo 2. Verificando carpeta del proyecto...
cd c:\Users\IDS\Documents\proyecto\proyecto_testing\pruebas-inventario
if %ERRORLEVEL% EQ 0 (
    echo OK: Carpeta correcta
    dir mvnw.cmd
) else (
    echo ERROR: Carpeta no encontrada
)

echo.
echo 3. Verificando archivos necesarios...
if exist "pom.xml" (echo OK: pom.xml encontrado) else (echo ERROR: pom.xml no encontrado)
if exist "src\test\resources\karate-config.js" (echo OK: karate-config.js encontrado) else (echo ERROR: karate-config.js no encontrado)
if exist "src\test\resources\features\basico.feature" (echo OK: basico.feature encontrado) else (echo ERROR: basico.feature no encontrado)

echo.
echo 4. Limpiando e instalando dependencias...
mvnw.cmd clean install

echo.
echo 5. Ejecutando tests básicos...
mvnw.cmd test -Dtest=TestRunner

echo.
echo === FIN DEL DIAGNOSTICO ===
pause
```

Guarda este script como `diagnostico.bat` en la carpeta del proyecto y ejecuta:
```cmd
diagnostico.bat
```

---

##  Recursos Útiles

- [Documentación oficial de Karate](https://karatelabs.github.io/karate/)
- [GitHub Karate](https://github.com/karatelabs/karate)
- [Cucumber/Gherkin Syntax](https://cucumber.io/docs/gherkin/)
- [Tutorial de Karate](https://github.com/karatelabs/karate/wiki)

---

## 👥 Contacto

Para preguntas o sugerencias, por favor contacta al equipo de QA.
