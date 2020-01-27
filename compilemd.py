import markdown
import sys

inputfile = sys.stdin
outputfile = sys.stdout

extensions = ['fenced_code', 'smarty', 'toc']

markdown = markdown.Markdown(extensions=extensions, output_format="html5")
html = markdown.convert(inputfile.read())

output = """
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="../github-markdown-css/github-markdown.css">
        <style>
            body {
                    background-color: white;
                    color: black;
                    font-family: sans;
                    line-height: 1.7em;
            }
            .markdown-body {
                    box-sizing: border-box;
                    min-width: 200px;
                    max-width: 1100px;
                    margin: 0 auto;
                    padding: 45px;
            }

            @media (max-width: 767px) {
                    .markdown-body {
                            padding: 15px;
                    }
            }
        </style>
    </head>

    <article class="markdown-body">
"""

output += html

output += """
    </article>

</html>
"""

outputfile.write(output)
