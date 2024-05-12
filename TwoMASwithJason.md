# How to use?
## An example in AgentSpeak(L), using Jason-CLI. 

[How to install the Jason-CLI ?](https://jason-lang.github.io/jason/jason-cli/readme.html)

### Enterprise Multiagent System
i) In a terminal command, create a Multiagent System Project, using the command below:
```
jason app create ncc_1701 --console
```

ii) Create a directory ___lib___ in the project folder and download the Hermes Agent Architecture into the library folder, using the command below:
```
wget https://github.com/chon-group/Hermes/releases/latest/download/HermesAgent.jar -P ncc_1701/lib/
```
iii) Change the file __ncc_1701/ncc_1701.mas2j__, including the content below: 

<details>
<summary>content of the file ncc_1701/ncc_1701.mas2j</summary>

```
MAS ncc_1701 {
 agents:
  uhura agentArchClass jason.Hermes;

 aslSourcePath: "src/agt";
}
```
</details>

iv) Create the file __ncc_1701/src/agt/uhura.asl__, including the content below.

<details>
<summary>content of the file ncc_1701/src/agt/uhura.asl</summary>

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

+communication(trying)[source(X)] <-
	.print("Entreprise listen ",X);
	.hermes.sendOut(X,tell,communication(ok)).

+Hermes::contextNetConfiguration(Net,Server,Port,ID,Status,Other): Status="true" <-
	.print("Successfuly connected at: ",Net).
```
</details>

v) Execute the Multiagent System
```
jason ncc_1701/ncc_1701.mas2j
```

### Andoria Multiagent System
i) In other terminal command, create a Multiagent System Project, using the command below:
```
jason app create andoria --console
```

ii) Create a directory ___lib___ in the project folder and download the Hermes Agent Architecture into the library folder, using the command below:
```
wget https://github.com/chon-group/Hermes/releases/latest/download/HermesAgent.jar -P andoria/lib/
```
iii) Change the file __andoria/andoria.mas2j__, including the content below: 

<details>
<summary>content of the file andoria/andoria.mas2j</summary>

```
MAS andoria {
 agents:
  kirk agentArchClass jason.Hermes;

 aslSourcePath: "src/agt";
}
```
</details>

iv) Create the file __andoria/src/agt/kirk.asl__, including the content below.

<details>
<summary>content of the file andoria/src/agt/kirk.asl</summary>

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

+communication(trying)[source(X)] <-
	.print("Entreprise listen ",X);
	.hermes.sendOut(X,tell,communication(ok)).

+Hermes::contextNetConfiguration(Net,Server,Port,ID,Status,Other): Status="true" <-
	.print("Successfuly connected at: ",Net).
```
</details>

v) Execute the Multiagent System
```
jason ncc_1701/ncc_1701.mas2j
```

### Expected output

![](.imgs/enterprise-andoria.png)