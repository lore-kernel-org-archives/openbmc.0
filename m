Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E0B606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 02:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LZ93gzT+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtff742XKz3bpH;
	Tue, 22 Dec 2026 13:46:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797907598;
	cv=none; b=l+gttNDT/6J9Hwl5mPjbf0P8xp0wvRp2I/ZLA8+Ct2Y9938m9jSYxdqgWjVG+R770F0zh/7YEw1lGmp9BSQyk+LjtEA198pgHBH7Wb0pl4kUtFM+FyMzzHf+wXixsQfE7x71jp+Uci31CYkN2nKNJwG1OqpQwb1gqwXcCq2qbtUftNQ5sUfWRp2qNl0V7ikDUJUasLKJrdFF+wjqtEF11FeoG6tUBNTFwiArpu9v7YTfMGusIB1od5PKojvq0yH+OJ3BACmaoBGyab2NrXundLSsaQsPPYHpCP40eU6WenqTDC8/+DGkI4qGXmiGVT1/ITV0JbN6JVitr3JPIcrTug==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797907598; c=relaxed/relaxed;
	bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=nO+YjLwp7+/KinMMqoD0mJTKydYOA5yKaZVYavsy9AM3gyjLuIjz9VptWL5emIjBkClJVJyABzZVe7V6QAlHI9Cz+unGB7eVjTO+DRWS4iZj18oIxW5RfsaaMJiBwKNeLBOstlAmUV4I3qLPR7q5J2zzJyNZkjgszzELPR0brHaNmyeHBtPKz/FEiYnd7M9meTIvHgJdL0hZZncEVUEMV/zQ+HVgqPlingVDN8+a4YeMgLTNwNDyKh9BpIdTV/XWsmoeobqYB3qFHZSlKGG8exEz2fGObC7QJ4u/wBHSwkbkx+al4oqL7GbIauw4hMlwGZy7Vo84OzabAnmEbFoYpg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LZ93gzT+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=LZ93gzT+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::433; helo=mail-pf1-x433.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com [IPv6:2607:f8b0:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtff54gv9z30hg
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 13:46:36 +1100 (AEDT)
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8f156ce1844so191817b3a.1
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 18:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797907594; x=1798512394; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
        b=LZ93gzT+OTDaOdYntkWHKBw/j05eZFNeb+PO457TH7lISfBg6y0M8qTgc4T1xAVLjV
         oLpOfyBNYcHDaGt6LrpndnlwDB29SztVM3DKPowOk+EYYNIPXFkGNsddNMLmD2KiB0hG
         6JSvCDgvusSo/SE6X5tAk1VuG22nOlkImVUsdsP3F49QU1BFzF/RIAolb3pjEhUmxiWy
         Y9jzE2r9YAYRVJN4vMVT+EU5AmOIbqdQzr8lxUZK6G9ukbLfW4dOCN5U4Ws6YDA/wZTn
         22Fo9e3lSY/tk8gVvNd+mJstyrcPFmq3PkE/7arbe6fFAD/Nohqa/7GJ1auzFDXcMXrP
         ya3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907594; x=1798512394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
        b=dG/APIJCB2CykfIjyddVSg7EOuSrVkA7D/7PaZ7zyqiSwHWnpl3773ihUvjWcC5FAh
         jJd4CdKEDf9ageD5v4zbsSefiVJ9trVqRkJCQhzGQR2N9Ly9nQYwtLd2K8+4ZEuLSh82
         CEZ82VX6+z9Zkgq32w0lhBrV2MyvTtLzKfPa8D4OFYdhmj3o4LyXj7No8+hqJiSekk8Z
         tL/rhzvdeiKil60zrfjIiqBNUv7OqtNOxzh6hoR+GFjxa38YmRVpZ/qlqdS8B5zfXSD7
         PB3NdkyAPZXX7uQhNNEfH0uuq6xVOOyLyhMcrjnRvmaFxr4KJ5PWMCZBkma07o016WQM
         wLLg==
X-Forwarded-Encrypted: i=1; AL+hErGo2s0ijosHGKkE7hgTKhtmF7afm08NB1li+7i64WUMbayhfMBwFwKcFDC8RXb6dCUCO6yoqsxH@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEsdyAe2BoMsxbPjdaHx20aEPpDoT7nrC6uaWkRjvndL2uO8+7O
	XwYGa1km0LWsoSj8/W1tOWgJy/Bg84j+bGM1FPYEp1Ptg9dWkaQXp44Xoxgi4s4TsfA=
X-Gm-Gg: AZFdTZfZEXq89w9cx40ugA3sNOovEIGVDnk2C2v/0Tc/ocdMW4isLbOtdLiqGeGU5Nh
	7ue9G78GKGZBlKEf7GYiZpS+aQEBEBHf9yBd4NDzGBxQEtHQ7T3wKKlyf+b4pbnpurE8axvsKhf
	vUGSKEo2bNbVGYQOlHeZeQ726R4oO/MJPinMqNgqPdHxbOOm2uia/23OmWxOOBsNr4xoeJ3FwGc
	5Ua2S5CWApVql+fBxwORmO2Wum501EAkPoEL1PVhIm967XwQKK4R9OWG8ZpjXwKvAeNDtbJ9JTE
	9FIba0fKUFE+i1mgleeKBUMjs9TIwfl7cszG60wHcXnDm8ylNRCl9NAiw0z7zZ/Q8KeN3cgnk2w
	3Zh+rvGljxj72gPa0+ZGz7NaCSETcyRNWuaDpNfNtDKFgjl6JdvgNUYlng4opvCxlMZwrPvaVp7
	k3s4H5FMii3Mr2kclwf0kbvg/Vte7ZaMVdz2fcOqvSmp1ljFjMrxSlefNIOvyQlVg+i8st5hzbD
	XFT91SmFjf7egm9iLw4eVkp5SvrajCCxj5gVBnym1UZ4dgZGQzMwPfgQ/8PrL3IYx/ZH/7ElHMC
	ebGPoH5Bl3u5CZbYZnHenzcmKkCZddOg0UwDvcaUaWpynKLmAGJn1TSkos3UIN4Its+PYX0U1NY
	nt/XoY8z6VzvaeQhamPaS8N4h8fTQOKdQ/8o=
X-Received: by 2002:a05:6a00:3011:b0:8f2:39f0:5d77 with SMTP id d2e1a72fcca58-8f274e21ca0mr486210b3a.53.1797907594355;
        Mon, 21 Dec 2026 18:46:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm6810895b3a.29.2026.12.21.18.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:46:33 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ARM: dts: nuvoton: npcm7xx: Add stmmaceth resets to GMAC nodes
Date: Tue, 22 Dec 2026 02:46:32 +0000
Message-ID: <20261222024632.2155150-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wire the IPSRST2 GMAC reset controls into the NPCM7xx gmac0 and gmac1
nodes so the stmmac driver resets each MAC on probe instead of relying
on the bootloader to leave the controller initialized.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 2 ++
 arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi        | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
index e9765fd..af15079 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
@@ -143,6 +143,8 @@
 			ethernet = <0>;
 			clocks = <&clk_rg1refck>, <&clk NPCM7XX_CLK_AHB>;
 			clock-names = "stmmaceth", "clk_gmac";
+			resets = <&rstc NPCM7XX_RESET_IPSRST2 NPCM7XX_RESET_GMAC1>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg1_pins
 					&rg1mdio_pins>;
diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
index 65fe3a1..59a7333 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
@@ -53,6 +53,8 @@
 			ethernet = <1>;
 			clocks = <&clk_rg2refck>, <&clk NPCM7XX_CLK_AHB>;
 			clock-names = "stmmaceth", "clk_gmac";
+			resets = <&rstc NPCM7XX_RESET_IPSRST2 NPCM7XX_RESET_GMAC2>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg2_pins
 					&rg2mdio_pins>;
-- 
2.98.0.rc2.307.g244b56dba8-goog


