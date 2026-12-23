# Jinja2 — https://jinja.palletsprojects.com/
# ‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
# Highlighting only, for the default Jinja delimiters:
#   {% ... %} statements, {{ ... }} expressions, {# ... #} comments
# (custom delimiters / line statements are application-configured and
# cannot be detected from the file alone).

# Detection
# ‾‾‾‾‾‾‾‾‾

hook global BufCreate .*(\.jinja2?|\.j2)$ %{
    set-option buffer filetype jinja
}

# Initialization
# ‾‾‾‾‾‾‾‾‾‾‾‾‾

hook global WinSetOption filetype=jinja %{
    require-module jinja
}

hook -group jinja-highlight global WinSetOption filetype=jinja %{
    add-highlighter window/jinja ref jinja
    hook -once -always window WinSetOption filetype=.* %{
        remove-highlighter window/jinja
    }
}

provide-module jinja %[

require-module python

# Highlighters
# ‾‾‾‾‾‾‾‾‾‾‾‾

add-highlighter shared/jinja regions
add-highlighter shared/jinja/comment region '\{#-?' '-?#\}' fill comment

add-highlighter shared/jinja/statement region '\{%[+-]?' '[+-]?%\}' group
add-highlighter shared/jinja/statement/ ref python
add-highlighter shared/jinja/statement/ regex \{%[+-]?|[+-]?%\} 0:value
add-highlighter shared/jinja/statement/tests regex \b(boolean|callable|defined|divisibleby|eq|equalto|escaped|even|false|filter|float|ge|greaterthan|gt|in|integer|iterable|le|lessthan|lower|lt|mapping|ne|none|number|odd|sameas|sequence|string|test|true|undefined|upper)\b 0:builtin
add-highlighter shared/jinja/statement/functions regex \b(cycler|dict|joiner|lipsum|namespace|range)\b 0:function
add-highlighter shared/jinja/statement/control regex \b(((end)?(for|if|with))|(break|continue|elif|else))\b 0:keyword
add-highlighter shared/jinja/statement/macro regex \b(((end)?(call|macro)))\b 0:keyword
add-highlighter shared/jinja/statement/extensions regex \b(((end)?(block|trans))|(pluralize))\b 0:keyword
add-highlighter shared/jinja/statement/ regex \b((end)?(autoescape|debug|raw|set))\b 0:keyword
add-highlighter shared/jinja/statement/ regex \b(as|do|extends|from|import|include)\b 0:keyword
add-highlighter shared/jinja/statement/ regex \b(scoped|required)\b 0:meta
add-highlighter shared/jinja/statement/ regex \bignore\s+missing\b 0:meta
add-highlighter shared/jinja/statement/ regex \bwith(out)?\s+context\b 0:meta
add-highlighter shared/jinja/statement/filters regex \b(?:(?:(filter)\s+|\|\s*)(abs|attr|batch|capitalize|center|count|d|default|dictsort|e|escape|filesizeformat|first|float|forceescape|format|groupby|indent|int|items|join|last|length|list|lower|map|max|min|pprint|random|reject|rejectattr|replace|reverse|round|safe|select|selectattr|slice|sort|string|striptags|sum|title|tojson|trim|truncate|unique|upper|urlencode|urlize|wordcount|wordwrap|xmlattr)|(endfilter))\b 1:keyword 3:keyword 2:builtin

add-highlighter shared/jinja/expression region \{\{[+-]?(?!\{) [+-]?(?<!\})\}\} group
add-highlighter shared/jinja/expression/ ref python
add-highlighter shared/jinja/expression/ regex \{\{[+-]?|[+-]?(?<!\})\}\} 0:value
add-highlighter shared/jinja/expression/filters regex \|\s*(abs|attr|batch|capitalize|center|count|d|default|dictsort|e|escape|filesizeformat|first|float|forceescape|format|groupby|indent|int|items|join|last|length|list|lower|map|max|min|pprint|random|reject|rejectattr|replace|reverse|round|safe|select|selectattr|slice|sort|string|striptags|sum|title|tojson|trim|truncate|unique|upper|urlencode|urlize|wordcount|wordwrap|xmlattr)\b 1:builtin

]
