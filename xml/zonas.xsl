<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  
  <xsl:template match="/">
    <html lang="es">
      <head>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
        <meta charset="utf-8"/>
        <title>Zonas del Jardín</title>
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
          <h1>Listado de Zonas (Apertura matinal)</h1>
          <table border="1">
            <tr>
              <th>Nombre</th>
              <th>Ubicación</th>
              <th>Horario</th>
            </tr>
            <xsl:for-each select="jardinBotanico/zonas/zona">
              <xsl:if test="number(translate(horarioapertura, ':', '')) &lt;= 1000">
                <tr>
                  <td><xsl:value-of select="nombre"/></td>
                  <td>
                    <xsl:attribute name="style">
                      <xsl:if test="contains(ubicacion, 'Exterior')">
                        color: blue; font-weight: bold;
                      </xsl:if>
                    </xsl:attribute>
                    <xsl:value-of select="ubicacion"/>
                  </td>
                  <td>
                    De <xsl:value-of select="horarioapertura"/> a <xsl:value-of select="horariocierre"/>
                  </td>
                </tr>
              </xsl:if>
            </xsl:for-each>
          </table>
        </main>
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>