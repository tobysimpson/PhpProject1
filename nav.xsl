<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="utf-8" indent="yes"/>

    <xsl:template name="head">
        <a href="https://toby.euler.usi.ch/index.php">
            <img style="width:100px; height:auto;" src="https://toby.euler.usi.ch/img/logo_usi1.svg"/>
        </a>
    </xsl:template>    
    
    
    <xsl:template name="page">
        <html>
            <head>
                <title></title>
                <link rel="stylesheet" href="https://toby.euler.usi.ch/styles.css"/>
                <!--<script src="xmlhttp.js"></script>-->
                <!--<script src="bal.js"></script>-->
            </head>
            <body>
                <!--layout--> 
                <table width="100%">
                    <tr>
                        <!--logo--> 
                        <td style="width:120px;">
                            <a href="https://toby.euler.usi.ch/index.php">
                                <img style="width:100px; height:auto;" src="https://toby.euler.usi.ch/img/logo_usi1.svg"/>
                            </a>
                        </td>
                        <!--head--> 
                        <td style="vertical-align:bottom;">
                            
                        </td>
                    </tr>
                    <tr>
                        <!-- navigation -->
                        <td width="120px" style="vertical-align:top">
                            <xsl:call-template name="menu"/>
                        </td>
                        <!-- body -->
                        <td style="vertical-align:top">
                            <xsl:apply-templates/>
                        </td>
                    </tr>
                </table>
            </body>
        </html>
    </xsl:template>
    

    <xsl:template name="menu">
        <table width="100%" class="table2">
            <tr>
                <th style="text-align:left">series</th>
            </tr>
            <tr>
                <td>
                    <a href="prm.php?mth=brw&amp;prm_id=2423">browse</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="prm.php?mth=sch">search</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="prm.php?mth=tre">tree</a>
                </td>
            </tr>

            <tr>
                <td>
                    <a href="prm.php?mth=pth">path</a>
                </td>
            </tr>

            <tr>
                <th style="text-align:left">data</th>
            </tr>
            <tr>
                <td>
                    <a href="rpt.php?mth=lst">download</a>
                </td>
            </tr>
            <!--            <tr>
                <td>
                    <a href="tpl.php?mth=lst">template</a>
                </td>
            </tr>-->
            <tr>
                <td>
                    <a href="upl.php?mth=nav">upload</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="upl.php?mth=hst">history</a>
                </td>
            </tr>
            <tr>
                <th style="text-align:left">raw data</th>
            </tr>
            <tr>
                <td>
                    <a href="raw.php?mth=lst">download</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="raw.php?mth=nav">upload</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="upl.php?mth=hst">history</a>
                </td>
            </tr>
            <tr>
                <th style="text-align:left">mcda</th>
            </tr> 
            <tr>
                <td>
                    <a href="scn.php?mth=sps">pathway</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="shk.php?mth=lst">shock</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="scn.php?mth=htm">scenario</a>
                    <xsl:text> (</xsl:text>
                    <a href="scn.php?mth=csv">csv</a>
                    <xsl:text>)</xsl:text>
                </td>
            </tr>
            <!--            <tr>
                <td>
                    <a href="ind.php?mth=lst">indicator</a>
                </td>
            </tr>-->
            <!--            <tr>
                <td>
                    <a href="ind.php?mth=scn">indicator/scenario</a>
                </td>
            </tr>-->
            <!--            <tr>
                <td>
                    <a href="ind.php?mth=nav">report</a>
                </td>
            </tr>-->
            <!--            <tr>
                <td>
                    <a href="mc.php?mth=test1&amp;mc_id=1">mc_test1</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="mc.php?mth=test2">mc_test2</a>
                </td>
            </tr>-->
            <tr>
                <td>
                    <a href="mc.php?mth=lst">analysis</a>
                </td>
            </tr>
           
            <tr>
                <th style="text-align:left">afr</th>
            </tr>
            <tr>
                <td>
                    <a href="afr.php?mth=prm">afr_prm</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="afr.php?mth=cal">afr_cal</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="afr.php?mth=upd">afr_upd</a>
                </td>
            </tr>
            
            
            <tr>
                <th style="text-align:left">des</th>
            </tr>
            <tr>
                <td>
                    <a href="des.php?mth=prm">des_prm</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="des.php?mth=cal1">des_cal1</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="des.php?mth=cal2">des_cal2</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="des.php?mth=cal3">des_cal3</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="des.php?mth=upd">des_upd</a>
                </td>
            </tr>
            
            
            <tr>
                <th style="text-align:left">compare</th>
            </tr>
            <!--            <tr>
                <td>
                    <a href="cmp.php?mth=shk1&amp;prm_id=19988">shk1</a>
                </td>
            </tr>-->

            <tr>
                <td>
                    <a href="cmp.php?mth=vlm1">vlm1</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="cmp.php?mth=shk2">shk2</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="cmp.php?mth=shk3">shk3</a>
                </td>
            </tr>
            <tr>
                <td>
                    <a href="cmp.php?mth=bas1">bas1</a>
                </td>
            </tr>
            <tr>
                <th style="text-align:left">grid</th>
            </tr>
            <tr>
                <td>
                    <a href="grd.php?mth=plt1">plot1</a>
                </td>
            </tr>
            <tr>
                <th style="text-align:left">test</th>
            </tr>
            <tr>
                <td>
                    <a href="itm.php?mth=lst">list</a>
                </td>
            </tr>
        </table>
        <p>SWEET-SURE a consortium funded by the Swiss Federal Office of Energy's SWEET programme and coordinated by the Paul Scherrer Institute (PSI).</p>
        <p>The authors bear sole responsibility for the conclusions and the results presented in this publication.</p>    
    </xsl:template>
</xsl:stylesheet>
