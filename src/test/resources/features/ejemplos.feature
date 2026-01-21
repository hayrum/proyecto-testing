Feature: Ejemplo de Helpers y Variables en Karate

  Background:
    * url baseUrl + '/api'

  Scenario: Usar variables y funciones
    * def payload = { nombre: 'Test', activo: true }
    * def expectedStatus = 201
    * print 'Payload:', payload
    * print 'Status esperado:', expectedStatus

  Scenario: Usar funciones de utilidad
    # Obtener la fecha actual
    * def now = new java.util.Date()
    * def environment = karate.env
    * print 'Ambiente actual:', environment
    * print 'Fecha:', now

  Scenario: Uso de variables y condiciones
    * def productos = [ { nombre: 'Producto A', precio: 100 }, { nombre: 'Producto B', precio: 200 } ]
    * def primerProducto = productos[0]
    * print 'Primer producto:', primerProducto
    * assert primerProducto.nombre == 'Producto A'
    * assert primerProducto.precio == 100
