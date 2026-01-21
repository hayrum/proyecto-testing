function fn() {
    var config = {
        // URL base de la API a probar
        baseUrl: 'http://localhost:8080',
        
        // Configuración de timeout (en milisegundos)
        timeout: 5000,
        
        // Configuración de reintentos
        retryCount: 0,
        
        // Headers por defecto
        headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json'
        }
    };
    
    // Configuración específica por ambiente
    if (karate.env === 'test') {
        config.baseUrl = 'http://localhost:8080';
    } else if (karate.env === 'dev') {
        config.baseUrl = 'http://localhost:8080';
    } else if (karate.env === 'prod') {
        config.baseUrl = 'https://api.ejemplo.com';
    }
    
    return config;
}
