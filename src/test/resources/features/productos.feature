Feature: Pruebas de API - Productos (Requiere servidor ejecutándose)

  Background:
    # Descomentar cuando el servidor esté ejecutándose en localhost:8080
    # * url baseUrl + '/api/productos'
    # * header Accept = 'application/json'

  @Skip
  Scenario: Obtener lista de productos
    # Descomenta esta sección cuando tengas un servidor ejecutándose
    # Given path ''
    # When method get
    # Then status 200
    # And match response == '#[]'
    * print 'Este test requiere un servidor API ejecutándose en localhost:8080'

  @Skip
  Scenario: Crear un nuevo producto
    # Given path ''
    # And request { nombre: 'Producto Test', precio: 99.99, cantidad: 10 }
    # When method post
    # Then status 201
    # And match response.id == '#number'
    # And match response.nombre == 'Producto Test'
    # And match response.precio == 99.99
    * print 'Este test requiere un servidor API ejecutándose en localhost:8080'

  @Skip
  Scenario: Obtener producto por ID
    # Given path '1'
    # When method get
    # Then status 200
    # And match response.id == 1
    * print 'Este test requiere un servidor API ejecutándose en localhost:8080'

  @Skip
  Scenario: Actualizar un producto
    # Given path '1'
    # And request { nombre: 'Producto Actualizado', precio: 149.99, cantidad: 20 }
    # When method put
    # Then status 200
    # And match response.nombre == 'Producto Actualizado'
    * print 'Este test requiere un servidor API ejecutándose en localhost:8080'

  @Skip
  Scenario: Eliminar un producto
    # Given path '1'
    # When method delete
    # Then status 204
    * print 'Este test requiere un servidor API ejecutándose en localhost:8080'
