-- lua/config/filetypes.lua
-- Language servers and formatters pick tools by filetype, so the filetype must be right.
-- Check any open file's filetype with :set filetype?

vim.filetype.add({
  extension = {
    tf = "terraform",
    tfvars = "terraform-vars",
    hcl = "hcl",
    nomad = "hcl.nomad",        -- job.nomad
  },

  filename = {
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["compose.yaml"] = "yaml.docker-compose",
  },

  pattern = {
    -- job.nomad.hcl: would match the "hcl" extension rule above,
    -- so a higher priority makes this rule win
    [".*%.nomad%.hcl"] = { "hcl.nomad", { priority = 10 } },
  },
})