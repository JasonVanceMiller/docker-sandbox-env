It looks like there is a tool called gost, popular in china, for proxying all tcp traffic through websockets, from both the client and server perspective. This also seems to be a common use case for rebelious college students on restrictive wifis. 

1. https://gist.github.com/acalatrava/6f84a2c83d9233e36004d8a30179f077
2. https://hub.docker.com/r/ginuerzh/gost/tags
3. https://github.com/ginuerzh/gost/releases

It looks like gost supports ingress and egress, but we don't care about egress because we can't run it on the client side. So lets look at Wetty. 

4. https://github.com/butlerx/wetty/releases/tag/v2.7.0
5. https://github.com/butlerx/wetty/issues/513

It seems like Wetty is one of those opensource projects that doesn't mind breaking everyone's setups, so you have to downgrade to 2.6.0

Thus we have our final form. 

	WEB BROWSER            +------------------------cluster--------------------------+
						   |                +---------------pod------------------+   |
	  wetty UI -------node port 30443:443---|--> wetty backend:443 ---> sshd:22  |   |
						   |				+------------------------------------+   |
						   +---------------------------------------------------------+

docker build -t sshd . 
docker run -dit --rm  -p 443:443 --name sshd_c sshd
localhost:443/wetty
docker kill sshd_c

minikube start
minikube image load sshd:latest
kubectl apply -f app.yaml 
node_ip:30443/wetty
kubectl delete -f app.yaml 

