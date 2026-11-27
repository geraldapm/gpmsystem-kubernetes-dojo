kubectl create ns ngeteh
kubectl label namespace ngeteh istio.io/dataplane-mode=ambient
kubectl -n ngeteh apply -f <(curl -s https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/httpbin.yaml)
kubectl -n ngeteh apply -f <(curl -s https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/netshoot.yaml)
kubectl create ns ngopi
kubectl label namespace ngopi istio.io/dataplane-mode=ambient
kubectl -n ngopi apply -f <(curl -s https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/httpbin.yaml)
kubectl -n ngopi apply -f <(curl -s https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/netshoot.yaml)
kubectl create ns ngejus
kubectl -n ngejus apply -f https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/netshoot.yaml