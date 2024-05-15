// Agent bob in project multiAgentSystem

/* Initial beliefs and rules */
iotGateway("skynet.chon.group",5500).
myUUID("b91ea9e3-56e7-4547-b78d-3ba89cd9f949").

/* Initial goals */
!start.

/* Plans */
+!start: iotGateway(Server,Port) & myUUID(ID) <- 
    .hermes.configureContextNetConnection("skyNET", Server, Port, ID);
    .hermes.connect("skyNET").
