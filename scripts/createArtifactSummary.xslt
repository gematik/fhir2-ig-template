<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:html="http://www.w3.org/1999/xhtml" xmlns="http://www.w3.org/1999/xhtml" xmlns:f="http://hl7.org/fhir">
  <xsl:output method="xml" encoding="utf-8" indent="yes" omit-xml-declaration="yes"/>
  <xsl:param name="columns" select="3"/>
  <xsl:param name="version"/>
  <xsl:param name="globals"/>
  <xsl:param name="termparams"/>
  <xsl:template match="f:ImplementationGuide">
    <!-- Both views read artifactsTable.json. Keep IG values out of Liquid source. -->
    <xsl:text>{% assign lang = page.path | split: "/" | first %}</xsl:text>
    <div class="markdown-toc" data-fhir="generated">
      <p>{{site.data.stringsBase[lang]['Contents'] | escape_once}}:</p>
      <ul>
        <xsl:if test="$globals='Y'">
          <li>
            <a href="#globals">{{site.data.stringsBase[lang]['Globals'] | escape_once}}</a>
          </li>
        </xsl:if>
        <xsl:if test="$termparams='Y'">
          <li>
            <a href="#termparams">{{site.data.stringsBase[lang]['TermParameters'] | escape_once}}</a>
          </li>
        </xsl:if>
        <xsl:for-each select="f:definition/f:grouping">
          <xsl:call-template name="group"/>
          {% if rows.size != 0 %}
          <li><a href="#{position()}">{{ groupLabel | escape }}</a></li>
          {% endif %}
        </xsl:for-each>
      </ul>
    </div>
    <div data-fhir="generated">
      <p>{{site.data.stringsBase[lang]['ArtifactsIntro'] | escape_once}}</p>
      <xsl:if test="$globals='Y'">
        <a name="globals">
          <xsl:value-of select="' '"/>
        </a>
        <h3>{{site.data.stringsBase[lang]['GlobalProfiles'] | escape_once}}</h3>
        {% assign globals = "globals-table-" | append: lang | append: ".xhtml" %}
        {% include {{globals}} %}
      </xsl:if>
      <xsl:if test="$termparams='Y'">
        <a name="termparams">
          <xsl:value-of select="' '"/>
        </a>
        <h3>{{site.data.stringsBase[lang]['TermParameters'] | escape_once}}</h3>
        {% assign termparams = "expansion-params-" | append: lang | append: ".xhtml" %}
        {% include {{termparams}} %}
      </xsl:if>
      <xsl:for-each select="f:definition/f:grouping">
        <xsl:call-template name="group"/>
        {% if rows.size != 0 %}
        <h3 id="{position()}">{{ groupLabel | escape }}</h3>
        {% assign descKey = group.groupingName | append: 'Desc' %}
        {% assign groupHtml = site.data.fhir.ig.artifactDescriptionsHtml.groupings[group.groupingId] %}
        {% if site.data.stringsArtifacts[lang][descKey] %}
          <p>{{ site.data.stringsArtifacts[lang][descKey] | escape }}</p>
        {% else %}
          {% comment %}Publisher-rendered group description{% endcomment %}
          {{ groupHtml[lang] | default: groupHtml.src }}
        {% endif %}
        <table class="grid">
          <col style="width:20%"/>
          <tbody>
            {% for row in rows %}
            {% assign item = site.data.resources[row.ref] %}
            {% assign label = row.title[lang] | default: row.title.src | default: row.ref %}
            <tr>
              <td>{% include gem-artifact-link.html path=row.url label=label ref=row.ref %}</td>
              <td>{% include gem-artifact-description.html item=item ref=row.ref lang=lang %}</td>
            </tr>
            {% endfor %}
          </tbody>
        </table>
        {% endif %}
      </xsl:for-each>
    </div>
  </xsl:template>

  <xsl:template name="group">
    {% assign rows = site.data.artifactsTable | where: "groupingPos", <xsl:value-of select="position()"/> %}
    {% assign group = rows | first %}
    {% assign nameKey = group.groupingName | append: 'Name' %}
    {% assign groupLabel = site.data.stringsArtifacts[lang][nameKey] | default: group.groupingName %}
  </xsl:template>
</xsl:stylesheet>
