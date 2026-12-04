<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="text" encoding="iso-8859-1"/>
    <xsl:strip-space elements="*" />
    
    
    <xsl:template match="root">

        <xsl:for-each select="tbl[1]/row[1]/@*">
            <xsl:value-of select="name()"/>
            <xsl:if test="not(position() = last())">
                <xsl:text>,</xsl:text>
            </xsl:if>
        </xsl:for-each>
 
        <xsl:text>&#xD;&#xA;</xsl:text>

 
        <xsl:for-each select="//root/tbl[1]/row">
            <xsl:for-each select="@*">
                <xsl:value-of select="."/>
                <xsl:if test="not(position() = last())">
                    <xsl:text>,</xsl:text>
                </xsl:if>
            </xsl:for-each>
            <xsl:if test="not(position() = last())">
                <xsl:text>&#xD;&#xA;</xsl:text>
            </xsl:if>
        </xsl:for-each>
 
    </xsl:template>
</xsl:stylesheet>
    
 