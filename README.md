<img align="right" width="250" height="47" alt="gematik GmbH" src="img/Gematik_Logo_Flag_With_Background.png"/> <br/>

# Base IG Template for gematik FHIR Implementation Guides

This template is based on the new `fhir2.base.template` provided by HL7 FHIR and serves as the base for developing gematik FHIR Implementation Guides. It already includes a basic German translation of the template user interface.


## Using the template

In your Implementation Guide (IG), add or update the following line in the existing [IG] section of ig.ini to follow this repository's main branch.

```ini
template = https://github.com/gematik/fhir2-ig-template
```


To use German as the default language, add i18n-default-lang to the existing parameters section of sushi-config.yaml.

```yaml
parameters:
  i18n-default-lang: de
```

Keep the following data files in your IG project. Rebuild the IG after changing them.

## Bibliography

### Define and cite sources

Create `input/data/bibliography.yaml`. Give each source a unique, case-sensitive key.

```yaml
entries:
  - key: FHIR-R4
    author: HL7
    title: FHIR Release 4
    link: https://hl7.org/fhir/R4/
  - key: ISIK
    author: gematik
    title: Informationstechnische Systeme in Krankenhäusern
    link: https://www.gematik.de/anwendungen/isik
```

Use the key in square brackets in your Markdown text.

```markdown
The profiles use [FHIR-R4]. For the hospital use case, see [ISIK].
```

When the page loads, the browser turns each matching citation into a link to the source. Hovering over it shows the author and title. Clicking it opens the source in a new tab. Unknown keys and citations inside existing links stay unchanged.

### Display a bibliography table

Add the following Liquid include to a page such as `input/pagecontent/references.md`. The table lists all entries in file order, including sources that have no inline citation.

```liquid
{% include bibliography.html %}
```

To split the table into sections, filter by the exact value of `author`. Separate multiple names with commas and no extra spaces. Exclusions take precedence.

```liquid
## Standards

{% include bibliography.html authors="HL7,ISO" %}

## Other sources

{% include bibliography.html excludeAuthors="HL7,ISO" %}
```

The filters apply only to the table. Inline citations still work throughout the IG.

## Ballot feedback through GitHub Issues

During a ballot, reviewers can click a speech bubble beside a heading or requirement to open a GitHub issue form in a new tab. The form includes a link back to the relevant section. Reviewers enter their feedback and submit the issue themselves. The template does not record votes or submit issues automatically.

### 1. Configure the IG

Add these settings to `input/data/constants.yaml`. Replace `OWNER` and `REPOSITORY` with the GitHub account and repository that should receive feedback. Enable Issues in that repository.

```yaml
ballot: true
ballotIssueGithubLink: "https://github.com/OWNER/REPOSITORY/issues/new?template=ballot.yml"
ballotLinkParameter: page-link
```

### 2. Create the issue form

In the **receiving repository**, add `.github/ISSUE_TEMPLATE/ballot.yml` to the default branch.

For this German example, create the `kommentierung` label in the receiving repository if it does not already exist. Reviewers must describe the problem and identify the affected page. Suggestions, screenshots and additional context are optional.

```yaml
name: "Kommentierung für den IG"
description: "Erstellen Sie einen Kommentar, um uns bei der Verbesserung des Implementierungsleitfadens oder der FHIR-Profile zu helfen."
title: "[Kommentierung] <title>"
labels:
  - kommentierung
body:
  - type: textarea
    id: issue-description
    attributes:
      label: "Beschreibung des Problems"
      description: Beschreiben Sie das Problem oder den Kommentar zum Implementierungsleitfaden oder FHIR-Profil.
      placeholder: Eine klare und präzise Beschreibung des Problems oder Kommentars zum Implementierungsleitfaden oder FHIR-Profil.
    validations:
      required: true
  - type: input
    id: page-link
    attributes:
      label: "Seite des IG oder FHIR-Profils"
      description: Nennen Sie den Titel oder geben Sie einen Link zur betroffenen Seite des Implementierungsleitfadens oder FHIR-Profils an.
      placeholder: Geben Sie einen Link oder Titel der betroffenen Seite oder des FHIR-Profils an.
    validations:
      required: true
  - type: textarea
    id: suggestion
    attributes:
      label: "Vorschlag zur Verbesserung"
      description: Machen Sie Vorschläge zur Verbesserung des Implementierungsleitfadens oder FHIR-Profils.
      placeholder: Ein klarer und präziser Vorschlag zur Verbesserung des Implementierungsleitfadens oder FHIR-Profils.
    validations:
      required: false
  - type: textarea
    id: screenshots
    attributes:
      label: "Screenshots"
      description: Fügen Sie gegebenenfalls Screenshots hinzu, um Ihr Problem oder Ihren Vorschlag zu erläutern.
      placeholder: Fügen Sie hier Screenshots hinzu.
    validations:
      required: false
  - type: textarea
    id: additional-context
    attributes:
      label: "Zusätzlicher Kontext"
      description: Fügen Sie hier weiteren Kontext oder Informationen zum Problem oder Vorschlag hinzu.
      placeholder: Fügen Sie hier weiteren Kontext oder Informationen zum Problem oder Vorschlag hinzu.
    validations:
      required: false
```

The filename must match the `template` query parameter. The input field's `id` must match `ballotLinkParameter`, which defaults to `page-link`. For details, see [GitHub's guide to creating issues with URL parameters](https://docs.github.com/en/issues/tracking-your-work-with-issues/using-issues/creating-an-issue#creating-an-issue-from-a-url-query).

### 3. Check the feedback link

Open the published IG and click a speech bubble. Check that **Seite des IG oder FHIR-Profils** contains the published page URL and the expected anchor. The template prefers the enclosing requirement's ID, then the heading's AnchorJS link, then the heading's ID. If none is available, it links to the page.

Use a published build for the ballot because the link comes from the reviewer's browser. A local preview would put a local URL in the issue form.

To close the feedback period, set `ballot: false` in `input/data/constants.yaml` and rebuild the IG. This removes the feedback buttons and leaves existing GitHub issues unchanged.


## License

Copyright 2026 gematik GmbH

Apache License, Version 2.0

See the [LICENSE](./LICENSE) for the specific language governing permissions and limitations under the License.

## Additional Notes and Disclaimer from gematik GmbH

1. Copyright notice: Each published work result is accompanied by an explicit statement of the license conditions for use. These are regularly typical conditions in connection with open source or free software. Programs described/provided/linked here are free software, unless otherwise stated.
2. Permission notice: Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
    1. The copyright notice (Item 1) and the permission notice (Item 2) shall be included in all copies or substantial portions of the Software.
    2. The software is provided "as is" without warranty of any kind, either express or implied, including, but not limited to, the warranties of fitness for a particular purpose, merchantability, and/or non-infringement. The authors or copyright holders shall not be liable in any manner whatsoever for any damages or other claims arising from, out of or in connection with the software or the use or other dealings with the software, whether in an action of contract, tort, or otherwise.
    3. The software is the result of research and development activities, therefore not necessarily quality assured and without the character of a liable product. For this reason, gematik does not provide any support or other user assistance (unless otherwise stated in individual cases and without justification of a legal obligation). Furthermore, there is no claim to further development and adaptation of the results to a more current state of the art.
3. Gematik may remove published results temporarily or permanently from the place of publication at any time without prior notice or justification.
4. Please note: Parts of this code may have been generated using AI-supported technology. Please take this into account, especially when troubleshooting, for security analyses and possible adjustments.
