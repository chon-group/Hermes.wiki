// Agent kirk in project andoria

/* Initial beliefs and rules */
kirkUUID("80d9c5b3-5327-4836-b722-7481061affef").
uhuraUUID("af467a22-eafc-4e87-9f57-882740ab0710").
gateway("skynet.chon.group",5500).  

/* Initial goals */
!connect.

/* Plans */	
+!connect: gateway(Server,Port) & kirkUUID(ID) <-
	.print("Trying to connect in ",Server,":",Port);
	.hermes.configureContextNetConnection("chonNet",Server,Port,ID);
	.hermes.connect("chonNet");
	!testComm.

+!testComm: uhuraUUID(Uhura) <-
	.print("Kirk to Enterprise...");
    .random(R); +ack(R); 
	.hermes.sendOut(Uhura, achieve, testComm(R)); 
    .wait(5000*R);
	!testComm.


+acknowledgement(ACK)[source(X)]: ack(ACK)<- 
	.drop_desire(testComm);
	.print("IoT Gateway is working!").

+Hermes::contextNetConfiguration(Net,Server,Port,ID,Status,Other): Status="true" <-
	.print("Successfuly connected at: ",Net).
