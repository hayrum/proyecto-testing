#!/bin/bash
# Script para ejecutar pruebas Karate con Maven y generar reportes HTML
# Compatible con Linux/Mac

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print header
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo -e "${BLUE}  🧪 Ejecutor de Pruebas Karate${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo ""

# Check if Maven wrapper exists
if [ ! -f "./mvnw" ]; then
    echo -e "${RED}❌ Error: mvnw no encontrado${NC}"
    echo "Asegúrate de estar en la carpeta raíz del proyecto"
    exit 1
fi

# Make mvnw executable
chmod +x ./mvnw

echo -e "${YELLOW}📦 Limpiando compilaciones anteriores...${NC}"
./mvnw clean

echo ""
echo -e "${YELLOW}⬇️  Descargando dependencias...${NC}"
./mvnw install -DskipTests

echo ""
echo -e "${YELLOW}🚀 Ejecutando todas las pruebas...${NC}"
./mvnw test

echo ""
echo -e "${GREEN}✅ Pruebas completadas${NC}"
echo ""

# Check if reports were generated
if [ -d "target/karate-reports" ]; then
    echo -e "${GREEN}📊 Reporte Karate generado:${NC}"
    echo -e "   ${BLUE}target/karate-reports/karate-summary.html${NC}"
fi

if [ -d "target/surefire-reports" ]; then
    echo -e "${GREEN}📊 Reporte Surefire generado:${NC}"
    echo -e "   ${BLUE}target/surefire-reports/index.html${NC}"
fi

echo ""
echo -e "${BLUE}════════════════════════════════════════${NC}"
echo -e "${GREEN}🎉 ¡Listo!${NC}"
echo -e "${BLUE}════════════════════════════════════════${NC}"

# Optional: Open report in browser (if xdg-open or open is available)
if command -v xdg-open &> /dev/null; then
    read -p "¿Abrir reporte en navegador? (s/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Ss]$ ]]; then
        xdg-open "target/karate-reports/karate-summary.html"
    fi
elif command -v open &> /dev/null; then
    read -p "¿Abrir reporte en navegador? (s/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Ss]$ ]]; then
        open "target/karate-reports/karate-summary.html"
    fi
fi
