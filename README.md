# network-lab-playground

A hands-on network behavior lab for learning TCP/IP fundamentals, packet flow, routing, NAT, firewalls, packet capture, real-time media behavior, and practical troubleshooting through reproducible experiments.

The goal of this repository is not to memorize networking terms in isolation. The goal is to build small network topologies, generate traffic, break things intentionally, inspect packets, measure behavior, and explain what happened.

This repo is designed around a simple learning loop:

```text
Build the lab.
Generate traffic.
Observe packets.
Break the network.
Measure the effect.
Explain the root cause.
Document the lesson.
```

## Why this repo exists

Networking can feel abstract when it is only studied through diagrams, definitions, or certification material. Concepts like ARP, routing, NAT, UDP, TCP, jitter, packet loss, and QoS become much easier to understand when they are attached to real behavior.

This repository treats networking as something observable.

Instead of only asking, “What is NAT?” this repo asks:

```text
What changes in the packet path when NAT is added?
Why does outbound traffic work but inbound traffic fail?
What does tcpdump show before and after translation?
What failure mode would this create for VoIP, RTSP, or real-time media?
```

Instead of only asking, “What is UDP?” this repo asks:

```text
What happens when UDP packets are dropped?
Does the sender know?
How does packet loss affect a timestamped media stream?
Why might real-time systems prefer freshness over perfect delivery?
```

The long-term purpose is to build practical networking confidence through experiments that connect directly to software engineering, systems integration, VoIP/RTC, video streaming, and real-time communication systems.

## Project goals

This project is meant to build working knowledge in:

* TCP/IP packet flow
* IP addressing and subnets
* ARP and neighbor discovery
* DNS basics and name resolution failure modes
* TCP vs UDP behavior
* Linux routing tables
* Static routing
* NAT and port forwarding
* Firewall behavior
* Packet capture with `tcpdump` and Wireshark
* Latency, jitter, loss, and reordering with `tc netem`
* Real-time media behavior
* RTSP video streaming with FFmpeg and MediaMTX
* VoIP/RTC-adjacent troubleshooting concepts
* Repeatable lab documentation
* Interview-ready explanations of networking behavior

## Stack

| Tool                | Purpose                                                       |
| ------------------- | ------------------------------------------------------------- |
| Python              | Traffic generators, probes, analyzers, CLI tools, reports     |
| Bash                | Run scripts, cleanup scripts, packet captures, Linux commands |
| Docker              | Repeatable hosts, routers, and isolated networks              |
| Docker Compose      | Lab topologies                                                |
| tcpdump             | Packet capture                                                |
| Wireshark           | Visual packet inspection                                      |
| iproute2            | `ip addr`, `ip route`, `ip neigh`, `ip link`                  |
| tc netem            | Latency, jitter, loss, reordering                             |
| iptables / nftables | NAT and firewall experiments                                  |
| FFmpeg              | Video and RTSP experiments                                    |
| MediaMTX            | RTSP server                                                   |
| Markdown            | Lab writeups and interview explanations                       |

## Repository structure

```text
network-lab-playground/
  README.md

  labs/
    01-tcp-udp-echo/
      README.md
      docker-compose.yml
      Dockerfile
      tcp_server.py
      tcp_client.py
      udp_server.py
      udp_client.py

    02-packet-capture-basics/
      README.md
      docker-compose.yml

    03-routing-basics/
      README.md
      docker-compose.yml
      configure_routes.sh

    04-nat-and-firewall/
      README.md
      docker-compose.yml
      configure_nat.sh
      configure_firewall.sh

    05-loss-jitter-latency/
      README.md
      docker-compose.yml
      udp_timestamp_sender.py
      udp_timestamp_receiver.py

    06-rtsp-ffmpeg-mediamtx/
      README.md
      docker-compose.yml
      ffmpeg_publish.sh

  scripts/
    start_lab.sh
    stop_lab.sh
    capture.sh
    show_routes.sh
    show_neighbors.sh
    show_listeners.sh
    apply_loss.sh
    apply_delay.sh
    clear_qdisc.sh
    cleanup.sh

  docs/
    packet-flow.md
    troubleshooting-playbook.md
    tcp-vs-udp.md
    nat-and-firewalls.md
    realtime-media.md
    interview-explanations.md
```

The `labs/` directory contains individual experiments. Each lab should be runnable on its own and should include its own README.

The `scripts/` directory contains reusable helper scripts for starting labs, stopping labs, capturing packets, inspecting routes, applying impairments, and cleaning up state.

The `docs/` directory contains conceptual notes that connect the labs to broader networking and troubleshooting ideas.

## Lab philosophy

Each lab should follow the same pattern:

```text
Concept
Topology
How to run it
What to observe
How to break it
How to troubleshoot it
What this teaches
How to explain it in an interview
```

A lab is not complete just because the commands work. A lab is complete when the behavior is observable and explainable.

Each lab should answer questions like:

* What is the topology?
* What traffic is being generated?
* What packets should appear?
* What changes when a route, firewall rule, or impairment is added?
* What does failure look like?
* Which layer is involved?
* What commands helped prove the root cause?
* How would this show up in a real system?

## Planned labs

### 01. TCP and UDP Echo

Build a simple client/server lab that compares TCP and UDP behavior.

Concepts:

* IP addresses
* Ports
* Sockets
* Listening services
* TCP connection setup
* UDP datagrams
* Basic packet capture

Questions:

* What does it mean for a server to listen on a port?
* What happens when a TCP service is not listening?
* What happens when a UDP datagram is sent?
* How does packet capture differ between TCP and UDP?

### 02. Packet Capture Basics

Use `tcpdump` and Wireshark to inspect traffic between containers.

Concepts:

* Interfaces
* Capture filters
* Display filters
* TCP handshake
* ICMP packets
* UDP packets
* Source and destination ports

Questions:

* What does a TCP handshake look like?
* What does ICMP echo request/reply look like?
* How do source and destination ports appear in a capture?
* What information is visible at different protocol layers?

### 03. Routing Basics

Create multiple subnets and route traffic through a router container.

Concepts:

* Subnets
* Default gateways
* Routing tables
* Next hops
* IP forwarding
* Static routes

Questions:

* How does a host decide whether traffic is local or remote?
* What happens when there is no route?
* What happens when the default gateway is wrong?
* How can `ip route` explain packet forwarding behavior?

### 04. NAT and Firewall Behavior

Create a lab that demonstrates source NAT, destination NAT, port forwarding, and firewall filtering.

Concepts:

* Private addressing
* SNAT
* DNAT
* PAT
* Connection tracking
* Inbound vs outbound traffic
* Firewall allow/drop/reject behavior

Questions:

* Why does outbound traffic often work through NAT?
* Why is inbound traffic harder?
* What is the difference between a timeout and connection refused?
* Why do NAT and firewalls matter for VoIP, WebRTC, RTSP, and gaming?

### 05. Loss, Jitter, and Latency

Use `tc netem` to impair traffic and observe the effect on TCP and UDP flows.

Concepts:

* Artificial delay
* Jitter
* Packet loss
* Reordering
* TCP retransmission
* UDP loss behavior
* Inter-arrival time

Questions:

* How does TCP respond to packet loss?
* How does UDP respond to packet loss?
* Why does jitter matter for real-time media?
* What does tail latency look like?

### 06. RTP-like Timestamp Stream

Build a small UDP timestamp sender and receiver to simulate real-time media packet behavior.

Concepts:

* Sequence numbers
* Send timestamps
* Receive timestamps
* One-way frame age approximation
* Inter-arrival gaps
* Packet loss detection
* Jitter measurement

Questions:

* How can sequence numbers reveal packet loss?
* How can timestamps reveal delay?
* Why are late packets sometimes useless in real-time systems?
* How does this relate to RTP, VoIP, video streaming, and teleoperation?

### 07. RTSP with FFmpeg and MediaMTX

Publish and receive an RTSP stream using FFmpeg and MediaMTX.

Concepts:

* RTSP control path
* RTP media path
* Video encoding
* Receiver behavior
* Frame cadence
* Packet capture for media streams

Questions:

* What role does MediaMTX play?
* What does FFmpeg publish?
* What traffic appears during stream setup?
* What traffic appears during media delivery?
* How do latency, jitter, and buffering affect real-time video?

## Example workflow

Start a lab:

```bash
./scripts/start_lab.sh 01-tcp-udp-echo
```

Open a shell in the client container:

```bash
docker exec -it netlab-client bash
```

Open a shell in the server container:

```bash
docker exec -it netlab-server bash
```

Run a packet capture:

```bash
./scripts/capture.sh netlab-client eth0
```

Inspect routes:

```bash
./scripts/show_routes.sh netlab-client
```

Inspect neighbor entries:

```bash
./scripts/show_neighbors.sh netlab-client
```

Stop the lab:

```bash
./scripts/stop_lab.sh 01-tcp-udp-echo
```

Clean up:

```bash
./scripts/cleanup.sh
```

## Troubleshooting mindset

This repo is built around practical troubleshooting. The goal is to avoid vague statements like:

```text
The network is broken.
```

Instead, the goal is to become precise:

```text
DNS resolution failed, but the server IP is reachable.
The host is reachable, but the TCP service is not listening.
The route is missing, so the packet has no valid next hop.
The firewall is dropping packets, causing a timeout.
NAT allows outbound connections, but there is no inbound port forwarding rule.
UDP packets are arriving, but jitter is causing unstable inter-arrival timing.
```

Useful commands:

```bash
ip addr
ip route
ip neigh
ss -tulpn
ping
traceroute
dig
nslookup
tcpdump
curl
nc
iptables -L -n -v
iptables -t nat -L -n -v
tc qdisc show
```

## Interview explanation goal

A major purpose of this repository is to turn hands-on labs into clear explanations.

Example:

```text
TCP is connection-oriented. Before application data is exchanged, the client and server establish a connection using a handshake. TCP provides ordering, retransmission, and congestion control.

UDP is connectionless. It sends independent datagrams without delivery guarantees. This makes UDP useful for real-time media because late retransmitted packets may no longer be valuable. However, the application must handle loss, jitter, ordering, and timing behavior itself.
```

Another example:

```text
NAT allows private hosts to communicate outbound by rewriting source addresses and ports. Inbound traffic is harder because the NAT device needs an existing mapping or an explicit port forwarding rule. This is one reason VoIP, WebRTC, and RTSP systems often have NAT traversal challenges.
```

Each lab should produce explanations like this.

## Current status

This repository is in early development.

Initial focus:

```text
1. Build a TCP/UDP echo lab.
2. Capture traffic with tcpdump.
3. Document the difference between TCP and UDP.
4. Add packet loss and observe behavior.
5. Expand into routing, NAT, firewall, and real-time media labs.
```

## Learning outcomes

By building this repository, the expected outcome is practical confidence with networked systems.

After completing the early labs, I should be able to explain:

* What happens when one process talks to another over the network
* How IP addresses and ports identify endpoints
* How TCP and UDP behave differently
* How to inspect live traffic with packet capture
* How hosts use routing tables
* What default gateways do
* Why NAT changes packet behavior
* How firewalls create different failure modes
* How packet loss and jitter affect real-time systems
* How VoIP/RTC/video systems depend on packet timing, media paths, and network behavior

## Long-term direction

Longer-term additions may include:

* WireGuard VPN lab
* SIP and RTP call-flow lab
* Asterisk lab
* WebRTC/STUN/TURN/ICE notes
* QoS and DSCP marking lab
* MTU and fragmentation lab
* Multicast basics lab
* MANET simulation notes
* Python CLI for starting labs and applying impairments
* Automated report generation
* Packet-capture walkthroughs
* Troubleshooting challenge scenarios

## Project framing

This is not meant to be a full CCNA simulator or a replacement for certification study.

It is a practical network systems lab.

The purpose is to build working knowledge through implementation, measurement, and explanation.
