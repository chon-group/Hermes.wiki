Welcome to the Hermes wiki!

## How to use?
### 1. An example in AgentSpeak(L), using Jason-CLI. 

[How to install the Jason-CLI ?](https://jason-lang.github.io/jason/jason-cli/readme.html)

#### i) In a terminal command, create a Multiagent System Project, using the command below:
```
jason app create multiAgentSystem --console
```

#### ii) Create a directory ___lib___ in the project folder and download the MailerAgent library into the library folder, using the command below:
```
wget https://github.com/chon-group/Hermes/releases/latest/download/HermesAgent.jar -P multiAgentSystem/lib/
```
#### iii) Change the file __multiAgentSystem/multiAgentSystem.mas2j__, including the content below: 
