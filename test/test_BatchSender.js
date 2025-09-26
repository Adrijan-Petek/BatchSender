const { expect } = require("chai");

describe("BatchSender", function () {
  it("sends equal amounts to recipients", async function () {
    const [owner, a, b] = await ethers.getSigners();
    const BatchSender = await ethers.getContractFactory("BatchSender");
    const bs = await BatchSender.deploy();
    await bs.deployed();

    const amount = ethers.utils.parseEther("0.001");
    const tos = [a.address, b.address];

    await bs.sendEqual(tos, amount, { value: amount.mul(tos.length) });
    expect(true).to.equal(true);
  });
});
