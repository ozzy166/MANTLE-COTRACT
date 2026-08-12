import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("CounterModule", (m) => {
const proposalNames = ["Alice", "Bob", "Charlie"];
  const counter = m.contract("Counter");
  const voting = m.contract("Voting", [proposalNames]);
  const timelockVault = m.contract("TimelockVault");

  m.call(counter, "incBy", [5n]);

  return { counter,voting, timelockVault };
});
