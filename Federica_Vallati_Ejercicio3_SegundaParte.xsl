<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:output method="html" encoding="iso-8859-1" omit-xml-declaration="yes"/>

    <!-- Plantilla principal para transformar el XML en HTML -->
    <xsl:template match="/">
        <html lang="es">
            <head>
                <title>Catálogo de Clásicos Literarios</title>
                <!-- Agregar favicon dinámicamente -->
                 <link rel="icon" type="image/vnd.microsoft.icon">
					<xsl:attribute name="href">
						<xsl:value-of select="'https://opac.sbn.it/o/iccu-sbn-theme/images/favicon.ico'"/>
					</xsl:attribute>
				</link>
			</head>
            
			<body bgcolor="#F0F8FF">
                <h1>Catálogo de Clásicos Literarios</h1>
                <!-- Tabla para mostrar el catálogo -->
                <table>
                    <tr>
                        <th bgcolor="#f5b7b1">ID</th>
                        <th bgcolor="#E6E6FA">Título</th>
                        <th bgcolor="#FFE4E1">Autor</th>
                        <th bgcolor="#E0FFFF">Género</th>
                        <th bgcolor="#D8BFD8">Precio</th>
                        <th bgcolor="#B0E0E6">Fecha de Publicación</th>
                    </tr>
                    <!-- Bucle para recorrer cada libro -->
                    <xsl:for-each select="/catalogo/libro">
                        <!-- Ordeno los libros por el ID -->
                        <xsl:sort select="id" order="ascending" />

                        <tr>
                            <!-- Muestro el ID como un atributo -->
                            <td bgcolor="#f5b7b1"><xsl:value-of select="@id" /></td>
							<xsl:text>&#10;</xsl:text>
                            <!-- Muestra el título de cada libro -->
                            <td bgcolor="#E6E6FA"><xsl:value-of select="titulo" />
								<xsl:if test="titulo = 'Cien años de soledad'">
								(NO tiene adaptación cinematográfica)
								</xsl:if>
							</td>
							<xsl:text>&#10;</xsl:text>
                            <!-- Muestro el autor de cada libro -->
                            <td bgcolor="#FFE4E1">
							<xsl:choose>
								<xsl:when test="autor = 'Miguel de Cervantes'">
									 <xsl:value-of select="concat(autor, ' (Español)')"/>
								</xsl:when>
								<xsl:when test="autor = 'Gabriel García Márquez'">
									 <xsl:value-of select="concat(autor, ' (Colombiano)')"/>
								</xsl:when>
								<xsl:when test="autor = 'George Orwell'">
									 <xsl:value-of select="concat(autor, ' (Británico)')"/>
								</xsl:when>
								<xsl:when test="autor = 'J.R.R. Tolkien'">
									 <xsl:value-of select="concat(autor, ' (Británico)')"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="autor" />
								</xsl:otherwise>
							</xsl:choose>
							</td>
							<xsl:text>&#10;</xsl:text>
                            <!-- Muestro el género de cada libro -->
                            <td bgcolor="#E0FFFF"><xsl:value-of select="genero" /></td>
							<xsl:text>&#10;</xsl:text>
                            <!-- Muestro el precio con formato y añado el texto "euros" -->
                            <td bgcolor="#D8BFD8">
                                <xsl:value-of select="precio" /> 
								<xsl:text> euros</xsl:text>
                            </td>
							<xsl:text>&#10;</xsl:text>
                            <!-- Muestro la fecha de publicación -->
                            <td bgcolor="#B0E0E6"><xsl:value-of select="fecha_publicacion" /></td>
							<xsl:text>&#10;</xsl:text>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
