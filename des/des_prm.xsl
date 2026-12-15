<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="utf-8"/>
    
    <xsl:include href="../nav.xsl"/>
    
    <xsl:template match="/">
        <xsl:call-template name="page"/> 
    </xsl:template>
    
    
    <xsl:decimal-format name="fmt1" decimal-separator="." grouping-separator="," NaN=""/>

    <xsl:template match="root">
        
        <table class="table1">
            <tr>
                <th>des_id</th>
                <th>grp_id</th>
                <th>grp_name</th>
                <th>agg_id</th>
                <th>agg_name</th>
                <th>prm_id</th>
                <th>path</th>
                <th>w</th>
            </tr>
            <xsl:apply-templates select="tbl[1]/row"/>
        </table>
    </xsl:template>
    

    
    
    <xsl:template match="root/tbl[1]/row">
        <tr>
            <td>
                <xsl:value-of select="@des_id"/>
            </td>
            <td>
                <xsl:value-of select="@grp_id"/>
            </td>
            <td style="text-align:left;">
                <xsl:value-of select="@grp_name"/>
            </td>
            <td>
                <xsl:value-of select="@agg_id"/>
            </td>
            <td style="text-align:left;">
                <xsl:value-of select="@agg_name" />
            </td>
            <td>
                <a href="https://toby.euler.usi.ch/prm.php?mth=brw&amp;prm_id={@prm_id}">
                    <xsl:value-of select="@prm_id"/>
                </a>
            </td>
            <td style="text-align:left;">
                <xsl:value-of select="@path"/>
            </td>
            <td>
                <xsl:value-of select="@w"/>
            </td>
        </tr>
    </xsl:template>
</xsl:stylesheet>