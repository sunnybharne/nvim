local ls = require("luasnip")
local fmta = require("luasnip.extras.fmt").fmta
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

-- ============================================================================
-- TERRAFORM SNIPPETS
-- ============================================================================

-- Terraform providers snippet
ls.add_snippets('terraform', {
  s("provider-azure-lua", fmta([[
    terraform {
      required_version = "= 1.16.6"

      required_providers {
        azurerm = {
          source  = "hashicorp/azurerm"
          version = "= 5.10.0"
        }
      }

      cloud {
        organization = "<>"

        workspaces {
          name = "<>"
        }
      }
    }

    provider "azurerm" {
      tenant_id       = var.tenant_id
      subscription_id = var.subscription_id
      features {}
    }

    variable "tenant_id" {
      description = "Azure tenant ID. Defaults to the tenant used for authentication."
      type        = string
      default     = null
    }

    variable "subscription_id" {
      description = "ID of the Azure subscription to manage."
      type        = string
    }
  ]], { i(1, "<organization-name>"), i(2, "<workspace-name>") })),

  s("subscription-lua", fmta([[
    module "subscription" {
      source            = "<>"
      subscription_name = <>
      billing_scope_id  = <>
    }
  ]], {
    i(1, "../../../modules/subscription"),
    i(2, "var.subscription_name"),
    i(3, "var.billing_scope_id"),
  })),

  -- Terraform variable snippet
  s("variable-lua", {
    t('variable "'),
    i(1, "id"),
    t({
      '" {',
      '  description = "',
    }),
    i(2, "The ID (name) of the management group"),
    t({
      '"',
      '  type        = ',
    }),
    i(3, "string"),
    t({
      '',
      '}',
    }),
    i(0),
  }),

  -- Terraform file function snippets
  s("file-lua", {
    i(1, "file"),
    t(" = file(\"${path.module}/"),
    i(2, "policy.json"),
    t("\")"),
    i(0),
  }),
  s("files-lua", {
    t({"  "}),
    i(1, "files"),
    t("      = fileset(path.module, \""),
    i(2, "**/*.json"),
    t({"\")", "  "}),
    i(3, "files_maps"),
    t(" = { for x in local."), i(4, "files"), t(" : \"${basename(dirname(\"${path.cwd}/${x}\"))}-${jsondecode(\"${file(x)}\").name}-${jsondecode(\"${file(x)}\").metadata.version}\" => jsondecode(file(x)) }"),
    i(0),
  }),
  s("current_folder-lua", {
    i(1, "current_folder"),
    t(" = path.cwd"),
    i(0),
  }),

  -- Terraform random provider snippets
  s("random-string-lua", {
    t({
      'resource "random_string" "',
    }),
    i(1, "example"),
    t({
      '" {',
      '  length  = ',
    }),
    i(2, "16"),
    t({
      '',
      '  special = ',
    }),
    i(3, "false"),
    t({
      '',
      '}',
    }),
    i(0),
  }),

  -- Terraform Azure Management Group snippet
  s("mg-lua", {
    t({
      'variable "first_hirarchy" {',
      '  description = "First hierarchy management groups."',
      '  type = object({',
      '    parent_id = string',
      '    management_groups = list(object({',
      '      id           = string',
      '      display_name = string',
      '    }))',
      '  })',
      '}',
      '',
      'variable "platform_hirarchy" {',
      '  description = "Platform hierarchy management groups."',
      '  type = object({',
      '    parent_id = string',
      '    management_groups = list(object({',
      '      id           = string',
      '      display_name = string',
      '    }))',
      '  })',
      '}',
      '',
      'variable "landing_zone_hirarchy" {',
      '  description = "Landing zone hierarchy management groups."',
      '  type = object({',
      '    parent_id = string',
      '    management_groups = list(object({',
      '      id           = string',
      '      display_name = string',
      '    }))',
      '  })',
      '}',
      '',
      'resource "azurerm_management_group" "first_hirarchy" {',
      '  for_each                   = { for mg in var.first_hirarchy.management_groups : mg.id => mg }',
      '  name                       = each.value.id',
      '  display_name               = each.value.display_name',
      '  parent_management_group_id = var.first_hirarchy.parent_id',
      '}',
      '',
      'resource "azurerm_management_group" "platform_hirarchy" {',
      '  for_each                   = { for mg in var.platform_hirarchy.management_groups : mg.id => mg }',
      '  name                       = each.value.id',
      '  display_name               = each.value.display_name',
      '  parent_management_group_id = var.platform_hirarchy.parent_id',
      '  depends_on                 = [azurerm_management_group.first_hirarchy]',
      '}',
      '',
      'resource "azurerm_management_group" "landing_zone_hirarchy" {',
      '  for_each                   = { for mg in var.landing_zone_hirarchy.management_groups : mg.id => mg }',
      '  name                       = each.value.id',
      '  display_name               = each.value.display_name',
      '  parent_management_group_id = var.landing_zone_hirarchy.parent_id',
      '  depends_on                 = [azurerm_management_group.first_hirarchy]',
      '}',
      '',
      'output "first_hirarchy_ids" {',
      '  description = "IDs of the first hierarchy management groups."',
      '  value       = azurerm_management_group.first_hirarchy',
      '}',
      '',
      'output "platform_hirarchy_ids" {',
      '  description = "IDs of the platform hierarchy management groups."',
      '  value       = azurerm_management_group.platform_hirarchy',
      '}',
      '',
      'output "landing_zone_hirarchy_ids" {',
      '  description = "IDs of the landing zone hierarchy management groups."',
      '  value       = azurerm_management_group.landing_zone_hirarchy',
      '}',
    }),
  }),

  -- Terraform Azure Policy Definition snippets
  s("policy-definition-lua", {
    t({
      'locals {',
      '  files      = fileset(path.module, "**/*.json")',
      '  files_maps = { for x in local.files : "${basename(dirname("${path.cwd}/${x}"))}/${jsondecode("${file(x)}").name}-${jsondecode("${file(x)}").metadata.version}" => jsondecode(file(x)) }',
      '}',
      '',
      'resource "azurerm_policy_definition" "definition" {',
      '  for_each            = local.files_maps',
      '  name                = each.value.name',
      '  policy_type         = each.value.policyType',
      '  mode                = each.value.mode',
      '  display_name        = each.value.displayName',
      '  description         = each.value.description',
      '  metadata            = jsonencode(each.value.metadata)',
      '  parameters          = jsonencode(each.value.parameters)',
      '  policy_rule         = jsonencode(each.value.policyRule)',
      '  management_group_id = "/providers/Microsoft.Management/managementGroups/${split("/", each.key)[0]}"',
      '}',
      '',
      'output "policy_definitions" {',
      '  description = "Map of all policy definitions created."',
      '  value       = azurerm_policy_definition.definition',
      '}',
    }),
  }),
  s("policy-initiative-lua", {
    t({
      'locals {',
      '  files      = fileset(path.module, "**/*.json")',
      '  files_maps = { for x in local.files : "${basename(dirname("${path.cwd}/${x}"))}/${jsondecode("${file(x)}").name}-${jsondecode("${file(x)}").metadata.version}" => jsondecode(file(x)) }',
      '}',
      '',
      'resource "azurerm_management_group_policy_set_definition" "initiative" {',
      '  for_each            = local.files_maps',
      '  name                = each.value.name',
      '  description         = each.value.description',
      '  metadata            = jsonencode(each.value.metadata)',
      '  policy_type         = each.value.policyType',
      '  display_name        = each.value.displayName',
      '  parameters          = jsonencode(each.value.parameters)',
      '  management_group_id = "/providers/Microsoft.Management/managementGroups/${split("/", each.key)[0]}"',
      '',
      '  dynamic "policy_definition_reference" {',
      '    for_each = each.value.policyDefinitionReference != null ? each.value.policyDefinitionReference : []',
      '    content {',
      '      policy_definition_id = policy_definition_reference.value.policyDefinitionId',
      '      parameter_values     = try(policy_definition_reference.value.parameterValues, null) != null ? jsonencode(policy_definition_reference.value.parameterValues) : null',
      '      reference_id         = try(policy_definition_reference.value.referenceId, null)',
      '    }',
      '  }',
      '',
      '  dynamic "policy_definition_group" {',
      '    for_each = each.value.policyDefinitionGroup != null ? each.value.policyDefinitionGroup : []',
      '    content {',
      '      name                            = policy_definition_group.value.name',
      '      display_name                    = try(policy_definition_group.value.displayName, null)',
      '      category                        = try(policy_definition_group.value.category, null)',
      '      description                     = try(policy_definition_group.value.description, null)',
      '      additional_metadata_resource_id = try(policy_definition_group.value.additionalMetadataResourceId, null)',
      '    }',
      '  }',
      '}',
      '',
      'output "policy_initiatives" {',
      '  description = "Map of all policy initiatives created."',
      '  value       = azurerm_management_group_policy_set_definition.initiative',
      '}',
    }),
  }),
})

-- ============================================================================
-- JSON SNIPPETS (for policy and management group JSON files)
-- ============================================================================

-- Policy Initiative JSON snippet
ls.add_snippets('json', {
  s("policy-initiative-json-lua", {
    t({
      '{',
      '  "name": "AllowedLocationsInitiative",',
      '  "policyType": "Custom",',
      '  "displayName": "Allowed Locations Initiative",',
      '  "description": "Policy initiative to restrict resource creation to specified Azure regions.",',
      '  "metadata": {',
      '    "version": "1.1.1",',
      '    "category": "General",',
      '    "owner": "user@example.com",',
      '    "control": "example-control"',
      '  },',
      '  "parameters": {',
      '    "allowedLocations": {',
      '      "type": "Array",',
      '      "metadata": {',
      '        "displayName": "Allowed Locations",',
      '        "description": "The list of locations allowed for resources."',
      '      },',
      '      "defaultValue": ["eastus"]',
      '    }',
      '  },',
      '  "policyDefinitionReference": [',
      '    {',
      '      "policyDefinitionId": "/providers/Microsoft.Management/managementGroups/org-canary/providers/Microsoft.Authorization/policyDefinitions/AllowedLocation",',
      '      "parameterValues": {',
      '        "allowedLocations": {',
      '          "value": "[parameters(\'allowedLocations\')]"',
      '        }',
      '      },',
      '      "referenceId": "AllowedLocationRef"',
      '    }',
      '  ],',
      '  "policyDefinitionGroup": [',
      '    {',
      '      "name": "LocationRestrictions",',
      '      "displayName": "Location Restrictions",',
      '      "category": "General",',
      '      "description": "Policies that restrict resource locations"',
      '    }',
      '  ]',
      '}',
    }),
  }),
  s("policy-definition-json-lua", {
    t({
      '{',
      '  "name": "AllowedLocation",',
      '  "policyType": "Custom",',
      '  "mode": "All",',
      '  "displayName": "Restrict Resource Location",',
      '  "description": "Restricts resource creation to specified Azure regions.",',
      '  "metadata": {',
      '    "version": "1.1.1",',
      '    "category": "General",',
      '    "owner": "user@example.com",',
      '    "control": "example-control"',
      '  },',
      '  "policyRule": {',
      '    "if": {',
      '      "not": {',
      '        "field": "location",',
      '        "in": "[parameters(\'allowedLocations\')]"',
      '      }',
      '    },',
      '    "then": {',
      '      "effect": "deny"',
      '    }',
      '  },',
      '  "parameters": {',
      '    "allowedLocations": {',
      '      "type": "Array",',
      '      "metadata": {',
      '        "displayName": "Allowed Locations",',
      '        "description": "The list of locations allowed for resources."',
      '      },',
      '      "defaultValue": ["eastus"]',
      '    }',
      '  }',
      '}',
    }),
  }),
  s("mg-json-lua", {
    t({
      '{',
      '  "first_hirarchy": {',
      '    "parent_id": "org",',
      '    "management_groups": [',
      '      {',
      '        "id": "org-platform",',
      '        "display_name": "Platform"',
      '      },',
      '      {',
      '        "id": "org-landing-zones",',
      '        "display_name": "Landing Zones"',
      '      },',
      '      {',
      '        "id": "org-decommissioned",',
      '        "display_name": "Decommissioned"',
      '      },',
      '      {',
      '        "id": "org-sandbox",',
      '        "display_name": "Sandbox"',
      '      }',
      '    ]',
      '  },',
      '  "platform_hirarchy": {',
      '    "parent_id": "org-platform",',
      '    "management_groups": [',
      '      {',
      '        "id": "org-platform-security",',
      '        "display_name": "Security"',
      '      },',
      '      {',
      '        "id": "org-platform-management",',
      '        "display_name": "Management"',
      '      },',
      '      {',
      '        "id": "org-platform-identity",',
      '        "display_name": "Identity"',
      '      },',
      '      {',
      '        "id": "org-platform-connectivity",',
      '        "display_name": "Connectivity"',
      '      }',
      '    ]',
      '  },',
      '  "landing_zone_hirarchy": {',
      '    "parent_id": "org-landing-zones",',
      '    "management_groups": [',
      '      {',
      '        "id": "org-landing-zones-corp",',
      '        "display_name": "Corp"',
      '      },',
      '      {',
      '        "id": "org-landing-zones-online",',
      '        "display_name": "Online"',
      '      }',
      '    ]',
      '  }',
      '}',
    }),
  }),
  s("mg-json-canary-lua", {
    t({
      '{',
      '  "first_hirarchy": {',
      '    "parent_id": "org-canary",',
      '    "management_groups": [',
      '      {',
      '        "id": "platform-canary",',
      '        "display_name": "Platform - Canary"',
      '      },',
      '      {',
      '        "id": "landing-zones-canary",',
      '        "display_name": "Landing Zones - Canary"',
      '      },',
      '      {',
      '        "id": "decommissioned-canary",',
      '        "display_name": "Decommissioned - Canary"',
      '      },',
      '      {',
      '        "id": "sandbox-canary",',
      '        "display_name": "Sandbox - Canary"',
      '      }',
      '    ]',
      '  },',
      '  "platform_hirarchy": {',
      '    "parent_id": "platform-canary",',
      '    "management_groups": [',
      '      {',
      '        "id": "platform-security-canary",',
      '        "display_name": "Security - Canary"',
      '      },',
      '      {',
      '        "id": "platform-management-canary",',
      '        "display_name": "Management - Canary"',
      '      },',
      '      {',
      '        "id": "platform-identity-canary",',
      '        "display_name": "Identity - Canary"',
      '      },',
      '      {',
      '        "id": "platform-connectivity-canary",',
      '        "display_name": "Connectivity - Canary"',
      '      }',
      '    ]',
      '  },',
      '  "landing_zone_hirarchy": {',
      '    "parent_id": "landing-zones-canary",',
      '    "management_groups": [',
      '      {',
      '        "id": "landing-zones-corp-canary",',
      '        "display_name": "Corp - Canary"',
      '      },',
      '      {',
      '        "id": "landing-zones-online-canary",',
      '        "display_name": "Online - Canary"',
      '      }',
      '    ]',
      '  }',
      '}',
    }),
  }),
})

