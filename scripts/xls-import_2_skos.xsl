<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:skos="http://www.w3.org/2004/02/skos/core#" 
    xmlns:dc="http://purl.org/dc/elements/1.1/"
    xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
    
    exclude-result-prefixes="xs"
    version="2.0">
    
  
    
    <xsl:template match="//root">
        <xsl:text>&#xa;</xsl:text>
        
        <rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
            xmlns:skos="http://www.w3.org/2004/02/skos/core#"
            xmlns:dc="http://purl.org/dc/terms/"
            xmlns:rdfs="http://www.w3.org/2000/01/rdf-schema#">
            
            <skos:ConceptScheme rdf:about="http://vocabs.acdh.oeaw.ac.at/schnitzler-werke">
                <dc:title xml:lang="de">Arthur Schnitzler: Werke – Taxonomie</dc:title>
                <dc:creator>Ingo Börner</dc:creator>
                <dc:creator>Isabella Schwentner</dc:creator>
                <dc:publisher>ACDH – Austrian Centre for Digital Humanities</dc:publisher>
                <dc:language>German</dc:language>
                <dc:subject xml:lang="de">Editionswissenschaft</dc:subject>
                
                <!-- <dc:source rdf:resource=""/> -->
                <rdfs:seeAlso rdf:resource="https://schnitzler-werke.acdh.oeaw.ac.at"/>
            </skos:ConceptScheme>
            
            <xsl:text>&#xa;</xsl:text>
            <xsl:text>&#xa;</xsl:text>
            <xsl:text>&#xa;</xsl:text>
        
            <xsl:for-each select="./row">
                
                <xsl:variable name="id" select="./vorläufige-ID/string()"/>
                <xsl:variable name="prefLabel_de" select="./skos:prefLabel_de/text()"/>
                <xsl:variable name="prefLabel_en" select="./skos:prefLabel_en>/text()"/>
                <xsl:variable name="prefLabel_fr" select="./skos:prefLabel_fr/text()"/>
                <xsl:variable name="altLabel_de" select="./skos:altLabel_de/text()"/>
                
                <xsl:variable name="definition" select="normalize-space(./skos:definition/text())"/>
                
                
                <xsl:variable name="source" select="./dc:source/text()"/>
                
                
                <skos:Concept rdf:about="{concat('http://vocabs.acdh.oeaw.ac.at/schnitzler-werke#', string($id))}">
                    <skos:prefLabel xml:lang="de"><xsl:value-of select="$prefLabel_de"/></skos:prefLabel>
                    <skos:definition xml:lang="de"><xsl:value-of select="$definition"/></skos:definition>
                </skos:Concept>
                
                
                
                
                
                <xsl:text>&#xa;&#xa;&#xa;&#xa;</xsl:text>
                
            </xsl:for-each>
        
        
        
        </rdf:RDF>
        
        
    </xsl:template>
    
    
</xsl:stylesheet>