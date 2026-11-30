Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D68606A325
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 09:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lyLfNb1O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdJ8W67QGz2yHD;
	Mon, 30 Nov 2026 20:08:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::431"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796029691;
	cv=none; b=obziBtKa4bVpvV3sajHwLcYV9FiX6pLP8SQKMivCwkuFXiy6zOy80hAeE9SsEfOD/uGJQKs4FxG2rGJY+tIdepRdJtyC6jeIIAByLf4AFr59eYqWtwkBgtnzzqc/rDhrktQSB3CwiBNNLe3xpTDfdG1ZWQ3ZwoHQiH4FfoazDGXtN57QRlbsHV83NNyTmNRZje8nvCxLl147sIRYlcvfDJD1efWSbLZf2hHwilhz9O/INj02bn/S5i+YcaRz2cRhINR+vpg3XE2SD5HhApQpCOdUN6t2Wm9W/jwHUGiBMnUQIt6bDcj9Gr5a4uZVOqnuNJyczQ2PdoBfEvyF+AumSA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796029691; c=relaxed/relaxed;
	bh=tUN9tEvr9LNvWsHTZBdHLwyocFdmdYvLvfST5A1T1yk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=NN3mObKAeQXDaQ9Cr5kjEoxQhODMQetGEdaU574zVDOei28fixHbU3nD9JmQL/o9iix7coYLszenM6STSK2fcbLTB1OskYbJN5oB5PhtvLxK/NtWRscHTxKGI7lnvJxHVyJWbWk5MEeki+3igKWcKg7ROWWctDyPBiMCQFKI5oNQcHsHqQhPPsPT7swTDdVQUs2Wgt81fhj8jzA7vyYMiJol71LxFYYIns7sj2KK11JMtQtwBy5BF/Kcz9hR+SL3QrEeFiLV4eXcwzkt1Jmuo+t3btQKvR9HRWJtwVmXQey/gTIps30qf/AtDG1DXuPOSHCym1C49LrtUsYXA2nHWA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lyLfNb1O; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::431; helo=mail-pf1-x431.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lyLfNb1O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::431; helo=mail-pf1-x431.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x431.google.com (mail-pf1-x431.google.com [IPv6:2607:f8b0:4864:20::431])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdJ8T1g8Zz2xLG
	for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 20:08:07 +1100 (AEDT)
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so5990053b3a.1
        for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 01:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796029684; x=1796634484; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tUN9tEvr9LNvWsHTZBdHLwyocFdmdYvLvfST5A1T1yk=;
        b=lyLfNb1OK4hgMhhnTzW/SF63uxzBHQ4BUgfiniSGVG2IVP+6qQkrVMleHYlT23llxg
         AG+kUsl9OREks7UBe5X4HkcYsFoNIu9yOzQrITX8L9s5t4sL98z2CEjyVnlhJ/OTi+JP
         Ru+3sxurQJymrw3N40X8SazaX9ZFj3x2H1/0i9js+70njD24OssS0EY2lSVrgO9YH7zZ
         ZmVK10+z6WlMChCIfGCZ+LGAlRpC//KL6qoEyL+y3zFmNfR+V12/rlwhk/ZcvypZW5xI
         7NcqL25wpSZys1lzQpeg1WPYbX9R3r7eDOlOilUAq6t4gj72PLTrkdXRZ+HBGykggo1Q
         U9KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029684; x=1796634484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tUN9tEvr9LNvWsHTZBdHLwyocFdmdYvLvfST5A1T1yk=;
        b=JZgRioUldt/+FkX73Seh9cYUNqwu1vHLbTnzBmKaL0BH8T2o37+0xsKPt/pPh8H4rr
         93dIIx+yypadFf+wfTr9S5Yb0ntNXxowdR+ZF18FXtgZHhOtIwcD1ykLzFPEt6B7sSYX
         aVxwlN4TYx2rddTliwNXFLC9cBYuKnAxuR0+m6uby4ligMSOLoLMdLO/ZybdSArwbkad
         jOVhoKLq4WuxcDFSzuDyiGQsMCnTtiTCK03ZefhdZHl9zY6BxnDjNpiSZ/ipAgDKCa2M
         w1+3M2SDqCekQ1jeHb9gZJ2qW2tOLT/7pU+kTSxRiQqwAEoCb6cRnboESAzYyU+uqNYr
         AmVw==
X-Forwarded-Encrypted: i=1; AL+hErFKteU4ZWi79LmjB8SNuOg95Q6dnKsc4lskj40bHFkUj6ZEbzEska6lLmLTt4lvfT6KQOP+ghAa@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/dvcJegntSxlzJWGlGksmku/yZMhXX2dYwQT2v7BA6f2Tqxttc
	+vKKjKxigv+fmjH9myMA36FK+/wBayJbSIk4Gh8RanbboHdNzbkR1YrY4q+HoEYIG60=
X-Gm-Gg: AZFdTZft/FbUm3rWnIV6pr4w3TXRMPU/GdQItvkSgUf7HS0AMHgzoUKC0VLSeeh0cV0
	x7x1eqtUQlZ04rf3XoG9HQCcP9uxe633d1nlBEDjmqvbTaLtweA0XHVxDIpcfnNy97Gk7ttAicM
	wDYF2PJRMkYhroPzFn3bGsDB/ZgouEIIM6pKrzfvddq7KNagsTbD8pF0O6YP3gZ1p0Rmjqjxzwb
	L8+lD9du9gDky9qIaBRYXPBMIv01ZCYfQL+PxP7JYgTqLJnXxouMDAnenA/uHDGcBp2Eclj3mz6
	lvaAjXz/sVJXBq1nhWMZAsKt4HBCLimO8VtZzfNqbUJlyNJJfuVhO1KsCUx7BkfNubpe9VvpBRF
	bAYznwg4LLkQ2G8QGaFGFVjGJEjcts4IwnhMNlRJZR5hGbNg4mjto+htdpy+ViaINqqgo7pLhpo
	YGcuNIN4QmVer+QtzYs39e5WleWoTt/KhJrN++Nh3XN2vISgraVUNecQaynIfF/Hz8kcTN11blO
	1TZiEVQHKyAr8t2ygM8mYW6ngkCOicWGRzdG6CI5/59xqxROHAvA9KYeFLhHYzlM5Vz8LFwTCyU
	i6q+eO0x+N3j8PSLY1tUwh60uvDg4TBd1CWknC7aciInDKatAkBhfT/wdS4e4X9vbwDsXGvLkp5
	k4ZYVo8DYuDhTyw==
X-Received: by 2002:a05:6a00:929c:b0:8b8:39ac:fed9 with SMTP id d2e1a72fcca58-8c7ddbc8689mr24630678b3a.27.1796029684410;
        Mon, 30 Nov 2026 01:08:04 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f11da2sm16825663b3a.55.2026.11.30.01.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:08:04 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	linux-clk@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH] clk: npcm7xx: Mark the dividers read-only
Date: Mon, 30 Nov 2026 09:08:02 +0000
Message-ID: <20261130090802.714600-1-william@wkennington.com>
X-Mailing-List: openbmc@lists.ozlabs.org
List-Id: <openbmc.lists.ozlabs.org>
List-Help: <mailto:openbmc+help@lists.ozlabs.org>
List-Owner: <mailto:openbmc+owner@lists.ozlabs.org>
List-Post: <mailto:openbmc@lists.ozlabs.org>
List-Subscribe: <mailto:openbmc+subscribe@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-digest@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UPPERCASE_50_75 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tomer Maimon <tmaimon77@gmail.com>

The NPCM7xx clock dividers are programmed by the boot firmware. The
driver registers them as ordinary dividers, so a consumer that calls
clk_set_rate() reprograms them.

Register the dividers with CLK_DIVIDER_READ_ONLY, so that the kernel
keeps what the firmware has set up. clk-npcm8xx already registers most
of its dividers this way. The SPI3 divider stays writable.

The one in-tree consumer that sets the rate of these clocks is
spi-npcm-fiu, which asks for the maximum frequency of the flash on each
transfer. FIU0 and FIUX are clocked from the SPI0 and SPIX dividers, so
they now stay at the rate the firmware chose and clk_set_rate() on them
succeeds without changing anything. FIU3 is clocked from the SPI3
divider and is not affected.

Signed-off-by: Tomer Maimon <tmaimon77@gmail.com>
[william@wkennington.com: add the flag in place, rewrite the commit message]
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/clk/clk-npcm7xx.c | 38 +++++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/clk/clk-npcm7xx.c b/drivers/clk/clk-npcm7xx.c
index 562d2d406d7a..cb206d22e0f7 100644
--- a/drivers/clk/clk-npcm7xx.c
+++ b/drivers/clk/clk-npcm7xx.c
@@ -335,66 +335,66 @@ static const struct npcm7xx_clk_mux_data npcm7xx_muxes[] __initconst = {
 /* configurable dividers: */
 static const struct npcm7xx_clk_div_data npcm7xx_divs[] __initconst = {
 	{NPCM7XX_CLKDIV1, 28, 3, NPCM7XX_CLK_S_ADC,
-	NPCM7XX_CLK_S_TIMER, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_ADC},
+	NPCM7XX_CLK_S_TIMER, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_ADC},
 	/*30-28 ADCCKDIV*/
 	{NPCM7XX_CLKDIV1, 26, 2, NPCM7XX_CLK_S_AHB,
-	NPCM7XX_CLK_S_AXI, 0, CLK_IS_CRITICAL, NPCM7XX_CLK_AHB},
+	NPCM7XX_CLK_S_AXI, CLK_DIVIDER_READ_ONLY, CLK_IS_CRITICAL, NPCM7XX_CLK_AHB},
 	/*27-26 CLK4DIV*/
 	{NPCM7XX_CLKDIV1, 21, 5, NPCM7XX_CLK_S_TIMER,
-	NPCM7XX_CLK_S_TIM_MUX, 0, 0, NPCM7XX_CLK_TIMER},
+	NPCM7XX_CLK_S_TIM_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_TIMER},
 	/*25-21 TIMCKDIV*/
 	{NPCM7XX_CLKDIV1, 16, 5, NPCM7XX_CLK_S_UART,
-	NPCM7XX_CLK_S_UART_MUX, 0, 0, NPCM7XX_CLK_UART},
+	NPCM7XX_CLK_S_UART_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_UART},
 	/*20-16 UARTDIV*/
 	{NPCM7XX_CLKDIV1, 11, 5, NPCM7XX_CLK_S_MMC,
-	NPCM7XX_CLK_S_SD_MUX, 0, 0, NPCM7XX_CLK_MMC},
+	NPCM7XX_CLK_S_SD_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_MMC},
 	/*15-11 MMCCKDIV*/
 	{NPCM7XX_CLKDIV1, 6, 5, NPCM7XX_CLK_S_SPI3,
 	NPCM7XX_CLK_S_AHB, 0, 0, NPCM7XX_CLK_SPI3},
 	/*10-6 AHB3CKDIV*/
 	{NPCM7XX_CLKDIV1, 2, 4, NPCM7XX_CLK_S_PCI,
-	NPCM7XX_CLK_S_GFX_MUX, 0, 0, NPCM7XX_CLK_PCI},
+	NPCM7XX_CLK_S_GFX_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_PCI},
 	/*5-2 PCICKDIV*/
 	{NPCM7XX_CLKDIV1, 0, 1, NPCM7XX_CLK_S_AXI,
-	NPCM7XX_CLK_S_CPU_MUX, CLK_DIVIDER_POWER_OF_TWO, CLK_IS_CRITICAL,
+	NPCM7XX_CLK_S_CPU_MUX, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, CLK_IS_CRITICAL,
 	NPCM7XX_CLK_AXI},/*0 CLK2DIV*/
 
 	{NPCM7XX_CLKDIV2, 30, 2, NPCM7XX_CLK_S_APB4,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB4},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB4},
 	/*31-30 APB4CKDIV*/
 	{NPCM7XX_CLKDIV2, 28, 2, NPCM7XX_CLK_S_APB3,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB3},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB3},
 	/*29-28 APB3CKDIV*/
 	{NPCM7XX_CLKDIV2, 26, 2, NPCM7XX_CLK_S_APB2,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB2},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB2},
 	/*27-26 APB2CKDIV*/
 	{NPCM7XX_CLKDIV2, 24, 2, NPCM7XX_CLK_S_APB1,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB1},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB1},
 	/*25-24 APB1CKDIV*/
 	{NPCM7XX_CLKDIV2, 22, 2, NPCM7XX_CLK_S_APB5,
-	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB5},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY | CLK_DIVIDER_POWER_OF_TWO, 0, NPCM7XX_CLK_APB5},
 	/*23-22 APB5CKDIV*/
 	{NPCM7XX_CLKDIV2, 16, 5, NPCM7XX_CLK_S_CLKOUT,
-	NPCM7XX_CLK_S_CLKOUT_MUX, 0, 0, NPCM7XX_CLK_CLKOUT},
+	NPCM7XX_CLK_S_CLKOUT_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_CLKOUT},
 	/*20-16 CLKOUTDIV*/
 	{NPCM7XX_CLKDIV2, 13, 3, NPCM7XX_CLK_S_GFX,
-	NPCM7XX_CLK_S_GFX_MUX, 0, 0, NPCM7XX_CLK_GFX},
+	NPCM7XX_CLK_S_GFX_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_GFX},
 	/*15-13 GFXCKDIV*/
 	{NPCM7XX_CLKDIV2, 8, 5, NPCM7XX_CLK_S_USB_BRIDGE,
-	NPCM7XX_CLK_S_SU_MUX, 0, 0, NPCM7XX_CLK_SU},
+	NPCM7XX_CLK_S_SU_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SU},
 	/*12-8 SUCKDIV*/
 	{NPCM7XX_CLKDIV2, 4, 4, NPCM7XX_CLK_S_USB_HOST,
-	NPCM7XX_CLK_S_SU_MUX, 0, 0, NPCM7XX_CLK_SU48},
+	NPCM7XX_CLK_S_SU_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SU48},
 	/*7-4 SU48CKDIV*/
 	{NPCM7XX_CLKDIV2, 0, 4, NPCM7XX_CLK_S_SDHC,
-	NPCM7XX_CLK_S_SD_MUX, 0, 0, NPCM7XX_CLK_SDHC}
+	NPCM7XX_CLK_S_SD_MUX, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SDHC}
 	,/*3-0 SD1CKDIV*/
 
 	{NPCM7XX_CLKDIV3, 6, 5, NPCM7XX_CLK_S_SPI0,
-	NPCM7XX_CLK_S_AHB, 0, 0, NPCM7XX_CLK_SPI0},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SPI0},
 	/*10-6 SPI0CKDV*/
 	{NPCM7XX_CLKDIV3, 1, 5, NPCM7XX_CLK_S_SPIX,
-	NPCM7XX_CLK_S_AHB, 0, 0, NPCM7XX_CLK_SPIX},
+	NPCM7XX_CLK_S_AHB, CLK_DIVIDER_READ_ONLY, 0, NPCM7XX_CLK_SPIX},
 	/*5-1 SPIXCKDV*/
 
 };

