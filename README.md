<h1>Terraform AWS Portfolio Journey (Free Tier)</h1>

<p>
  This repository documents my beginner-friendly journey of building a simple static portfolio website on AWS using Terraform.
  The purpose was to learn the fundamentals of Infrastructure as Code (IaC) while keeping everything safe for an AWS Free Tier account.
</p>

<hr />

<h2>Why I Did This Exercise</h2>
<p>
  I did this exercise to learn the <strong>basics of Terraform with AWS</strong> in a hands-on way. Instead of only reading documentation,
  I wanted to create real AWS resources using code. The goal was to understand how Terraform works, how it connects to AWS, and how to
  manage cloud infrastructure safely without accidentally spending money.
</p>

<h2>What is Terraform and Why It’s Useful</h2>
<p>
  Terraform is an <strong>Infrastructure as Code</strong> tool that lets you define cloud resources using configuration files instead of clicking in the AWS Console.
  With Terraform, you can create, update, and delete infrastructure in a <strong>repeatable and predictable</strong> way.
</p>

<h3>Terraform Commands Used</h3>
<ul>
  <li><code>terraform init</code> — Initializes the project and downloads required providers.</li>
  <li><code>terraform plan</code> — Previews changes before they are applied.</li>
  <li><code>terraform apply</code> — Creates or updates the infrastructure.</li>
  <li><code>terraform destroy</code> — Deletes all resources created by Terraform.</li>
</ul>

<hr />

<h2>Initial Setup</h2>
<p>
  The project started with installing <strong>Terraform on Windows</strong> and configuring the <strong>AWS CLI</strong>.
  An IAM user was created for Terraform, access keys were generated, and the AWS CLI was configured using
  <code>aws configure</code>. Authentication was verified using <code>aws sts get-caller-identity</code>.
</p>

<hr />

<h2>Project Structure</h2>
<pre><code>terraform-aws-portfolio/
├── main.tf          # Core infrastructure (S3, CloudFront, OAC)
├── providers.tf    # Terraform and AWS provider configuration
├── variables.tf    # Input variables
├── outputs.tf      # Output values (CloudFront URL)
├── terraform.tfvars# Variable values
├── website/
│   ├── index.html  # Website homepage
│   └── style.css   # Website styling
└── README.md
</code></pre>

<hr />

<h2>Build Process (Step-by-Step)</h2>
<ol>
  <li>
    <strong>Initialize Terraform</strong><br />
    Created the project structure and ran <code>terraform init</code> and <code>terraform plan</code> to confirm everything was set up correctly.
  </li>
  <li>
    <strong>Create a Private S3 Bucket</strong><br />
    An S3 bucket was created using Terraform with all public access blocked by default.
  </li>
  <li>
    <strong>Upload Website Files</strong><br />
    Website files (HTML and CSS) were uploaded to S3 using Terraform, ensuring content was version-controlled and reproducible.
  </li>
  <li>
    <strong>CloudFront with Origin Access Control (OAC)</strong><br />
    A CloudFront distribution was created using modern OAC, allowing secure access to the private S3 bucket.
  </li>
  <li>
    <strong>Verify Deployment</strong><br />
    Terraform outputs were used to retrieve the CloudFront URL and confirm the site was accessible in a browser.
  </li>
</ol>

<hr />

<h2>Challenge Faced: IAM Permission Error</h2>
<p>
  While creating the S3 bucket, Terraform returned an <strong>AccessDenied</strong> error because the IAM user did not have permission
  to perform <code>s3:CreateBucket</code>.
</p>

<pre><code>AccessDenied: User is not authorized to perform s3:CreateBucket
</code></pre>

<p>
  To resolve this for learning purposes, the <strong>AdministratorAccess</strong> policy was attached to the Terraform IAM user.
  After updating the permissions, Terraform was able to create the bucket successfully.
</p>

<hr />

<h2>How to Run This Project</h2>
<p>
  From the project root directory:
</p>

<pre><code># Initialize Terraform
terraform init

# Preview changes
terraform plan

# Apply infrastructure
terraform apply

# Destroy infrastructure when finished
terraform destroy
</code></pre>

<hr />

<h2>Cost Control</h2>
<ul>
  <li>Designed to stay within AWS Free Tier</li>
  <li>CloudFront limited using <code>PriceClass_100</code></li>
  <li>AWS Budget alert set to $1</li>
  <li>All resources can be removed using <code>terraform destroy</code></li>
</ul>

<hr />

<h2>Result</h2>
<p>
  This project demonstrates a real-world AWS setup built with Terraform, following modern best practices such as private S3 buckets,
  CloudFront Origin Access Control, and Infrastructure as Code workflows. It provided practical experience with Terraform, AWS IAM,
  and safe cloud resource management.
</p>
