// Agent uhura in project ncc_1701

/* Initial beliefs and rules */
uhuraUUID("af467a22-eafc-4e87-9f57-882740ab0710").
gateway("skynet.chon.group",5500).  

/* Initial goals */
!connect.

/* Plans */
+!connect: gateway(Server,Port) & uhuraUUID(MyID)  <- 
	.print("Trying to connect in ",Server,":",Port);
    .hermes.configureContextNetConnection("chonNet",Server,Port,MyID);
	.hermes.connect("chonNet").

+!testComm(ACK)[source(X)] <-
	.print("Entreprise listen ",X);
	.hermes.sendOut(X,tell,acknowledgement(ACK)).

+hermes::contextNetConfiguration(Net,Server,Port,ID,Status,Other): Status="true" <-
	.print("Successfuly connected at: ",Net).
