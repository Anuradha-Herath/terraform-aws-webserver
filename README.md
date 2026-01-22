# Terraform AWS Web Server

A beginner-friendly Terraform project that provisions a complete AWS infrastructure to deploy an Nginx web server on an EC2 instance.

## 📋 Project Description

This project uses Terraform to automatically provision AWS infrastructure including:
- **VPC**: Virtual Private Cloud for network isolation
- **Public Subnet**: Subnet with internet access
- **Internet Gateway**: Enables internet connectivity
- **Route Table**: Routes traffic to the internet gateway
- **Security Group**: Firewall rules allowing SSH (port 22) and HTTP (port 80)
- **EC2 Instance**: Ubuntu server with Nginx automatically installed and configured

The EC2 instance automatically installs Nginx and serves a simple HTML page via user data script.

## 🏗️ Architecture

```
Internet
   │
   ▼
Internet Gateway
   │
   ▼
Public Subnet (10.0.1.0/24)
   │
   ▼
EC2 Instance (Ubuntu + Nginx)
   │
   ├── Security Group
   │   ├── Inbound: SSH (22), HTTP (80)
   │   └── Outbound: All traffic
   │
   └── User Data Script
       ├── Updates packages
       ├── Installs Nginx
       ├── Creates index.html
       └── Starts Nginx service
```

## ✅ Prerequisites

Before you begin, ensure you have:

1. **AWS Account**: An active AWS account with appropriate permissions
2. **AWS Credentials**: Configured via one of these methods:
   - AWS CLI: `aws configure`
   - Environment variables: `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY`
   - IAM roles (if running on EC2)
3. **Terraform**: Installed (version >= 1.0)
   - Download from: https://www.terraform.io/downloads
   - Verify installation: `terraform version`
4. **Basic Knowledge**: Familiarity with command line and AWS basics

## 🚀 Step-by-Step Instructions

### Step 1: Configure AWS Credentials

If you haven't already, configure your AWS credentials:

```bash
aws configure
```

You'll be prompted for:
- AWS Access Key ID
- AWS Secret Access Key
- Default region (e.g., `us-east-1`)
- Default output format (can leave as default)

### Step 2: Initialize Terraform

Navigate to the project directory and initialize Terraform:

```bash
cd terraform-aws-webserver
terraform init
```

This command:
- Downloads the AWS provider plugin
- Initializes the backend
- Prepares the working directory

**Expected output**: You should see "Terraform has been successfully initialized!"

### Step 3: Review the Execution Plan

Before creating resources, review what Terraform will create:

```bash
terraform plan
```

This command:
- Shows all resources that will be created
- Displays any configuration issues
- Estimates the plan without making changes

**Review the output carefully** to ensure it matches your expectations.

### Step 4: Apply the Configuration

Create the AWS resources:

```bash
terraform apply
```

Terraform will:
- Show the execution plan again
- Ask for confirmation (type `yes` to proceed)
- Create all AWS resources
- Display outputs including the public IP address

**Expected output**: You'll see the public IP address of your EC2 instance.

**Note**: This process typically takes 2-3 minutes.

### Step 5: Access the Website

After `terraform apply` completes successfully:

1. **Copy the public IP** from the output (or use the `website_url` output)
2. **Open your web browser** and navigate to:
   ```
   http://<PUBLIC_IP>
   ```
   Replace `<PUBLIC_IP>` with the actual IP address from the output.

3. **You should see**: A welcome page confirming Nginx is running!

### Step 6: (Optional) SSH into the Instance

If you want to SSH into the EC2 instance:

1. **Add a key pair** to `variables.tf`:
   ```hcl
   variable "key_name" {
     default = "your-key-pair-name"
   }
   ```

2. **Re-apply** the configuration:
   ```bash
   terraform apply
   ```

3. **SSH into the instance**:
   ```bash
   ssh -i your-key.pem ubuntu@<PUBLIC_IP>
   ```

### Step 7: Destroy Resources (Clean Up)

**Important**: Always destroy resources when you're done to avoid unnecessary charges!

```bash
terraform destroy
```

This command:
- Shows all resources that will be destroyed
- Asks for confirmation (type `yes` to proceed)
- Deletes all created AWS resources

**Note**: This is irreversible. Make sure you want to delete everything before confirming.

## 📁 Project Structure

```
terraform-aws-webserver/
├── provider.tf      # AWS provider configuration
├── main.tf          # Main infrastructure resources
├── variables.tf     # Variable definitions
├── outputs.tf       # Output values
└── README.md        # This file
```

## 🔧 Configuration

### Default Values

The project uses these default values (can be modified in `variables.tf`):

- **Region**: `us-east-1`
- **VPC CIDR**: `10.0.0.0/16`
- **Public Subnet CIDR**: `10.0.1.0/24`
- **Instance Type**: `t2.micro` (free-tier eligible)
- **AMI**: Latest Ubuntu 22.04 LTS (automatically selected)

### Customizing Variables

You can customize the deployment by modifying `variables.tf` or using command-line flags:

```bash
# Example: Deploy to a different region
terraform apply -var="aws_region=us-west-2"

# Example: Use a different instance type
terraform apply -var="instance_type=t3.micro"
```

## 💰 Cost Considerations

This project uses **AWS Free Tier eligible resources**:
- **EC2**: `t2.micro` or `t3.micro` instances (750 hours/month free for first 12 months)
- **VPC**: Free
- **Internet Gateway**: Free
- **Security Groups**: Free

**Important**: 
- Always run `terraform destroy` when done to avoid charges
- Monitor your AWS usage in the AWS Console
- Free tier has limits and expires after 12 months

## 🐛 Troubleshooting

### Issue: "Error: No valid credential sources found"

**Solution**: Configure AWS credentials using `aws configure` or set environment variables.

### Issue: "Error: creating EC2 Instance: InvalidAMIID.NotFound"

**Solution**: The AMI lookup might be region-specific. Ensure you're using a valid region in `variables.tf`.

### Issue: Can't access the website

**Solutions**:
1. Wait 2-3 minutes after `terraform apply` for Nginx to install
2. Check security group allows HTTP (port 80)
3. Verify the public IP is correct
4. Check EC2 instance status in AWS Console

### Issue: "Error: creating VPC: VpcLimitExceeded"

**Solution**: You've reached the VPC limit. Delete unused VPCs or request a limit increase.

## 📚 Learning Resources

- [Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS VPC Documentation](https://docs.aws.amazon.com/vpc/)
- [Terraform Learn](https://learn.hashicorp.com/terraform)

## 🔒 Security Notes

- The security group allows SSH and HTTP from anywhere (`0.0.0.0/0`)
- For production use, restrict SSH access to your IP address
- Consider using AWS Systems Manager Session Manager instead of SSH
- Regularly update the Ubuntu AMI and apply security patches

## 📝 License

This project is provided as-is for educational purposes.

## 🤝 Contributing

Feel free to fork this project and customize it for your needs!

---

**Happy Terraforming! 🚀**
