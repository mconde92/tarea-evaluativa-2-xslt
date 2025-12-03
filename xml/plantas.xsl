<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  
  <xsl:template match="/">
    <html lang="es">
      <head>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
        <meta charset="utf-8"/>
        <title>Plantas</title>
      </head>
      <body>
        <header>
          <img src="../img/logotipo.png" alt="Logotipo" />
          <nav>
            <a href="zonas.html">Zonas</a>
            <a href="plantas.html">Plantas</a>
            <a href="actividades.html">Actividades</a>
          </nav>
        </header>
        <main>
          <h1>Catálogo de Plantas</h1>
          <div class="contenedor-plantas">
            <xsl:for-each select="jardinBotanico/plantas/planta">
              <div class="ficha-planta" style="border: 1px solid #ccc; margin: 10px; padding: 10px;">
                <img src="../img/{@foto}" alt="{nombreComun}" width="150" />
                
                <h2>
                  <a href="https://es.wikipedia.org/wiki/{@familia}" target="_blank">
                    <xsl:value-of select="nombreComun"/>
                  </a>
                </h2>
                
                <p><strong>Especie:</strong> <xsl:value-of select="nombreCientifico"/></p>
                
                <p>
                  <strong>Luminosidad: </strong>
                  <xsl:if test="luminosidad = 'Alta'">
                    <img src="../img/Alta.png" alt="Sol" style="width: 20px; vertical-align: middle;"/>
                    <xsl:text> </xsl:text> </xsl:if>
                  <xsl:value-of select="luminosidad"/>
                </p>
              </div>
            </xsl:for-each>
          </div>
        </main>
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
