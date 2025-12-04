
echo "=== CONTANDO 'BOLIVIA' EN WIKIPEDIA ==="
echo ""

echo "Bajando la página web..."
curl -s "https://es.wikipedia.org/wiki/Historia_de_Bolivia" > pagina.html

echo "Haciendo todo minúsculas..."
tr '[:upper:]' '[:lower:]' < pagina.html > pagina_minusculas.html

echo "Limpiando etiquetas HTML..."
sed 's/<[^>]*>//g' pagina_minusculas.html > pagina_limpia.html

echo "Contando palabras COMPLETAS 'bolivia'..."
PALABRAS_COMPLETAS=$(grep -o -w "bolivia" pagina_limpia.html | wc -l)

echo "Contando SUB-palabras 'bolivia'..."
SUB_PALABRAS=$(grep -o "bolivia" pagina_limpia.html | wc -l)

echo ""
echo "=== RESULTADOS ==="
echo "Palabras completas 'Bolivia': $PALABRAS_COMPLETAS"
echo "Sub-palabras 'bolivia': $SUB_PALABRAS"
echo "Total de veces que aparece: $((PALABRAS_COMPLETAS + SUB_PALABRAS))"
echo ""

echo "Limpiando archivos temporales..."
rm -f pagina.html pagina_minusculas.html pagina_limpia.html
echo "¡Listo! 🎉"
