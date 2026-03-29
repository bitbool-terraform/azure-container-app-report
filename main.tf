resource "local_file" "apps_wiki_md" {
  filename = var.output_file_path
  content  = local.rendered_markdown
}