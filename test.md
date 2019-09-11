A [Transaction](Elements#transactions) is usually a value-transferring process,
with a relatively simple [execution](Tasks#executing-transactions), but
there is a special kind of Transactions which, on top of transferring value,
also request the execution of custom code. Such custom code must have already
been published to the [Blockchain](Elements#the-blockchain-briefly) in the
form of a SmartContract (*TODO link*) before anyone could request its
execution.  Publishing a SmartContract to the Blockchain is called __deploying
the SmartContract__ (performed as a special Transaction), while requesting the
execution of code from within a SmartContract is referred to as __calling the
SmartContract__. Both the deployment of a SmartContract or a call to one will
require a component dedicated to handling SmartContracts: the [Virtual
Machine](VM). 

