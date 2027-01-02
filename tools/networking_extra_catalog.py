"""Extra Networking courses for the demo catalog.

Keep TCP/IP Essentials and Network Security Basics in generate_catalog_seed.py.
This module adds 22 more so the category has 24 courses in total.
Titles stay distinct from the Cybersecurity catalog.
"""

from __future__ import annotations

NETWORKING_EXTRA_COURSES: list[tuple[str, str, str]] = [
    ("Routing Fundamentals", "routingfundamentals", "networking"),
    ("Switching Basics", "switchingbasics", "networking"),
    ("DNS Resolution", "dnsresolution", "networking"),
    ("DHCP Addressing", "dhcpaddressing", "networking"),
    ("Subnetting Practice", "subnettingpractice", "networking"),
    ("IPv6 Essentials", "ipv6essentials", "networking"),
    ("OSI Model Overview", "osimodel", "networking"),
    ("Ethernet and Cabling", "ethernetcabling", "networking"),
    ("Network Topologies", "networktopologies", "networking"),
    ("NAT and Address Sharing", "nataddressing", "networking"),
    ("HTTP Protocol Basics", "httpprotocol", "networking"),
    ("UDP and Real-Time Traffic", "udprealtime", "networking"),
    ("Network Troubleshooting", "nettroubleshooting", "networking"),
    ("Packet Capture Basics", "packetcapture", "networking"),
    ("Load Balancing Concepts", "loadbalancingnet", "networking"),
    ("Quality of Service", "networkqos", "networking"),
    ("BGP Routing Overview", "bgprouting", "networking"),
    ("LAN and WAN Design", "lanwandesign", "networking"),
    ("Wireless Networking Basics", "wirelessnetworking", "networking"),
    ("Network Monitoring", "networkmonitoring", "networking"),
    ("Bandwidth and Latency", "bandwidthlatency", "networking"),
    ("Network Virtualization", "networkvirtualization", "networking"),
]

NETWORKING_TRENDING_SLUGS: tuple[str, ...] = (
    "tcpipessentials",
    "networksecurity",
    "routingfundamentals",
    "subnettingpractice",
    "dnsresolution",
)

NETWORKING_EXTRA_QUESTIONS: dict[str, list[tuple[str, str, list[tuple[str, int]]]]] = {
    "routingfundamentals": [
        ("A router forwards packets based mainly on what?", "easy", [("The destination network address", 1), ("The file extension", 0), ("The monitor size", 0)]),
        ("What does a routing table list?", "medium", [("Networks and the next hop or interface to reach them", 1), ("Only usernames", 0), ("Only CSS rules", 0)]),
        ("A default route is used when what happens?", "easy", [("No more specific route matches", 1), ("The cable is unplugged", 0), ("DNS is disabled", 0)]),
        ("Why do routers decrement a hop limit or TTL?", "medium", [("To stop packets from looping forever", 1), ("To encrypt the payload", 0), ("To assign a MAC address", 0)]),
        ("The next hop is what?", "easy", [("The neighboring device that should receive the packet next", 1), ("The final website title", 0), ("The local disk name", 0)]),
    ],
    "switchingbasics": [
        ("A network switch forwards frames mainly within what?", "easy", [("A local network segment", 1), ("A distant continent only", 0), ("A single text file", 0)]),
        ("How does a switch learn where a device is?", "medium", [("It records the source MAC address seen on a port", 1), ("It asks the user to type every port", 0), ("It uses only the website title", 0)]),
        ("What does a switch do with a frame for an unknown destination?", "easy", [("Floods it out other ports in the same broadcast domain", 1), ("Deletes the source device", 0), ("Converts it to a SQL query", 0)]),
        ("Why separate switch ports into VLANs?", "medium", [("Traffic can be grouped without a separate physical switch", 1), ("VLANs increase cable length", 0), ("Switches cannot forward frames otherwise", 0)]),
        ("A MAC address table maps what?", "easy", [("Hardware addresses to switch ports", 1), ("Usernames to passwords", 0), ("Domain names to colors", 0)]),
    ],
    "dnsresolution": [
        ("DNS resolution finds what for a name?", "easy", [("The matching resource records, often an IP address", 1), ("The user's password", 0), ("The switch port number", 0)]),
        ("What does a recursive resolver do for a client?", "medium", [("Looks up the answer by querying other DNS servers", 1), ("Assigns a new MAC address", 0), ("Formats the local disk", 0)]),
        ("An authoritative DNS server answers from what?", "easy", [("The zone data it is responsible for", 1), ("A random neighbor's cache only", 0), ("The browser history", 0)]),
        ("Why do resolvers cache DNS answers?", "medium", [("Repeated lookups can be answered without asking again immediately", 1), ("Caches change the domain owner", 0), ("DNS cannot answer twice", 0)]),
        ("A CNAME record points a name to what?", "easy", [("Another domain name", 1), ("A printer tray", 0), ("A SQL table", 0)]),
    ],
    "dhcpaddressing": [
        ("DHCP gives a client what?", "easy", [("An IP address and related network settings", 1), ("A new monitor", 0), ("A database password", 0)]),
        ("Why use a DHCP lease time?", "medium", [("Addresses can be reused after a client leaves", 1), ("Leases encrypt every packet", 0), ("Clients cannot keep an address otherwise", 0)]),
        ("What is a DHCP reservation?", "easy", [("A chosen address kept for a specific client", 1), ("A deleted subnet", 0), ("A firewall log", 0)]),
        ("Why must a DHCP server's pool match the local subnet?", "medium", [("Clients need an address that belongs on that network", 1), ("Pools are only labels", 0), ("DHCP ignores subnet masks", 0)]),
        ("Besides an address, DHCP often supplies what?", "easy", [("Gateway and DNS server settings", 1), ("A new operating system", 0), ("A website theme", 0)]),
    ],
    "subnettingpractice": [
        ("Subnetting divides what?", "easy", [("A larger IP network into smaller networks", 1), ("A cable into shorter pieces", 0), ("A website into CSS files", 0)]),
        ("What does a longer prefix length mean?", "medium", [("Fewer host addresses in that subnet", 1), ("More host addresses always", 0), ("No network bits at all", 0)]),
        ("The network address of a subnet identifies what?", "easy", [("The subnet itself, not a usable host", 1), ("The default printer", 0), ("The DNS owner", 0)]),
        ("Why calculate the broadcast address?", "medium", [("It is reserved and should not be assigned to a host", 1), ("Broadcast addresses replace gateways", 0), ("Hosts cannot send unicast otherwise", 0)]),
        ("Two hosts on different subnets usually need what to communicate?", "easy", [("A router or gateway", 1), ("The same browser", 0), ("A shared spreadsheet", 0)]),
    ],
    "ipv6essentials": [
        ("IPv6 addresses are how long?", "easy", [("128 bits", 1), ("32 bits", 0), ("8 bits", 0)]),
        ("Why was IPv6 introduced?", "medium", [("IPv4 address space is limited", 1), ("IPv4 cannot carry any packets", 0), ("Switches require IPv6 only", 0)]),
        ("IPv6 often writes addresses in what form?", "easy", [("Hexadecimal groups separated by colons", 1), ("Only dotted decimal", 0), ("Only MAC addresses", 0)]),
        ("What does SLAAC let a host do?", "medium", [("Configure an address from router advertisements", 1), ("Disable all routing", 0), ("Replace DNS entirely", 0)]),
        ("A link-local IPv6 address is used for what?", "easy", [("Communication on the local link", 1), ("Global website branding", 0), ("Disk encryption", 0)]),
    ],
    "osimodel": [
        ("The OSI model divides networking into how many layers?", "easy", [("Seven", 1), ("Two", 0), ("Twenty", 0)]),
        ("Why use a layered model when troubleshooting?", "medium", [("Problems can be isolated to a layer and its neighbors", 1), ("Layers hide every cable fault", 0), ("The model replaces ping", 0)]),
        ("Which OSI layer is closest to the application?", "easy", [("Layer 7", 1), ("Layer 1", 0), ("Layer 3 only", 0)]),
        ("The transport layer is mainly concerned with what?", "medium", [("End-to-end delivery between processes", 1), ("Physical cable type only", 0), ("Monitor resolution", 0)]),
        ("Encapsulation means each layer does what?", "easy", [("Adds its own header around the data from above", 1), ("Deletes the payload", 0), ("Renames the host", 0)]),
    ],
    "ethernetcabling": [
        ("Ethernet commonly carries frames over what?", "easy", [("Copper or fiber links", 1), ("Only paper forms", 0), ("Only Bluetooth headphones", 0)]),
        ("Why match cable category to the needed speed?", "medium", [("Lower-grade cable may not support higher rates reliably", 1), ("Cable type changes the IP address", 0), ("All cables are identical", 0)]),
        ("A duplex mismatch can cause what?", "easy", [("Poor throughput and errors on the link", 1), ("A new subnet mask", 0), ("Automatic DNS updates", 0)]),
        ("Why label both ends of a cable?", "medium", [("Technicians can trace the connection later", 1), ("Labels increase bandwidth", 0), ("Unlabeled cables cannot carry frames", 0)]),
        ("Fiber is often chosen when a link needs what?", "easy", [("Longer distance or higher capacity", 1), ("A shorter hostname", 0), ("A different file format", 0)]),
    ],
    "networktopologies": [
        ("A network topology describes what?", "easy", [("How devices and links are arranged", 1), ("Only the color of cables", 0), ("Only user passwords", 0)]),
        ("A star topology connects devices how?", "medium", [("Each device links to a central switch or hub", 1), ("Every device is daisy-chained with no center", 0), ("No links exist", 0)]),
        ("Why add redundant links in a design?", "easy", [("A single failed link should not isolate the network", 1), ("Redundancy always halves bandwidth", 0), ("Redundant links replace addressing", 0)]),
        ("A mesh topology provides what?", "medium", [("Multiple paths between devices", 1), ("Only one shared cable", 0), ("No forwarding decisions", 0)]),
        ("Topology diagrams help operators do what?", "easy", [("See dependencies before changing the network", 1), ("Encrypt traffic automatically", 0), ("Assign disk quotas", 0)]),
    ],
    "nataddressing": [
        ("NAT translates what?", "easy", [("IP addresses between networks, often private and public", 1), ("File names to folders", 0), ("MAC addresses to usernames", 0)]),
        ("Why do many home networks use private addresses?", "medium", [("Many devices can share one public address", 1), ("Private addresses are globally unique", 0), ("NAT replaces DNS", 0)]),
        ("Port address translation distinguishes sessions by what?", "easy", [("Transport port numbers as well as addresses", 1), ("Cable color", 0), ("Hostname length", 0)]),
        ("Why can NAT complicate inbound connections?", "medium", [("Outside hosts do not see the private address directly", 1), ("NAT blocks all outbound traffic", 0), ("Private addresses cannot be routed inside the LAN", 0)]),
        ("A NAT table records what?", "easy", [("Active translations between inside and outside addresses", 1), ("Only website titles", 0), ("Only disk partitions", 0)]),
    ],
    "httpprotocol": [
        ("HTTP is used mainly to do what?", "easy", [("Exchange requests and responses between clients and servers", 1), ("Assign IP addresses", 0), ("Forward Ethernet frames", 0)]),
        ("What does an HTTP status code tell the client?", "medium", [("The outcome of the request", 1), ("The switch port", 0), ("The cable category", 0)]),
        ("HTTPS adds what to HTTP?", "easy", [("TLS protection for the connection", 1), ("A new IP version", 0), ("A longer MAC address", 0)]),
        ("Why are HTTP headers useful?", "medium", [("They carry metadata such as content type and caching rules", 1), ("Headers replace the URL", 0), ("HTTP cannot send a body otherwise", 0)]),
        ("A GET request is typically used to do what?", "easy", [("Retrieve a resource", 1), ("Format a disk", 0), ("Assign a DHCP lease", 0)]),
    ],
    "udprealtime": [
        ("UDP is described as what kind of transport?", "easy", [("Connectionless", 1), ("Always reliable and ordered", 0), ("A routing protocol only", 0)]),
        ("Why do some real-time apps prefer UDP?", "medium", [("Late data may be less useful than a quick delivery", 1), ("UDP retransmits every lost packet automatically", 0), ("UDP replaces IP", 0)]),
        ("UDP does not provide which TCP feature by itself?", "easy", [("Built-in retransmission and ordering", 1), ("A source and destination port", 0), ("A checksum field", 0)]),
        ("Why can applications add their own reliability on UDP?", "medium", [("The app can decide which lost data must be resent", 1), ("UDP forbids application headers", 0), ("Reliability is impossible above UDP", 0)]),
        ("DNS queries often use UDP because what is true?", "easy", [("Many lookups are small and benefit from low overhead", 1), ("UDP encrypts every name", 0), ("TCP cannot carry DNS", 0)]),
    ],
    "nettroubleshooting": [
        ("Network troubleshooting starts by doing what?", "easy", [("Confirming the symptom and the affected path", 1), ("Replacing every switch", 0), ("Deleting all routes", 0)]),
        ("Why test from the local host outward?", "medium", [("A nearby failure can explain a remote symptom", 1), ("Remote tests always fail first", 0), ("Local links never fail", 0)]),
        ("Ping checks what?", "easy", [("Whether a host answers a basic reachability probe", 1), ("The website design", 0), ("The disk serial number", 0)]),
        ("Why compare a failing path with a working one?", "medium", [("The difference often points to the broken hop or setting", 1), ("Working paths cannot be measured", 0), ("Comparison changes the IP address", 0)]),
        ("A traceroute helps identify what?", "easy", [("Hops along the path to a destination", 1), ("The database schema", 0), ("The CSS cascade", 0)]),
    ],
    "packetcapture": [
        ("A packet capture records what?", "easy", [("Frames or packets seen on an interface", 1), ("Only the desktop wallpaper", 0), ("Only SQL backups", 0)]),
        ("Why filter a capture?", "medium", [("The interesting traffic is easier to inspect", 1), ("Filters increase cable speed", 0), ("Captures cannot be saved otherwise", 0)]),
        ("What can a capture show about a TCP session?", "easy", [("Handshake, sequence, and retransmission details", 1), ("The user's password in every case", 0), ("The physical rack location", 0)]),
        ("Why capture on the correct interface?", "medium", [("Traffic on another path will not appear", 1), ("Any interface shows every network", 0), ("Captures ignore interfaces", 0)]),
        ("Timestamps in a capture help analysts do what?", "easy", [("Order events and measure delays", 1), ("Change the IP address", 0), ("Rename the host", 0)]),
    ],
    "loadbalancingnet": [
        ("A load balancer distributes what?", "easy", [("Incoming requests across multiple servers", 1), ("IP addresses to cables", 0), ("DNS zones to printers", 0)]),
        ("Why health-check backend servers?", "medium", [("Traffic should not be sent to a server that cannot serve it", 1), ("Health checks assign MAC addresses", 0), ("Backends never fail", 0)]),
        ("Round robin sends each new request where?", "easy", [("To the next server in turn", 1), ("Only to the first server forever", 0), ("To a random DNS root", 0)]),
        ("Why use session affinity for some apps?", "medium", [("A client may need to return to the same backend", 1), ("Affinity disables load balancing", 0), ("All apps store no session state", 0)]),
        ("A virtual IP on a load balancer is what?", "easy", [("The address clients use to reach the service", 1), ("A private cable label", 0), ("A database primary key", 0)]),
    ],
    "networkqos": [
        ("Quality of service policies decide what?", "easy", [("How different traffic is queued or prioritized", 1), ("Which user owns a file", 0), ("Which CSS theme to load", 0)]),
        ("Why mark voice packets for priority?", "medium", [("Delay and jitter hurt a live call more than a file download", 1), ("Voice packets cannot use IP", 0), ("Priority increases cable length", 0)]),
        ("Traffic shaping does what?", "easy", [("Smooths or limits the rate of selected traffic", 1), ("Deletes routing tables", 0), ("Assigns new hostnames", 0)]),
        ("Why classify traffic before applying QoS?", "medium", [("The policy must know which packets get which treatment", 1), ("Classification replaces addressing", 0), ("All packets are identical to QoS", 0)]),
        ("Congestion happens when what is true?", "easy", [("Demand on a link exceeds what it can forward promptly", 1), ("A hostname is too short", 0), ("DNS cache is empty", 0)]),
    ],
    "bgprouting": [
        ("BGP exchanges what between networks?", "easy", [("Reachability information for IP prefixes", 1), ("Ethernet cable maps", 0), ("User passwords", 0)]),
        ("Why do organizations use BGP with a provider?", "medium", [("They can announce their prefixes and learn external routes", 1), ("BGP assigns local MAC addresses", 0), ("Providers cannot route without BGP on every LAN", 0)]),
        ("An autonomous system is what?", "easy", [("A network under one routing administration", 1), ("A single Ethernet cable", 0), ("A CSS framework", 0)]),
        ("Why filter BGP advertisements?", "medium", [("A network should not accept or announce unintended prefixes", 1), ("BGP cannot carry prefixes otherwise", 0), ("Filters disable all routing", 0)]),
        ("A BGP path includes what?", "easy", [("The autonomous systems used to reach a prefix", 1), ("Only the local hostname", 0), ("Only a DHCP lease", 0)]),
    ],
    "lanwandesign": [
        ("A LAN typically covers what?", "easy", [("A local site such as a building or campus", 1), ("Every network on the internet", 0), ("Only a single process", 0)]),
        ("A WAN connects what?", "medium", [("Sites that are geographically separated", 1), ("Only two processes on one laptop", 0), ("Only files in one folder", 0)]),
        ("Why place servers close to the users who need them?", "easy", [("Shorter paths can reduce delay", 1), ("Distance never affects networks", 0), ("Servers cannot use routing", 0)]),
        ("Why document addressing and VLANs in a site design?", "medium", [("Operators need a map before adding or fixing devices", 1), ("Documentation assigns IP addresses automatically", 0), ("VLANs cannot be planned", 0)]),
        ("A site uplink is what?", "easy", [("The link that connects the local network to another network", 1), ("A local printer cable only", 0), ("A database index", 0)]),
    ],
    "wirelessnetworking": [
        ("A wireless LAN lets devices connect how?", "easy", [("Over radio instead of a cable", 1), ("Only through a serial console", 0), ("Only with a fiber splice", 0)]),
        ("What does an SSID identify?", "medium", [("A wireless network name", 1), ("A MAC address table", 0), ("A SQL schema", 0)]),
        ("Why do access points use channels?", "easy", [("Nearby radios need separated frequencies to reduce interference", 1), ("Channels replace IP addresses", 0), ("Wireless networks cannot use channels", 0)]),
        ("Why survey signal coverage before placing access points?", "medium", [("Dead spots and overlap affect client connectivity", 1), ("Coverage is identical everywhere", 0), ("Clients ignore signal strength", 0)]),
        ("A wireless client associates with what?", "easy", [("An access point for that network", 1), ("A database replica", 0), ("A CSS file", 0)]),
    ],
    "networkmonitoring": [
        ("Network monitoring watches what?", "easy", [("Availability, errors, and traffic levels", 1), ("Only office seating", 0), ("Only document fonts", 0)]),
        ("Why alert on interface errors?", "medium", [("Rising errors often precede a user-visible outage", 1), ("Errors increase bandwidth", 0), ("Monitoring cannot see counters", 0)]),
        ("SNMP is commonly used to do what?", "easy", [("Collect device status and counters", 1), ("Replace all routing", 0), ("Format disks", 0)]),
        ("Why keep a baseline of normal traffic?", "medium", [("Unusual spikes are easier to recognize", 1), ("Baselines disable alerts", 0), ("Traffic never changes", 0)]),
        ("An uptime check confirms what?", "easy", [("That a service or device is responding", 1), ("That a cable is the right color", 0), ("That a hostname is unique globally", 0)]),
    ],
    "bandwidthlatency": [
        ("Bandwidth measures what?", "easy", [("How much data a link can carry over time", 1), ("How many users are logged in", 0), ("The length of a hostname", 0)]),
        ("Latency measures what?", "medium", [("How long data takes to travel", 1), ("How many cables are installed", 0), ("The number of DNS records", 0)]),
        ("Why can a high-bandwidth link still feel slow?", "easy", [("High latency delays each exchange", 1), ("Bandwidth and delay are the same thing", 0), ("Latency only affects printers", 0)]),
        ("Jitter is variation in what?", "medium", [("Packet delay", 1), ("Cable color", 0), ("Domain ownership", 0)]),
        ("A throughput test estimates what?", "easy", [("The actual data rate achieved on a path", 1), ("The number of VLANs", 0), ("The DHCP lease time", 0)]),
    ],
    "networkvirtualization": [
        ("Network virtualization creates what?", "easy", [("Logical networks on shared physical infrastructure", 1), ("Only physical cable trays", 0), ("Only local user accounts", 0)]),
        ("Why use virtual networks in a data center?", "medium", [("Tenants or applications can be isolated without separate hardware", 1), ("Virtual networks cannot carry packets", 0), ("Physical switches cannot forward frames", 0)]),
        ("An overlay network runs how?", "easy", [("On top of an existing underlay network", 1), ("Only on paper diagrams", 0), ("Without any IP addresses", 0)]),
        ("Why map a virtual interface to a physical one carefully?", "medium", [("Traffic must leave through the intended path", 1), ("Mapping changes the OSI layer count", 0), ("Virtual interfaces cannot send frames", 0)]),
        ("A virtual switch forwards traffic for what?", "easy", [("Virtual machines or containers on a host", 1), ("Only printers in another building", 0), ("Only DNS root servers", 0)]),
    ],
}
