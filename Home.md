Welcome to the Hermes wiki!

## How to use?
### 1. An example in AgentSpeak(L), using Jason-CLI. 

[How to install the Jason-CLI ?](https://jason-lang.github.io/jason/jason-cli/readme.html)

#### i) In a terminal command, create a Multiagent System Project, using the command below:
```
jason app create multiAgentSystem
```

#### ii) Create a directory ___lib___ in the project folder and download the MailerAgent library into the library folder, using the command below:
```
wget https://github.com/chon-group/Hermes/releases/latest/download/HermesAgent.jar -P multiAgentSystem/lib/
```
#### iii) Change the file __multiAgentSystem/multiAgentSystem.mas2j__, including the content below: 
```
MAS multiAgentSystem {
    agents:
        alice agentArchClass jason.Hermes;

    aslSourcePath: "src/agt";
}
```

#### iv) Change the file __multiAgentSystem/src/agt/alice.asl__, including the content below.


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

#### v) Execute the Multiagent System
```
jason multiAgentSystem/multiAgentSystem.mas2j
```
#### vi) If all is correct, the expected output is the follow.

![](.imgs/example_01.png)