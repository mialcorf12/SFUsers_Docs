#!/bin/bash

function build_html() {
    local input_md=$1
    local output_html=$2
    local title=$3

    # Generate raw HTML content from markdown
    npx marked -i "$input_md" > temp_content.html

    # Build the final HTML with wrapper and JS
    cat << HTML_EOF > "$output_html"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$title | uLab Systems</title>
    <!-- Favicon -->
    <link rel="icon" type="image/png" href="icon.png">
    <link rel="stylesheet" href="guide-styles.css">
</head>
<body>
    <div class="ulab-layout">
        <!-- Sidebar Menu -->
        <aside class="ulab-sidebar">
            <div class="sidebar-header">
                <img src="icon.png" alt="uLab Systems Logo" class="sidebar-logo">
                Contents
            </div>
            <nav id="toc-menu"></nav>
        </aside>
        
        <!-- Main Content -->
        <main class="content-body">
HTML_EOF

    # Inject the markdown HTML
    cat temp_content.html >> "$output_html"

    # Close tags and add JS for TOC
    cat << 'HTML_EOF' >> "$output_html"
        </main>
    </div>

    <!-- TOC Generator Script -->
    <script>
        document.addEventListener("DOMContentLoaded", () => {
            const toc = document.getElementById("toc-menu");
            const headers = document.querySelectorAll(".content-body h2, .content-body h3");
            const ul = document.createElement("ul");
            
            headers.forEach(header => {
                // Ensure header has an ID
                if (!header.id) {
                    header.id = header.innerText.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/(^-|-$)/g, "");
                }
                
                const li = document.createElement("li");
                const a = document.createElement("a");
                a.href = "#" + header.id;
                a.textContent = header.innerText;
                
                // Indent H3s
                if (header.tagName.toLowerCase() === "h3") {
                    a.classList.add("toc-h3");
                }
                
                li.appendChild(a);
                ul.appendChild(li);
            });
            
            toc.appendChild(ul);
        });
    </script>
</body>
</html>
HTML_EOF
}

# Build both files
build_html "docs/user-creation-guide.md" "docs/user-creation-guide.html" "Salesforce User Creation Guide"
build_html "docs/sf-users-analysis.md" "docs/sf-users-analysis.html" "Salesforce Users Analysis"

rm temp_content.html
