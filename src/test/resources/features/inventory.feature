Feature: Pruebas de Inventario - Gestión Completa de Productos

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  @smoke @inventory
  Scenario: Obtener lista de todos los productos disponibles
    Given path 'api', 'productos'
    When method get
    Then status 200
    And match response == '#[]'
    And print 'Respuesta exitosa: Lista de productos obtenida'

  @crud @inventory @create
  Scenario: Crear un nuevo producto en el inventario
    Given path 'api', 'productos'
    And request { nombre: 'Nuevo Producto', precio: 99.99, cantidad: 10, descripcion: 'Producto de prueba' }
    When method post
    Then status 201
    And match response.id == '#number'
    And match response.nombre == 'Nuevo Producto'
    And match response.precio == 99.99
    And match response.cantidad == 10
    And print 'Producto creado exitosamente con ID: ' + response.id

  @crud @inventory @read
  Scenario: Obtener detalles de un producto específico por ID
    Given path 'api', 'productos', '1'
    When method get
    Then status 200
    And match response.id == '#number'
    And match response.nombre == '#string'
    And match response.precio == '#number'
    And match response.cantidad == '#number'
    And print 'Detalles del producto: ' + response.nombre + ' - Precio: ' + response.precio

  @crud @inventory @update
  Scenario: Actualizar la información de un producto existente
    Given path 'api', 'productos', '1'
    And request { nombre: 'Producto Actualizado', precio: 149.99, cantidad: 20, descripcion: 'Descripción actualizada' }
    When method put
    Then status 200
    And match response.nombre == 'Producto Actualizado'
    And match response.precio == 149.99
    And match response.cantidad == 20
    And print 'Producto actualizado: ' + response.nombre

  @crud @inventory @delete
  Scenario: Eliminar un producto del inventario
    Given path 'api', 'productos', '1'
    When method delete
    Then status 204
    And print 'Producto eliminado exitosamente'

  @inventory @bulk
  Scenario: Crear múltiples productos en lote
    Given path 'api', 'productos', 'bulk'
    And request 
      """
      [
        { nombre: 'Producto 1', precio: 50.00, cantidad: 5 },
        { nombre: 'Producto 2', precio: 75.50, cantidad: 8 },
        { nombre: 'Producto 3', precio: 120.00, cantidad: 3 }
      ]
      """
    When method post
    Then status 201
    And match response[0].nombre == 'Producto 1'
    And match response[1].precio == 75.50
    And match response[2].cantidad == 3
    And print 'Productos en lote creados: ' + response.length

  @inventory @search @smoke
  Scenario: Buscar productos por nombre
    Given path 'api', 'productos', 'search'
    And param nombre = 'Nuevo'
    When method get
    Then status 200
    And match response == '#[]'
    And match each response[*].nombre contains 'Nuevo'
    And print 'Búsqueda completada: ' + response.length + ' productos encontrados'

  @inventory @filter
  Scenario: Filtrar productos por rango de precio
    Given path 'api', 'productos', 'filter'
    And param precioMin = 50
    And param precioMax = 150
    When method get
    Then status 200
    And match response == '#[]'
    And match each response[*].precio >= 50
    And match each response[*].precio <= 150
    And print 'Productos filtrados: ' + response.length

  @inventory @stock
  Scenario: Validar y actualizar stock de productos
    Given path 'api', 'productos', '1', 'stock'
    And request { cantidad: 25, operacion: 'suma' }
    When method patch
    Then status 200
    And match response.cantidad == 25
    And match response.ultimaActualizacion == '#string'
    And print 'Stock actualizado a: ' + response.cantidad

  @inventory @validation @negative
  Scenario: Validar rechazo de producto con datos inválidos
    Given path 'api', 'productos'
    And request { nombre: '', precio: -10, cantidad: -5 }
    When method post
    Then status 400
    And match response.error == '#string'
    And print 'Validación correcta: ' + response.error

  @inventory @edge-case
  Scenario: Validar manejo de producto no encontrado
    Given path 'api', 'productos', '99999'
    When method get
    Then status 404
    And match response.mensaje == '#string'
    And print 'Producto no encontrado: ' + response.mensaje

  @inventory @performance
  Scenario: Listar productos con paginación
    Given path 'api', 'productos'
    And param page = 1
    And param size = 10
    When method get
    Then status 200
    And match response.contenido == '#[]'
    And match response.totalElementos == '#number'
    And match response.pagina == 1
    And print 'Página 1 - Total elementos: ' + response.totalElementos
