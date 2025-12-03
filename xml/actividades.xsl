<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  
  <xsl:variable name="mes" select="'11'"/>
  
  <xsl:template match="/">
    <html lang="es">
      <head>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
        <meta charset="utf-8"/>
        <title>Actividades</title>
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
          <h1>Actividades de Noviembre</h1>
          <xsl:apply-templates select="jardinBotanico/actividades">
          </xsl:apply-templates>
        </main>
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>
  
  <xsl:template match="actividades">
    <xsl:apply-templates select="actividad[substring(fechaHora, 6, 2) = $mes]">
      <xsl:sort select="fechaHora" order="ascending"/>
    </xsl:apply-templates>
  </xsl:template>
  
  <xsl:template match="actividad">
    <div class="actividad" style="border-bottom: 1px solid #999; margin-bottom: 20px;">
      <h2><xsl:value-of select="titulo"/></h2>
      
      <p><strong>Total Responsables: </strong> <xsl:value-of select="count(responsables/responsable)"/></p>
      
      <p><strong>Ubicación: </strong> <xsl:value-of select="@sala"/></p>
      
      <p>
        <strong>Fecha: </strong> <xsl:value-of select="substring-before(fechaHora, 'T')"/> 
        <strong> Hora: </strong> <xsl:value-of select="substring-after(fechaHora, 'T')"/>
      </p>
      
      <p><strong>Contactos:</strong></p>
      <ul>
        <xsl:apply-templates select="responsables/responsable"/>
      </ul>
    </div>
  </xsl:template>
  
  <xsl:template match="responsable">
    <li>
      <xsl:value-of select="nomresponsable"/> - 
      <a href="mailto:{email}"><xsl:value-of select="email"/></a>
    </li>
  </xsl:template>
  
</xsl:stylesheet>