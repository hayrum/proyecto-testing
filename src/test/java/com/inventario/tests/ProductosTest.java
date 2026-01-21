package com.inventario.tests;

import com.intuit.karate.junit5.Karate;

class ProductosTest {
    
    @Karate.Test
    Karate testProductos() {
        return Karate.run("classpath:features/productos.feature").relativeTo(getClass());
    }
}
