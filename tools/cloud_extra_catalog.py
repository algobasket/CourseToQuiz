"""Extra Cloud courses for the demo catalog.

Keep AWS Cloud Intro and Docker & Containers in generate_catalog_seed.py.
This module adds 22 more so the category has 24 courses in total.
New titles are not Docker-only duplicates of the existing container course.
"""

from __future__ import annotations

CLOUD_EXTRA_COURSES: list[tuple[str, str, str]] = [
    ("Microsoft Azure Intro", "azureintro", "cloud"),
    ("Google Cloud Intro", "gcpintro", "cloud"),
    ("Kubernetes Orchestration", "kubernetesorch", "cloud"),
    ("Cloud Architecture Basics", "cloudarchitecture", "cloud"),
    ("Serverless Compute", "serverlesscompute", "cloud"),
    ("Cloud Object Storage", "cloudobjectstorage", "cloud"),
    ("Virtual Private Clouds", "virtualprivatecloud", "cloud"),
    ("Cloud Load Balancing", "cloudloadbalancing", "cloud"),
    ("Autoscaling Workloads", "autoscalingworkloads", "cloud"),
    ("Infrastructure as Code", "infrastructurecode", "cloud"),
    ("Cloud Monitoring", "cloudmonitoring", "cloud"),
    ("Managed Cloud Databases", "managedclouddb", "cloud"),
    ("Cloud Message Queues", "cloudmessagequeues", "cloud"),
    ("Content Delivery Networks", "cloudcdn", "cloud"),
    ("Multi-Cloud Basics", "multicloudbasics", "cloud"),
    ("Hybrid Cloud Design", "hybridcloud", "cloud"),
    ("Cloud Cost Management", "cloudcostmgmt", "cloud"),
    ("Regions and Availability", "cloudregions", "cloud"),
    ("Cloud Identity Operations", "cloudidentityops", "cloud"),
    ("Container Orchestration Patterns", "containerorchestration", "cloud"),
    ("Cloud Migration Basics", "cloudmigration", "cloud"),
    ("Cloud CI/CD Pipelines", "cloudcicd", "cloud"),
]

CLOUD_TRENDING_SLUGS: tuple[str, ...] = (
    "awscloudintro",
    "dockercontainers",
    "kubernetesorch",
    "cloudarchitecture",
    "serverlesscompute",
)

CLOUD_EXTRA_QUESTIONS: dict[str, list[tuple[str, str, list[tuple[str, int]]]]] = {
    "azureintro": [
        ("Microsoft Azure provides what?", "easy", [("Cloud computing services", 1), ("Only desktop themes", 0), ("Only local printers", 0)]),
        ("An Azure resource group is used to do what?", "medium", [("Organize related cloud resources", 1), ("Replace all virtual networks", 0), ("Store only browser cookies", 0)]),
        ("Azure virtual machines provide what?", "easy", [("Compute instances in the cloud", 1), ("Only DNS records", 0), ("Only email templates", 0)]),
        ("Why choose an Azure region?", "medium", [("Data and services can stay closer to users or rules", 1), ("Regions change the application language", 0), ("Azure has only one location", 0)]),
        ("Azure Blob Storage is mainly for what?", "easy", [("Unstructured object data", 1), ("Physical cable maps", 0), ("Local process scheduling", 0)]),
    ],
    "gcpintro": [
        ("Google Cloud offers what kind of platform?", "easy", [("Public cloud infrastructure and services", 1), ("Only a spreadsheet app", 0), ("Only a local hypervisor", 0)]),
        ("A Google Cloud project is used to do what?", "medium", [("Group and bill a set of resources", 1), ("Replace all IAM roles", 0), ("Format a laptop disk", 0)]),
        ("Compute Engine provides what?", "easy", [("Virtual machine instances", 1), ("Only object metadata", 0), ("Only chat messages", 0)]),
        ("Why use Cloud Storage buckets?", "medium", [("Applications need durable object storage", 1), ("Buckets assign MAC addresses", 0), ("Virtual machines cannot store files", 0)]),
        ("A Google Cloud zone is what?", "easy", [("A deployment area inside a region", 1), ("A single user account", 0), ("A CSS breakpoint", 0)]),
    ],
    "kubernetesorch": [
        ("Kubernetes orchestrates what?", "easy", [("Containerized workloads across machines", 1), ("Only physical cable installs", 0), ("Only spreadsheet formulas", 0)]),
        ("A Kubernetes pod is what?", "medium", [("The smallest deployable unit that can hold containers", 1), ("A cloud billing account", 0), ("A DNS root server", 0)]),
        ("Why declare a desired replica count?", "easy", [("Kubernetes can replace missing instances", 1), ("Replicas disable scheduling", 0), ("Pods cannot be restarted", 0)]),
        ("A Kubernetes Service provides what?", "medium", [("A stable way to reach a set of pods", 1), ("A new operating system image", 0), ("A local printer queue", 0)]),
        ("A node in Kubernetes is what?", "easy", [("A machine that runs assigned workloads", 1), ("A single CSS class", 0), ("A database row", 0)]),
    ],
    "cloudarchitecture": [
        ("Cloud architecture describes what?", "easy", [("How cloud services are arranged to meet a need", 1), ("Only the color of a dashboard", 0), ("Only office seating", 0)]),
        ("Why separate an application into tiers?", "medium", [("Each tier can scale and fail more independently", 1), ("Tiers prevent all network traffic", 0), ("Cloud apps must be one process", 0)]),
        ("A stateless service is easier to scale because it does what?", "easy", [("Keeps little or no session data on one instance", 1), ("Stores every file on one disk", 0), ("Rejects all requests", 0)]),
        ("Why design for failure in the cloud?", "medium", [("Individual instances or zones can become unavailable", 1), ("Cloud hardware never fails", 0), ("Failure design replaces backups", 0)]),
        ("Loose coupling means components do what?", "easy", [("Depend on clear interfaces rather than hidden internals", 1), ("Share one process always", 0), ("Use the same hostname", 0)]),
    ],
    "serverlesscompute": [
        ("Serverless compute runs code without the user managing what?", "easy", [("The underlying servers", 1), ("The function's inputs", 0), ("The application logic", 0)]),
        ("Why can serverless costs follow actual use?", "medium", [("Idle time may not reserve a full server", 1), ("Serverless functions are always free", 0), ("Providers bill only for domain names", 0)]),
        ("A function trigger starts work when what happens?", "easy", [("A configured event arrives", 1), ("A cable is labeled", 0), ("A disk is formatted", 0)]),
        ("Why keep serverless functions short-lived?", "medium", [("Platforms often limit runtime and expect quick work", 1), ("Long functions cannot receive events", 0), ("Serverless code cannot call other services", 0)]),
        ("Cold start refers to what?", "easy", [("Delay when a function environment must be prepared", 1), ("A region power outage only", 0), ("A deleted source file", 0)]),
    ],
    "cloudobjectstorage": [
        ("Cloud object storage keeps data as what?", "easy", [("Objects in buckets or containers", 1), ("Only local disk partitions", 0), ("Only network routes", 0)]),
        ("Why use object storage for backups and media?", "medium", [("It is built for durable, scalable unstructured data", 1), ("Objects cannot be downloaded", 0), ("Block disks cannot store files", 0)]),
        ("An object key identifies what?", "easy", [("One object inside a bucket", 1), ("A virtual machine size", 0), ("A VPC route", 0)]),
        ("Why set object lifecycle rules?", "medium", [("Old objects can move to cheaper storage or expire", 1), ("Lifecycle rules encrypt DNS", 0), ("Objects never age", 0)]),
        ("Public object access should be reviewed because what can happen?", "easy", [("Unintended readers may download the data", 1), ("Public objects become private automatically", 0), ("Buckets cannot have permissions", 0)]),
    ],
    "virtualprivatecloud": [
        ("A virtual private cloud is what?", "easy", [("An isolated network in a cloud provider", 1), ("A physical office LAN only", 0), ("A local hosts file", 0)]),
        ("Why divide a VPC into subnets?", "medium", [("Resources can be placed in separate address ranges and zones", 1), ("Subnets replace all routing", 0), ("VPCs cannot hold more than one address", 0)]),
        ("A route table controls what?", "easy", [("Where subnet traffic is sent", 1), ("The color of instances", 0), ("The database schema", 0)]),
        ("Why keep some subnets private?", "medium", [("Those resources should not be directly reachable from the internet", 1), ("Private subnets cannot run workloads", 0), ("Public addresses are required for every instance", 0)]),
        ("A VPC peering connection does what?", "easy", [("Links two virtual networks privately", 1), ("Deletes both networks", 0), ("Creates a local user account", 0)]),
    ],
    "cloudloadbalancing": [
        ("A cloud load balancer sends client traffic to what?", "easy", [("Healthy backend targets", 1), ("Only the billing console", 0), ("Only offline instances", 0)]),
        ("Why place instances in more than one zone behind a balancer?", "medium", [("The service can survive a single zone problem", 1), ("Balancers work in only one zone", 0), ("Zones cannot host instances", 0)]),
        ("A health check decides what?", "easy", [("Whether a backend should receive traffic", 1), ("The instance hostname only", 0), ("The object storage class", 0)]),
        ("Why terminate TLS at a load balancer?", "medium", [("Certificates and encryption can be managed in one place", 1), ("TLS cannot be used in the cloud", 0), ("Backends cannot speak HTTP", 0)]),
        ("Path-based routing sends a request based on what?", "easy", [("The URL path", 1), ("The cable category", 0), ("The disk serial number", 0)]),
    ],
    "autoscalingworkloads": [
        ("Autoscaling changes what?", "easy", [("The number of running instances or capacity", 1), ("The application source language", 0), ("The DNS registrar", 0)]),
        ("Why scale on a metric such as CPU or request rate?", "medium", [("Capacity can follow actual demand", 1), ("Metrics cannot be measured", 0), ("Fixed capacity always matches demand", 0)]),
        ("A minimum capacity setting prevents what?", "easy", [("Scaling down below a required baseline", 1), ("All scale-out events", 0), ("Health checks", 0)]),
        ("Why add a cooldown after a scaling action?", "medium", [("The system needs time to see the effect before scaling again", 1), ("Cooldowns delete instances", 0), ("Scaling is instantaneous and permanent", 0)]),
        ("Scale-in should be careful not to do what?", "easy", [("Remove capacity still needed by current traffic", 1), ("Keep any running instance", 0), ("Read a metric", 0)]),
    ],
    "infrastructurecode": [
        ("Infrastructure as code describes resources how?", "easy", [("In files that can be reviewed and applied", 1), ("Only in handwritten rack notes", 0), ("Only in chat messages", 0)]),
        ("Why keep infrastructure definitions in version control?", "medium", [("Changes can be reviewed and reproduced", 1), ("Version control creates virtual machines by itself", 0), ("Cloud consoles cannot change resources", 0)]),
        ("An idempotent apply aims to do what?", "easy", [("Reach the declared state without duplicate resources", 1), ("Create a new copy on every run", 0), ("Delete the source files", 0)]),
        ("Why plan before applying infrastructure changes?", "medium", [("The plan shows what will be created, changed, or destroyed", 1), ("Plans replace the need for credentials", 0), ("Applies never change live resources", 0)]),
        ("Drift means the live environment has done what?", "easy", [("Diverged from the declared configuration", 1), ("Matched the files exactly", 0), ("Lost all network routes", 0)]),
    ],
    "cloudmonitoring": [
        ("Cloud monitoring collects what?", "easy", [("Metrics, logs, and service health", 1), ("Only office attendance", 0), ("Only CSS files", 0)]),
        ("Why alert on error rate rather than only instance count?", "medium", [("Users can be affected even when instances are running", 1), ("Error rates cannot be measured", 0), ("Instance count always equals user success", 0)]),
        ("A dashboard helps operators see what?", "easy", [("Current service behavior at a glance", 1), ("The physical rack password", 0), ("The source code license", 0)]),
        ("Why retain logs for a defined period?", "medium", [("Later incidents may need earlier evidence", 1), ("Logs are useful for only one minute", 0), ("Retention disables metrics", 0)]),
        ("A synthetic check does what?", "easy", [("Probes a service the way a user might", 1), ("Creates a new billing account", 0), ("Resizes a disk automatically", 0)]),
    ],
    "managedclouddb": [
        ("A managed cloud database means the provider handles what?", "easy", [("Much of the server operations", 1), ("The application's data model", 0), ("All query design", 0)]),
        ("Why enable automated backups on a managed database?", "medium", [("Recovery is possible after data loss", 1), ("Backups speed up every query", 0), ("Managed databases cannot fail", 0)]),
        ("A managed replica is often used for what?", "easy", [("Read scaling or failover", 1), ("Replacing the application", 0), ("Assigning public IP addresses", 0)]),
        ("Why place a database in private networking?", "medium", [("It should not be openly reachable from the internet", 1), ("Private databases cannot accept connections", 0), ("Applications cannot use private addresses", 0)]),
        ("Maintenance windows matter because the provider may do what?", "easy", [("Apply updates that briefly affect availability", 1), ("Delete the schema nightly", 0), ("Change the SQL dialect", 0)]),
    ],
    "cloudmessagequeues": [
        ("A cloud message queue holds what?", "easy", [("Messages waiting for a consumer", 1), ("Only virtual machine images", 0), ("Only DNS zones", 0)]),
        ("Why put work on a queue?", "medium", [("Producers and consumers can run at different speeds", 1), ("Queues delete all messages immediately", 0), ("Services cannot call each other otherwise", 0)]),
        ("At-least-once delivery means a consumer should be what?", "easy", [("Prepared to see a message more than once", 1), ("Unable to acknowledge messages", 0), ("Required to drop every message", 0)]),
        ("Why set a visibility timeout?", "medium", [("A failed consumer's message can become available again", 1), ("Timeouts encrypt the queue", 0), ("Messages cannot be retried", 0)]),
        ("A dead-letter queue stores what?", "easy", [("Messages that could not be processed successfully", 1), ("Only successful responses", 0), ("Only instance metrics", 0)]),
    ],
    "cloudcdn": [
        ("A content delivery network caches content where?", "easy", [("At edge locations closer to users", 1), ("Only on the origin database", 0), ("Only in a local browser", 0)]),
        ("Why cache static files at the edge?", "medium", [("Users can download them with less delay", 1), ("Edge caches delete the origin", 0), ("Static files cannot be cached", 0)]),
        ("Cache invalidation is needed when what happens?", "easy", [("Published content changes before the cached copy expires", 1), ("A user opens the homepage", 0), ("The origin is healthy", 0)]),
        ("Why set cache headers carefully?", "medium", [("They tell caches how long a response may be reused", 1), ("Headers replace the file contents", 0), ("CDNs ignore all headers", 0)]),
        ("An origin server is what?", "easy", [("The source the CDN fetches content from", 1), ("A user's laptop only", 0), ("A DNS root hint", 0)]),
    ],
    "multicloudbasics": [
        ("Multi-cloud means using what?", "easy", [("Services from more than one cloud provider", 1), ("Only one local server", 0), ("Only a private spreadsheet", 0)]),
        ("Why might an organization use more than one cloud?", "medium", [("Different providers or regions may fit different needs", 1), ("One cloud cannot run virtual machines", 0), ("Multi-cloud removes all operations work", 0)]),
        ("What extra work does multi-cloud often add?", "easy", [("Identity, networking, and operations across providers", 1), ("Fewer monitoring systems", 0), ("No need for backups", 0)]),
        ("Why avoid assuming two clouds behave identically?", "medium", [("APIs, limits, and failure modes can differ", 1), ("All clouds share one control plane", 0), ("Provider differences never affect apps", 0)]),
        ("Portable infrastructure helps when a team wants to do what?", "easy", [("Move or duplicate a workload with less rewrite", 1), ("Disable all automation", 0), ("Use only manual console clicks", 0)]),
    ],
    "hybridcloud": [
        ("Hybrid cloud connects what?", "easy", [("Private infrastructure with public cloud services", 1), ("Only two laptops on one desk", 0), ("Only offline archives", 0)]),
        ("Why keep some systems on premises in a hybrid design?", "medium", [("Latency, data location, or existing investment may require it", 1), ("Public clouds cannot run applications", 0), ("Hybrid designs forbid cloud services", 0)]),
        ("A hybrid link should be designed for what?", "easy", [("Reliable, appropriately sized connectivity", 1), ("A single unmonitored cable only", 0), ("No routing at all", 0)]),
        ("Why plan identity across hybrid environments?", "medium", [("Users and services need consistent access rules", 1), ("Identity is unused in hybrid systems", 0), ("Each side must use unrelated passwords only", 0)]),
        ("Bursting to the cloud means what?", "easy", [("Sending extra workload to cloud capacity when local capacity is short", 1), ("Deleting the private data center", 0), ("Disabling all scaling", 0)]),
    ],
    "cloudcostmgmt": [
        ("Cloud cost management tracks what?", "easy", [("Spending on cloud resources and services", 1), ("Only employee headcount", 0), ("Only office rent", 0)]),
        ("Why tag resources?", "medium", [("Costs can be grouped by team, app, or environment", 1), ("Tags increase compute speed", 0), ("Untagged resources cannot run", 0)]),
        ("Idle resources raise cost because they do what?", "easy", [("Continue billing while doing little useful work", 1), ("Always shut themselves down", 0), ("Reduce the monthly bill", 0)]),
        ("Why review rightsizing?", "medium", [("An oversized instance can cost more than the workload needs", 1), ("Instance size never affects price", 0), ("Smaller instances always fail", 0)]),
        ("A budget alert notifies someone when what happens?", "easy", [("Spending approaches or passes a set amount", 1), ("A log file is rotated", 0), ("A region is renamed", 0)]),
    ],
    "cloudregions": [
        ("A cloud region is what?", "easy", [("A geographic area with provider facilities", 1), ("A single virtual machine", 0), ("A user role", 0)]),
        ("Why deploy across availability zones?", "medium", [("A problem in one zone need not take down the whole service", 1), ("Zones share one power feed always", 0), ("Regions contain no zones", 0)]),
        ("Data residency rules may require what?", "easy", [("Keeping data in an approved location", 1), ("Storing data in every region", 0), ("Disabling all backups", 0)]),
        ("Why consider latency when choosing a region?", "medium", [("Users farther away may see slower responses", 1), ("Region choice never affects delay", 0), ("All regions are equally close to every user", 0)]),
        ("Cross-region replication copies data to do what?", "easy", [("Keep another regional copy for recovery or locality", 1), ("Delete the primary region", 0), ("Replace identity management", 0)]),
    ],
    "cloudidentityops": [
        ("Cloud identity operations manage what?", "easy", [("Who can sign in and what they may do", 1), ("Only disk sizes", 0), ("Only DNS TTLs", 0)]),
        ("Why prefer roles over long-lived user keys for workloads?", "medium", [("Temporary credentials reduce the risk of a leaked key", 1), ("Workloads cannot use roles", 0), ("Keys never expire", 0)]),
        ("Least privilege in cloud access means what?", "easy", [("Granting only the permissions a task needs", 1), ("Giving every user administrator rights", 0), ("Disabling all authentication", 0)]),
        ("Why review unused cloud accounts and keys?", "medium", [("Forgotten credentials can remain a way in", 1), ("Unused keys expire immediately", 0), ("Reviews delete all resources", 0)]),
        ("Federation lets users sign in with what?", "easy", [("An existing identity provider", 1), ("A shared root password only", 0), ("A local hosts file", 0)]),
    ],
    "containerorchestration": [
        ("Container orchestration coordinates what?", "easy", [("Scheduling and replacing container workloads", 1), ("Only writing Dockerfiles", 0), ("Only building one local image", 0)]),
        ("Why use a scheduler instead of starting containers by hand?", "medium", [("The platform can place and restart workloads automatically", 1), ("Manual starts scale better", 0), ("Schedulers cannot see node capacity", 0)]),
        ("A desired state declaration says what?", "easy", [("How many instances should be running and how they should be configured", 1), ("Only the image author's name", 0), ("Only the host's wallpaper", 0)]),
        ("Why spread replicas across nodes?", "medium", [("One node failure should not stop every replica", 1), ("All replicas must share one process", 0), ("Nodes cannot run more than one container", 0)]),
        ("Rolling updates replace workloads how?", "easy", [("Gradually, so some capacity stays available", 1), ("By deleting the cluster first", 0), ("By stopping every replica at once always", 0)]),
    ],
    "cloudmigration": [
        ("Cloud migration moves what?", "easy", [("Workloads or data to a cloud environment", 1), ("Only office furniture", 0), ("Only local bookmarks", 0)]),
        ("Why assess an application before moving it?", "medium", [("Dependencies and constraints affect the migration approach", 1), ("Every app moves the same way", 0), ("Assessment changes the cloud region automatically", 0)]),
        ("A lift-and-shift migration does what?", "easy", [("Moves a workload with limited redesign", 1), ("Rewrites the entire application first", 0), ("Deletes the source immediately", 0)]),
        ("Why run a pilot migration?", "medium", [("A smaller move reveals issues before the full cutover", 1), ("Pilots replace testing", 0), ("Full cutovers never fail", 0)]),
        ("Cutover planning should include what?", "easy", [("A rollback path if the new environment is not ready", 1), ("Only a new logo", 0), ("Only a press release", 0)]),
    ],
    "cloudcicd": [
        ("A cloud CI/CD pipeline automates what?", "easy", [("Building, testing, and deploying changes", 1), ("Only manual console clicks", 0), ("Only ticket comments", 0)]),
        ("Why run tests before a cloud deployment?", "medium", [("A failing change should not reach the running environment", 1), ("Tests slow deployments and add no value", 0), ("Cloud platforms reject all tested builds", 0)]),
        ("An artifact in a pipeline is what?", "easy", [("A built package or image ready to deploy", 1), ("A deleted branch", 0), ("A billing invoice only", 0)]),
        ("Why deploy to a staging environment first?", "medium", [("Problems can be found before production traffic", 1), ("Staging replaces production forever", 0), ("Production cannot be updated", 0)]),
        ("A rollback returns a service to what?", "easy", [("A previously known good release", 1), ("An empty environment", 0), ("A random untested build", 0)]),
    ],
}
