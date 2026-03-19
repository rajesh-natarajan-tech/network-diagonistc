 

TCPdump with container level:


kubectl debug is a Kubernetes command that lets you troubleshoot running Pods and nodes without modifying the original workload. It creates an ephemeral debugging container or a copy of the Pod so you can inspect problems safely, even when the original container image has no debugging tools.

to run the ephemeral container namespace must have labeled  pod-security.kubernetes.io/enforce=baseline 



Steps to perform this task 

Gather following information
 
Namespace Name: nginx-ingress
Pod Name:  nginx-ingress-controller-5f4bb6dccc-8sgq7 
Container Name: nginx-ingress
kubectl debug -it nginx-ingress-controller-5f4bb6dccc-8sgq7  --image=docker-repo/network-diagnostics:v261 --target=nginx-ingress -n nginx-ingress
 
kubectl debug -it nginx-ingress-controller-5f4bb6dccc-8sgq7  --image=network-diagnostics:v261 --target=nginx-ingress -n nginx-ingress
 
To Collect the TCPdump
 
tcpdump -i eth0  -w /tmp/nginx-ingress-controller-5f4bb6dccc-8sgq7.pcap
 
upon completion press "control + c" to stop the tcpdump
 
Do not exit, until copy the tmpdump to local jumphost


Open duplicate terminal to Jumphost 



Find the Ephemeratl Container Name:

check the ephemeral Containers
 
kubectl  describe pod  nginx-ingress-controller-5f4bb6dccc-8sgq7   -n nginx-ingress |grep -A1  Ephemeral
Ephemeral Containers:
  debugger-qr7xc:                            --> ephemeral container name


Copy the tcpdump 

kubectl cp nginx-ingress-controller-5f4bb6dccc-8sgq7:/tmp/nginx-ingress-controller-5f4bb6dccc-8sgq7.pcap  /tmp/nginx-ingress-controller-5f4bb6dccc-8sgq7.pcap -c debugger-qr7xc -n nginx-ingress

