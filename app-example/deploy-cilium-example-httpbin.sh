kubectl create ns ngeteh
kubectl label namespace ngeteh istio.io/dataplane-mode=ambient
kubectl label namespace ngeteh \
  pod-security.kubernetes.io/enforce=privileged \
  pod-security.kubernetes.io/audit=privileged \
  pod-security.kubernetes.io/warn=privileged
kubectl -n ngeteh apply -f <(curl -s https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/httpbin.yaml)
kubectl -n ngeteh apply -f <(curl -s https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/netshoot.yaml)
kubectl create ns ngopi
kubectl label namespace ngopi istio.io/dataplane-mode=ambient
kubectl label namespace ngopi \
  pod-security.kubernetes.io/enforce=privileged \
  pod-security.kubernetes.io/audit=privileged \
  pod-security.kubernetes.io/warn=privileged
kubectl -n ngopi apply -f <(curl -s https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/httpbin.yaml)
kubectl -n ngopi apply -f <(curl -s https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/netshoot.yaml)
kubectl create ns ngejus
kubectl label namespace ngejus \
  pod-security.kubernetes.io/enforce=privileged \
  pod-security.kubernetes.io/audit=privileged \
  pod-security.kubernetes.io/warn=privileged
kubectl -n ngejus apply -f https://raw.githubusercontent.com/cilium/cilium/1.20.5/examples/kubernetes-istio/netshoot.yaml