import type { WalletAPIClient } from "@ledgerhq/wallet-api-client";
import { DeeplinkModule } from "../src";

describe("DeeplinkModule", () => {
  it("requests custom.deeplink.open with the url", async () => {
    const request = jest.fn().mockResolvedValue(undefined);
    const deeplink = new DeeplinkModule({
      request,
    } as unknown as WalletAPIClient);

    await deeplink.open("ledgerlive://accounts");

    expect(request).toHaveBeenCalledWith("custom.deeplink.open", {
      url: "ledgerlive://accounts",
    });
  });

  it("forwards the error returned by the wallet", async () => {
    const error = new Error("permission denied");
    const request = jest.fn().mockRejectedValue(error);
    const deeplink = new DeeplinkModule({
      request,
    } as unknown as WalletAPIClient);

    await expect(deeplink.open("ledgerlive://accounts")).rejects.toBe(error);
  });
});
