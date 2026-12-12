#!/usr/bin/env bash
set -euo pipefail

# Constant variables
OUTPUT_FILE="README.md"
PROJECTS_DIR="."
TMP_FILE="$OUTPUT_FILE.tmp.$$"

# Graceful degradation: never block the commit because of the README update,
# and clean up the temporary file on any exit
trap 'rm -f "$TMP_FILE" || true' EXIT
trap 'echo "update_readme: failed to regenerate README.md; leaving it unchanged." >&2; exit 0' ERR

# Function to extract the title, description, and last updated date from a README.org file
extract_info() {
    local file="$1"

    # Use awk to extract the title and description from the README.org file
    local title description
    title=$(awk '/^#\+TITLE:/{sub(/^#\+TITLE: */,""); print; exit}' "$file")
    description=$(awk '/^#\+DESCRIPTION:/{sub(/^#\+DESCRIPTION: */,""); print; exit}' "$file")

    # Get the directory containing the README.org file
    local dir
    dir=$(dirname "$file")

    # Date of the last change to the project: if the project has staged changes
    # (e.g. in the commit currently being created), use now; otherwise use the
    # committer date of the last commit that touched the project directory
    local updated=""
    local commit=""
    if ! git diff --cached --quiet -- "$dir"; then
        updated=$(date --iso-8601=seconds)
        commit="uncommitted"
    else
        updated=$(git log -1 --format=%cI -- "$dir" 2>/dev/null || true)
        commit=$(git log -1 --format="%h %s" -- "$dir" 2>/dev/null || true)
    fi
    if [[ -z "$updated" ]]; then
        # Fallback for projects with no commits and no staged changes: newest file mtime
        local newest
        newest=$(find "$dir" -type f -exec stat -c "%Y %n" {} + | sort -nr | { IFS= read -r line; printf '%s' "${line%% *}"; })
        updated=$(date -d @"$newest" --iso-8601=seconds)
    fi

    echo "$title|$description|$updated|$commit|$dir"
}

# Function to generate the table of contents for a category, sorted by last update date (most recent first)
generate_toc_sorted() {
    local project_dir="$1"
    local toc=""
    local entries=()

    # Find all README.org files within the category
    while IFS= read -r -d '' readme_file; do
        local info
        info=$(extract_info "$readme_file")
        IFS='|' read -r title description updated commit dir <<< "$info"

        if [[ -n "$title" && -n "$updated" ]]; then
            local epoch
            epoch=$(date -d "$updated" +%s)
            entries+=("$epoch|$updated|$commit|$title|$description|$dir")
        fi
    done < <(find "$project_dir" -name "README.org" -print0)

    if [[ ${#entries[@]} -eq 0 ]]; then
        return
    fi

    # Sort by last update date, most recent first; dir as tie-breaker for stable output
    while IFS= read -r entry; do
        IFS='|' read -r epoch updated commit title description dir <<< "$entry"
        toc+="## $title\n\n"
        if [[ -n "$description" ]]; then
            toc+="Description: $description\n\n"
        fi
        if [[ -n "$commit" ]]; then
            toc+="Updated: $updated ($commit)\n\n"
        else
            toc+="Updated: $updated\n\n"
        fi
        toc+="[Project Directory]($dir)\n\n"
    done < <(printf '%s\n' "${entries[@]}" | sort -t'|' -k1,1nr -k6,6)

    echo -e "$toc"
}

# Write the content to a temporary file first, then move it into place atomically
cat > "$TMP_FILE" <<EOL
# Repository Overview

This is an independent git repository where you'll find [OpenSCAD](http://www.openscad.org/) utilities.
Each directory contains a small project with examples or instructions if necessary.

If you are looking for the official OpenSCAD git repository, please visit
[https://github.com/openscad/openscad/](https://github.com/openscad/openscad/).

---

EOL

# Generate the table of contents with sorted projects for each category (categories sorted for deterministic output)
while IFS= read -r -d '' category; do
    category_name=$(basename "$category")
    # Skip hidden directories (e.g. .git, .github) and node_modules
    if [[ "$category_name" == .* || "$category_name" == "node_modules" ]]; then
        continue
    fi

    toc=$(generate_toc_sorted "$category")
    # Skip categories without any project
    if [[ -z "$toc" ]]; then
        continue
    fi
    echo "# $category_name" >> "$TMP_FILE"
    echo -e "$toc" >> "$TMP_FILE"
done < <(find "$PROJECTS_DIR" -mindepth 1 -maxdepth 1 -type d -print0 | sort -z)

# Add instructions on how to use update_readme.sh
cat >> "$TMP_FILE" <<EOL

---

## Updating README.md

To update the README.md file with the latest information from the README.org files in the
repository, run the following command in the root directory of the repository:

\`\`\`bash
bash update_readme.sh
\`\`\`

This will generate a new README.md file with the updated information.

Alternatively, you can copy the \`update_readme.sh\` script to your git hooks directory to
automatically update the README.md file every time you commit changes. To do this, run the
following commands:

\`\`\`bash
cp update_readme.sh .git/hooks/pre-commit
chmod u+x .git/hooks/pre-commit
\`\`\`


EOL

# Move the generated file into place only after it was fully written
mv "$TMP_FILE" "$OUTPUT_FILE"

# Stage README.md if its content changed (or if it is not tracked yet)
changed=0
git diff --quiet -- "$OUTPUT_FILE" || changed=1
if [[ $changed -eq 1 ]] || ! git ls-files --error-unmatch -- "$OUTPUT_FILE" >/dev/null 2>&1; then
    git add -- "$OUTPUT_FILE"
    echo "README.md file has been updated."
else
    echo "No changes to README.md file detected."
fi
