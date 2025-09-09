# Azure Terraform Infrastructure

This project provides a Terraform configuration for deploying Azure infrastructure, including virtual machines, networking, and security groups. The setup supports multiple environments (development and production) and utilizes cloud-init for initial configuration.

## Project Structure

```
azure-terraform-infra
├── modules
│   ├── vm
│   │   └── main.tf          # Virtual Machine resources
│   ├── network
│   │   └── main.tf          # Network resources
│   └── nsg
│       └── main.tf          # Network Security Group resources
├── environments
│   ├── dev
│   │   └── variables.tfvars  # Development environment variables
│   └── prod
│       └── variables.tfvars  # Production environment variables
├── cloud-init
│   └── nginx.yaml            # Cloud-init script for NGINX installation
├── backend.tf                # Backend configuration for state management
├── main.tf                   # Main entry point for Terraform configuration
├── variables.tf              # Input variable declarations
├── outputs.tf                # Output values after infrastructure is applied
└── README.md                 # Project documentation
```

## Setup Instructions

1. **Clone the Repository**
   ```bash
   git clone <repository-url>
   cd azure-terraform-infra
   ```

2. **Configure Azure Backend**
   Update the `backend.tf` file with your Azure Storage account details for state management.

3. **Select Environment**
   Choose the environment you want to deploy (development or production) and update the corresponding `variables.tfvars` file with your specific configurations.

4. **Initialize Terraform**
   Run the following command to initialize the Terraform configuration:
   ```bash
   terraform init
   ```

5. **Plan the Deployment**
   Generate an execution plan to see what resources will be created:
   ```bash
   terraform plan -var-file=environments/dev/variables.tfvars
   ```

6. **Apply the Configuration**
   Deploy the infrastructure by applying the configuration:
   ```bash
   terraform apply -var-file=environments/dev/variables.tfvars
   ```

## Usage Guidelines

- Ensure you have the necessary permissions in your Azure account to create resources.
- Review the output values after deployment for important information about the created resources.
- Modify the variable files as needed for different environments.

## Contributing

Contributions are welcome! Please submit a pull request or open an issue for any enhancements or bug fixes.

## License

This project is licensed under the MIT License. See the LICENSE file for details.