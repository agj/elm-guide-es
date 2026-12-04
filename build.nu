let target_address = "https://intro-elm.funcional.club"

let paths = [
  "/appendix/function_types.html"
  "/appendix/types_as_bits.html"
  "/appendix/types_as_sets.html"
  "/architecture/buttons.html"
  "/architecture/checkboxes.md"
  "/architecture/forms.html"
  "/architecture/hints.mp4"
  "/architecture/index.html"
  "/architecture/radio_buttons.md"
  "/architecture/text_fields.html"
  "/architecture/try.png"
  "/core_language.html"
  "/effects/diagrams"
  "/effects/http.html"
  "/effects/index.html"
  "/effects/json.html"
  "/effects/random.html"
  "/effects/time.html"
  "/error_handling/index.html"
  "/error_handling/maybe.html"
  "/error_handling/result.html"
  "/get_started.html"
  "/index.html"
  "/install/editor.html"
  "/install/elm.html"
  "/install/images/editor.png"
  "/install/images/terminal.png"
  "/install/index.html"
  "/install/terminal.html"
  "/interop/custom_elements.html"
  "/interop/flags.html"
  "/interop/index.html"
  "/interop/json.html"
  "/interop/limits.html"
  "/interop/ports.html"
  "/next_steps.html"
  "/optimization/asset_size.html"
  "/optimization/diagrams"
  "/optimization/index.html"
  "/optimization/keyed.html"
  "/optimization/lazy.html"
  "/reuse/modules.html"
  "/types/custom_types.html"
  "/types/index.html"
  "/types/pattern_matching.html"
  "/types/reading_types.html"
  "/types/type_aliases.html"
  "/types/union_types.html"
  "/webapps/index.html"
  "/webapps/modules.html"
  "/webapps/navigation.html"
  "/webapps/structure.html"
  "/webapps/url_parsing.html"
]

def write_page [path : string] : nothing -> nothing {
  let url = $"($target_address)($path)"
    | str replace --regex '/index[.]html$' ''

  $"<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv=\"refresh\" content=\"0; url=($url)\" />
  </head>
  <body>
    <p>
      Esta página fue reubicada; te estamos redirigiendo.
      Si no funciona la redirección, <a href=\"($url)\">apreta este link</a>.
    </p>
  </body>
</html>"
    | save --force  $"output($path)" 
}

$paths | each { write_page $in }

print "✅ Done!"
