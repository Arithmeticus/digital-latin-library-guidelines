<?xml version="1.0" encoding="UTF-8"?>
<sch:schema xmlns:sch="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt3"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:sqf="http://www.schematron-quickfix.com/validator/process"
    xmlns:tei="http://www.tei-c.org/ns/1.0">
    <sch:ns uri="http://www.w3.org/1999/XSL/Transform" prefix="xslt"/>
    <sch:ns uri="http://www.tei-c.org/ns/1.0" prefix="tei"/>
    <sch:pattern>
        <sch:title>Structural rules</sch:title>
        <sch:rule context="tei:titleStmt">
            <sch:assert test="tei:author">There must be an author.</sch:assert>
            <sch:assert test="tei:editor">There must be an editor.</sch:assert>
        </sch:rule>
        <sch:rule context="tei:fileDesc">
            <sch:assert test="tei:editionStmt">There must be an edition statement.</sch:assert>
        </sch:rule>
    </sch:pattern>
    <sch:pattern>
        <sch:title>Text assertions</sch:title>
        <sch:rule context="tei:title | tei:edition">
            <sch:assert test="normalize-space(.)"><sch:value-of select="name(.)"/> should not be
                empty.</sch:assert>
        </sch:rule>
        <sch:rule context="text()">
            <sch:report test="matches(., '(^|\s)to ?do(:|\s|$)', 'i')" role="warning">Pending task:
                    <sch:value-of
                    select="analyze-string(., '(^|\s)to ?do(:|\s|$)(.+)', 'i')/*:match/*:group[@nr eq '3']"
                /></sch:report>
        </sch:rule>

    </sch:pattern>

</sch:schema>
