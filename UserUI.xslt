<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:frmwrk="Corel Framework Data"
                exclude-result-prefixes="frmwrk">
  <xsl:output method="xml" encoding="UTF-8" indent="yes" />
  <frmwrk:uiconfig>
    <frmwrk:compositeNode xPath="/uiConfig/commandBars/commandBarData[@guid='03caf217-4db7-57e2-be0f-1c8fe1e34014']" />
    <!-- CorelDRAW's Dockers/Window menu. This gives users a visible fallback
         when a custom toolbar has been compressed by the current workspace. -->
    <frmwrk:compositeNode xPath="/uiConfig/commandBars/commandBarData[@guid='3eaa9bbe-28fd-4672-9128-02974ee96332']" />
    <frmwrk:compositeNode xPath="/uiConfig/frame" />
  </frmwrk:uiconfig>
  <xsl:template match="node()|@*">
    <xsl:copy><xsl:apply-templates select="node()|@*" /></xsl:copy>
  </xsl:template>

  <!-- Add SGCDR to CorelDRAW's existing dockers menu. -->
  <xsl:template match="commandBarData[@guid='3eaa9bbe-28fd-4672-9128-02974ee96332']/menu">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*" />
      <xsl:if test="not(./item[@guidRef='064d3b3b-3c81-565d-8c48-7ac3d920cbd7'])">
        <item guidRef="064d3b3b-3c81-565d-8c48-7ac3d920cbd7" />
      </xsl:if>
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
