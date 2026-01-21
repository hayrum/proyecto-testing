Feature: Pruebas Básicas sin API externa

  Scenario: Verificar configuración de Karate
    * print 'Karate está funcionando correctamente'
    * def version = karate.env
    * print 'Ambiente:', version

  Scenario: Trabajar con variables y objetos
    * def usuario = { nombre: 'Juan', edad: 30, activo: true }
    * print 'Usuario:', usuario
    * assert usuario.nombre == 'Juan'
    * assert usuario.edad == 30

  Scenario: Trabajar con arrays
    * def numeros = [1, 2, 3, 4, 5]
    * def suma = numeros.reduce(function(a, b) { return a + b }, 0)
    * print 'Números:', numeros
    * print 'Total de elementos:', numeros.length
    * print 'Suma total:', suma
    * assert numeros.length == 5
    * assert suma == 15

  Scenario: Crear funciones reutilizables
    * def obtenerSaludo = function(nombre) { return 'Hola, ' + nombre + '!' }
    * def mensaje = obtenerSaludo('Inventario')
    * print mensaje
    * assert mensaje == 'Hola, Inventario!'

  Scenario: Validar fechas y horarios
    * def ahora = new java.util.Date()
    * def momento = karate.get('ahora')
    * print 'Hora actual:', momento
    * assert momento != null
