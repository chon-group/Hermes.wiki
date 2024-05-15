## Tutorial: Using the Hermes BDI-agent Architecture in a JaCaMo-CLI project 

[How to install the JaCaMo-CLI ?](https://github.com/chon-group/dpkg-jacamo)

### Scenario
In this example, there is two Multi-Agent Systems (MAS) **andoria** and **enterprise**. In the first MAS, the BDI-agent *kirk* is sending a message, over a IoT Network, to the agent *uhura* in the second MAS.

![](.imgs/enterprise-andoria-scenario.png)

#### Enterprise Multiagent System

<details>
<summary>Instructions to enterprise MAS</summary>

1) In a terminal command, create a Multiagent System Project, using the command below:
```
jacamo app create ncc_1701 --console
```

2) Including the maven dependencies repository:

```
sed -i '/repositories {/ a    maven { url "https://bitbucket.org/endler/contextnet-dependencies/raw/master/" }' ncc_1701/build.gradle
```

3) Change the file __ncc_1701/ncc_1701.jcm__, including the content below: 

```
mas ncc_1701 {

    agent uhura {
      ag-arch: jason.Hermes 
    }

    uses package: hermes "com.github.chon-group:Hermes:+"
}
```

4) Create the file __ncc_1701/src/agt/uhura.asl__, including the content below:


```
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
```


5) Execute the Multiagent System
```
jacamo ncc_1701/ncc_1701.jcm
```

</details>


#### Andoria Multiagent System
<details>
<summary>Instructions to andoria MAS</summary>

1) In other terminal command, create a Multiagent System Project, using the command below:
```
jacamo app create andoria --console
```

2) Including the maven dependencies repository:
```
sed -i '/repositories {/ a    maven { url "https://bitbucket.org/endler/contextnet-dependencies/raw/master/" }' andoria/build.gradle
```

3) Change the file __andoria/andoria.jcm__, including the content below: 

```
mas andoria {

    agent kirk {
      ag-arch: jason.Hermes 
    }

    uses package: hermes "com.github.chon-group:Hermes:+"
}
```


4) Create the file __andoria/src/agt/kirk.asl__, including the content below.


```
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

+hermes::contextNetConfiguration(Net,Server,Port,ID,Status,Other): Status="true" <-
	.print("Successfuly connected at: ",Net).

```

v) Execute the Multiagent System
```
jacamo andoria/andoria.jcm
```
</details>


### Expected output

![](.imgs/jacamoEnterprise.png)

![](.imgs/jacamoAndoria.png)
