## Tutorial: How to import the Hermes BDI-agent Architecture in a Jason-CLI project 

[How to install the Jason-CLI ?](https://jason-lang.github.io/jason/jason-cli/readme.html)

#### Importing the Hermes:
1) In a terminal command, create a Multiagent System Project, using the command below:
```
jason app create multiAgentSystem
```

2) Create a directory ___lib___ in the project folder and download the MailerAgent library into the library folder, using the command below:
```
wget https://github.com/chon-group/Hermes/releases/latest/download/HermesAgent.jar -P multiAgentSystem/lib/
```
3) Change the file __multiAgentSystem/multiAgentSystem.mas2j__, including the content below: 
```
MAS multiAgentSystem {
    agents:
        alice agentArchClass jason.Hermes;

    aslSourcePath: "src/agt";
}
```

4) Change the file __multiAgentSystem/src/agt/alice.asl__, including the content below.


```
// Agent alice in project multiAgentSystem

/* Initial beliefs and rules */
iotGateway("skynet.chon.group",5500).
myUUID("b91ea9e3-56e7-4547-b78d-3ba89cd9f949").

/* Initial goals */
!start.

/* Plans */
+!start: iotGateway(Server,Port) & myUUID(ID) <- 
    .hermes.configureContextNetConnection("skyNET", Server, Port, ID);
	.hermes.connect("skyNET").
```

5) Execute the Multiagent System
```
jason multiAgentSystem/multiAgentSystem.mas2j
```
#### The expected output:

![](.imgs/jasonImporting.png)