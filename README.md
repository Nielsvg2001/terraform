# 🚀 Terraform Introduction

A hands-on learning repository demonstrating Terraform fundamentals through three progressive examples, from local file management to Azure infrastructure deployment.

---

## 📋 Prerequisites

Before getting started, ensure you have the following installed:

| Tool              | Purpose                                             | Installation Guide                                                                                       |
| ----------------- | --------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| **Terraform CLI** | Infrastructure as Code runtime                      | [Install Terraform](https://developer.hashicorp.com/terraform/install)                                   |
| **Azure CLI**     | Azure authentication and management _(Part 3 only)_ | [Install Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli?view=azure-cli-latest) |

### Azure Authentication (Part 3)

```bash
# Login to Azure
az login

# Verify your subscription
az account show
```

---

## 📚 Learning Path

### Part 1: Local Provider - File Management

**Location:** `terraform/part1/`

**What you'll learn:**

- Terraform basic syntax and structure
- Provider configuration (`local` provider)
- Resource creation with `local_file`
- Understanding `path.module`

**What it does:**
Creates a simple text file (`hello-world.txt`) with welcome content using Terraform.

**Key files:**

- [main.tf](terraform/part1/main.tf) - Terraform configuration with local provider

**Run it:**

```bash
cd terraform/part1
terraform init
terraform plan
terraform apply
cat hello-world.txt
```

---

### Part 2: Random Provider - Variables & Outputs

**Location:** `terraform/part2/`

**What you'll learn:**

- Working with the `random` provider
- Defining and using **variables** with validation
- Using **locals** for reusable values
- Generating **outputs**
- Using `for_each` for resource iteration
- Auto-loading variables with `.auto.tfvars`

**What it does:**
Generates random pet names for three environments (dev, test, prod) with a configurable prefix.

**Key files:**

- [main.tf](terraform/part2/main.tf) - Resource definitions with `for_each` loop
- [variables.tf](terraform/part2/variables.tf) - Input variable with validation
- [output.tf](terraform/part2/output.tf) - Output configuration
- [providers.tf](terraform/part2/providers.tf) - Provider requirements
- [inputs.auto.tfvars](terraform/part2/inputs.auto.tfvars) - Variable values (auto-loaded)

**Run it:**

```bash
cd terraform/part2
terraform init
terraform plan
terraform apply
terraform output
```

**Example output:**

```
generated_server_name = {
  "dev" = "dev-demoGent-gorgeous-leopard"
  "prod" = "prod-demoGent-wealthy-moose"
  "test" = "test-demoGent-bold-crane"
}
```

---

### Part 3: Azure Provider - Virtual Machine Deployment

**Location:** `terraform/part3/`

**What you'll learn:**

- Azure provider configuration
- Data sources (`azurerm_resource_group`)
- Creating cloud infrastructure:
  - Virtual Network & Subnet
  - Public IP with DNS label
  - Network Interface
  - Linux Virtual Machine
- Using `custom_data` for VM initialization
- Deploying Apache web server automatically

**What it does:**
Deploys a complete Azure infrastructure with:

- Virtual Network (10.0.0.0/16)
- Subnet (10.0.1.0/24)
- Ubuntu VM with Apache web server
- Public IP with accessible website

**Key files:**

- [main.tf](terraform/part3/main.tf) - Complete Azure infrastructure
- [providers.tf](terraform/part3/providers.tf) - Azure provider configuration
- [output.tf](terraform/part3/output.tf) - Website URL output

**Run it:**

```bash
cd terraform/part3
terraform init
terraform plan
terraform apply

# Get the website URL
terraform output website_url
```

**⚠️ Important:** This creates real Azure resources with associated costs. Remember to destroy when finished:

```bash
terraform destroy
```

---

## 🎯 Common Terraform Commands

```bash
# Initialize Terraform (downloads providers)
terraform init

# Format code to canonical style
terraform fmt

# Validate configuration syntax
terraform validate

# Preview changes
terraform plan

# Apply changes
terraform apply

# Show current state
terraform show

# List resources in state
terraform state list

# Destroy all resources
terraform destroy
```

---

## 🔗 Resources

- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Terraform Registry](https://registry.terraform.io/)
- [Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Random Provider Documentation](https://registry.terraform.io/providers/hashicorp/random/latest/docs)
- [Local Provider Documentation](https://registry.terraform.io/providers/hashicorp/local/latest/docs)

---

## 📝 Notes

- Each part is independent and can be run separately
- State files (`.tfstate`) are tracked for learning purposes - in production, use remote state
- Part 3 requires an existing Azure resource group named `trainee0-resource-group`
- The VM uses password authentication for simplicity - use SSH keys in production
