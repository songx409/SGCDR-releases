<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:frmwrk="Corel Framework Data"
                exclude-result-prefixes="frmwrk">
  <xsl:output method="xml" encoding="UTF-8" indent="yes" />
  <frmwrk:uiconfig>
    <frmwrk:applicationInfo userConfiguration="true" />
  </frmwrk:uiconfig>
  <xsl:template match="node()|@*">
    <xsl:copy><xsl:apply-templates select="node()|@*" /></xsl:copy>
  </xsl:template>

  <xsl:template match="uiConfig/items">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*" />
      <!-- One WPF item for the entire row. Use a new ID so CorelDRAW does not
           reuse the geometry saved for the previous segmented toolbar. -->
      <itemData guid="efd8afd0-1a4a-51cf-a2e8-aed5d0e78c73"
                type="wpfhost"
                hostedType="Addons\SGCDR\SGCDR.dll,SGCDR.SonGuoToolbar"
                enable="true" />
      <!-- Menu/check-button entry for the real Docker. -->
      <itemData guid="064d3b3b-3c81-565d-8c48-7ac3d920cbd7"
                type="checkButton"
                check="*Docker('80213a47-3be6-5e75-bde5-0ee9efba33d0')"
                noBmpOnMenu="true"
                userCaption="SG"
                dynamicCategory="fda5ac3a-6cf6-46b4-89b0-80a6abdbb2f2"
                enable="true" />
      <itemData guid="8178419e-dfa3-5c6f-b095-64a4e1fa3049"
                type="wpfhost"
                hostedType="Addons\SGCDR\SGCDR.dll,SGCDR.SonGuoDock"
                enable="true" />
    </xsl:copy>
  </xsl:template>

  <xsl:template match="uiConfig/commandBars">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*" />
      <xsl:if test="not(commandBarData[@guid='03caf217-4db7-57e2-be0f-1c8fe1e34014'])">
      <commandBarData guid="03caf217-4db7-57e2-be0f-1c8fe1e34014"
                        nonLocalizableName="SGCDRToolbar"
                        userCaption="SG"
                        locked="false"
                        movable="true"
                        canFloat="true"
                        allowDock="true"
                        customizable="true"
                        visible="true"
                        type="toolbar"
                        dock="top">
          <toolbar dock="top" itemFace="textRightOfImage">
            <item guidRef="efd8afd0-1a4a-51cf-a2e8-aed5d0e78c73" dock="top" />
          </toolbar>
        </commandBarData>
      </xsl:if>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="uiConfig/dockers">
    <xsl:copy>
      <xsl:apply-templates select="node()|@*" />
      <dockerData guid="80213a47-3be6-5e75-bde5-0ee9efba33d0"
                  userCaption="SG"
                  wantReturn="true"
                  focusStyle="noThrow">
        <container>
          <item dock="fill" margin="0,0,0,0" guidRef="8178419e-dfa3-5c6f-b095-64a4e1fa3049" />
        </container>
      </dockerData>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="uiConfig/containers/container[@guid='bee85f91-3ad9-dc8d-48b5-d2a87c8b2109']/container[@guid='Framework_MainFrame-layout']/dockHost[@guid='894bf987-2ec1-8f83-41d8-68f6797d0db4']/toolbar[@guidRef='c2b44f69-6dec-444e-a37e-5dbf7ff43dae']">
    <xsl:copy-of select="." />
    <xsl:if test="not(//toolbar[@guidRef='03caf217-4db7-57e2-be0f-1c8fe1e34014'])">
      <toolbar guidRef="03caf217-4db7-57e2-be0f-1c8fe1e34014" dock="top" />
    </xsl:if>
  </xsl:template>
</xsl:stylesheet>
