<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet exclude-result-prefixes="#all" version="3.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:template as="element()+" name="my-template">
		<whitespace-only xml:space="preserve">&#x09;&#x0A;&#x0D;&#x20;</whitespace-only>
		<usual>&#x09;&#x0A;&#x0D;&#x20;foo</usual>
	</xsl:template>
</xsl:stylesheet>
