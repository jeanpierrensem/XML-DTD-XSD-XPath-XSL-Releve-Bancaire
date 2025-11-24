<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:template match="/">
        <html>
            <head>
                <title> Releve de type CREDIT</title>
            </head>
            <body>
                <xsl:for-each select="releve">
                    <ul>
                        <li>RIB : <xsl:value-of select="@rib"/></li> 
                    </ul>
                    <ul>
                        <li>Date : <xsl:value-of select="dateReleve"/></li> 
                    </ul>
                    <ul>
                        <li>Type Opération : <b> CREDIT </b></li> 
                    </ul>
                    
                    <table border="1" width="90%">
                        <thead>
                            <th> Montant </th>  <th> Date </th>  <th> Description </th>
                        </thead>
                        <tbody>
                             <xsl:for-each select="operations/operation[@type='CREDIT']">
                                 <tr>
                                   
                                     <td><xsl:value-of select="@montant"/></td>  
                                     <td><xsl:value-of select="@date"/></td>  
                                     <td><xsl:value-of select="@description"/></td>
                                 </tr>
                                 
                             </xsl:for-each>
                            <tr > 
                                <td ><b>Total des opérations de crédit </b></td> 
                                <td colspan="2"><b> <xsl:value-of select="sum(operations/operation[@type='CREDIT']/@montant)"/></b></td>
                                
                            </tr>
                        </tbody>
                    </table>
                    
                </xsl:for-each>
                
            </body>
        </html>
        
    </xsl:template>
    
</xsl:stylesheet>