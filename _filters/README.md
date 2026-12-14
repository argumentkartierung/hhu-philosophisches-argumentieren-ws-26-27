# Argdown filters

## Argdown sandbox link filter

`argdown-sandbox-link-enhanced.lua` appends a small "(Sandbox ↗)" link to the
caption of every `ad-*` float that contains an `argdown` code block. The link
opens the snippet in the Argdown Sandbox.

Result: `Label (Sandbox ↗)` without caption text, `Label: text (Sandbox ↗)` otherwise.
`admap-*` floats get no link. A float with more than one argdown block is an error.

### Usage

Register the filter twice in the document YAML (both entries are required):

```yaml
filters:
  - path: ../../_filters/argdown-sandbox-link-enhanced.lua
    at: pre-ast
  - path: ../../_filters/argdown-sandbox-link-enhanced.lua
    at: post-render
```

- `pre-ast` adds the link before the website's `argdown-filter` rewrites the code block.
- `post-render` removes the colon Quarto puts after the label when there is no caption text.

Captions come from the last paragraph of the div or from an `ad-cap` attribute.
Link text and tooltip are the constants `LINK_TEXT` and `LINK_TITLE` in the filter.
In PDF output the arrow is a LaTeX math arrow, since Latin Modern lacks ↗.

## Argdown YAML stripping for PDF

`argdown-strip-yaml-pdf.lua` removes the leading `===` … `===` YAML front matter
(e.g. `webComponent: withoutHeader: true`) from an `argdown` code block in
**PDF/LaTeX output only**. It is opt-in per snippet via the class
`remove-yaml-for-pdf`:

````
```{.argdown .remove-yaml-for-pdf}
===
webComponent:
  withoutHeader: true
===
[T1]: Hauptthese
```
````

- Snippets without the class, and all HTML output, are unchanged.
- Register it at `pre-ast` **after** the sandbox link filter, so the sandbox link
  still contains the complete snippet (including the YAML header):

```yaml
filters:
  - path: ../../_filters/argdown-sandbox-link-enhanced.lua
    at: pre-ast
  - path: ../../_filters/argdown-strip-yaml-pdf.lua
    at: pre-ast
  - path: ../../_filters/argdown-sandbox-link-enhanced.lua
    at: post-render
```
