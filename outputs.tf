output "markdown_file_path" {
  value = local_file.apps_wiki_md.filename
}

output "markdown_content" {
  value = local.rendered_markdown
}