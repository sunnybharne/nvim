local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local fmta = require("luasnip.extras.fmt").fmta
local is_github_workflow = require("snippets.utils").is_github_workflow

-- Pin third-party GitHub Actions to full 40-character commit SHAs with version comments.
local ACTIONS_CHECKOUT = "actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1"
local SETUP_TERRAFORM = "hashicorp/setup-terraform@dfe3c3f87815947d99a8997f908cb6525fc44e9e # v4.0.1"
local SETUP_NODE = "actions/setup-node@8fccf151e3ba8038c300f83b40c8fd1e94f9c5ce # v7.2.0"

local function terraform_push_path(args)
  local directory = args[1][1]:gsub("^%./", ""):gsub("/+$", "")
  if directory == "." or directory == "" then
    return "**"
  end
  return directory .. "/**"
end

-- ============================================================================
-- GITHUB ACTIONS SNIPPETS (YAML)
-- ============================================================================

ls.add_snippets("yaml", {
  s({ trig = "trigger-lua", condition = is_github_workflow, show_condition = is_github_workflow }, fmta([[
    name: "<>"

    on:
      workflow_dispatch:
      push:
        branches: [main]
        paths:
          - "<>"

    permissions: {}

    jobs:
      terraform:
        runs-on: ubuntu-latest
        permissions:
          contents: read
          id-token: write
        env:
          ARM_USE_OIDC: "true"
          ARM_CLIENT_ID: ${{ secrets.AZURE_CLIENT_ID }}
          ARM_TENANT_ID: ${{ secrets.AZURE_TENANT_ID }}
          TF_VAR_subscription_id: ${{ secrets.AZURE_SUBSCRIPTION_ID }}
          TF_TOKEN_app_terraform_io: ${{ secrets.TF_API_TOKEN }}
        defaults:
          run:
            working-directory: "<>"

        steps:
          # Pin actions to full commit SHAs to guard against tag repointing
          - name: Check out the repository
            uses: <>

          - name: Set up Terraform
            uses: <>
            with:
              terraform_version: "<>"

          - name: Plan
            run: |
              terraform init -input=false
              terraform validate
              terraform plan -input=false -out=tfplan

          - name: Deploy
            run: terraform apply -input=false tfplan
  ]], {
    i(1, "<workflow-name>"),
    ls.function_node(terraform_push_path, { 2 }),
    i(2, "<terraform-directory>"),
    t(ACTIONS_CHECKOUT),
    t(SETUP_TERRAFORM),
    i(3, "<terraform-version>"),
  })),

  -- Basic workflow
  s("workflow", {
    t({
      "name: Example Workflow",
      "",
      "on:",
      "  push:",
      "    branches: [ main ]",
      "  pull_request:",
      "    branches: [ main ]",
      "",
      "permissions:",
      "  contents: read",
      "",
      "jobs:",
      "  build:",
      "    runs-on: ubuntu-latest",
      "",
      "    steps:",
      "    # Pin actions to full 40-char commit SHAs",
      "    - uses: " .. ACTIONS_CHECKOUT,
      "    - name: Run a one-line script",
      "      run: echo Hello, world!",
    }),
  }),

  -- Workflow with multiple jobs
  s("workflow-multi", {
    t({
      "name: Multi-Job Workflow",
      "",
      "on:",
      "  push:",
      "    branches: [ main ]",
      "",
      "permissions:",
      "  contents: read",
      "",
      "jobs:",
      "  test:",
      "    runs-on: ubuntu-latest",
      "    steps:",
      "    - uses: " .. ACTIONS_CHECKOUT,
      "    - name: Run tests",
      "      run: npm test",
      "",
      "  build:",
      "    needs: test",
      "    runs-on: ubuntu-latest",
      "    steps:",
      "    - uses: " .. ACTIONS_CHECKOUT,
      "    - name: Build",
      "      run: npm run build",
      "",
      "  deploy:",
      "    needs: build",
      "    runs-on: ubuntu-latest",
      "    if: github.ref == 'refs/heads/main'",
      "    steps:",
      "    - uses: " .. ACTIONS_CHECKOUT,
      "    - name: Deploy",
      "      run: echo Deploying...",
    }),
  }),

  -- Scheduled workflow
  s("workflow-schedule", {
    t({
      "name: Scheduled Workflow",
      "",
      "on:",
      "  schedule:",
      "    - cron: '0 0 * * *'  # Run daily at midnight",
      "",
      "permissions:",
      "  contents: read",
      "",
      "jobs:",
      "  scheduled-job:",
      "    runs-on: ubuntu-latest",
      "    steps:",
      "    - uses: " .. ACTIONS_CHECKOUT,
      "    - name: Run scheduled task",
      "      run: echo Running scheduled task",
    }),
  }),

  -- Workflow with environment
  s("workflow-env", {
    t({
      "name: Environment Workflow",
      "",
      "on:",
      "  push:",
      "    branches: [ main ]",
      "",
      "permissions:",
      "  contents: read",
      "",
      "jobs:",
      "  deploy:",
      "    runs-on: ubuntu-latest",
      "    environment: production",
      "    steps:",
      "    - uses: " .. ACTIONS_CHECKOUT,
      "    - name: Deploy to production",
      "      run: echo Deploying to production",
    }),
  }),

  -- Workflow with matrix strategy
  s("workflow-matrix", {
    t({
      "name: Matrix Workflow",
      "",
      "on:",
      "  push:",
      "    branches: [ main ]",
      "",
      "permissions:",
      "  contents: read",
      "",
      "jobs:",
      "  test:",
      "    runs-on: ${{ matrix.os }}",
      "    strategy:",
      "      matrix:",
      "        node-version: [18, 20, 22]",
      "        os: [ubuntu-latest, windows-latest, macos-latest]",
      "    steps:",
      "    - uses: " .. ACTIONS_CHECKOUT,
      "    - name: Setup Node.js",
      "      uses: " .. SETUP_NODE,
      "      with:",
      "        node-version: ${{ matrix.node-version }}",
      "    - name: Run tests",
      "      run: npm test",
    }),
  }),
})
