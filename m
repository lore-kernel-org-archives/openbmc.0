Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B2D606A31A
	for <openbmc@archiver.kernel.org>; Tue, 22 Dec 2026 02:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=zlK3bqB3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtff74zJjz3br5;
	Tue, 22 Dec 2026 13:46:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::536"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797907599;
	cv=none; b=LMZqiC48N7r3vCl38cuRVxnlWtHNO1nEWA3iYkBiOgSFYS81j6J5B8r96hgQ03cA0vECivgsSOvRAGjR2zqynnNnrx5DQFJF/2vLco0pOhRAvDa/25ArnmYLcdfHpKy4V+68/k7QUWUYpJrGI7CZ2SDt9Ih+SiQjj1kq7iCaMCaS8VX6grJ4DD+7AXABx22Toh1vziJKk6Rez/2uNU4p1+Gf0PjKFTfk+l3XiDAivW7mNc6oTje1qXYvm+Rw6EfKwGdetwg9Yb2IexZU5g4AzsiqOAR06AcxkQfGkN46ufh6fOh5i+fZ33jHbJqkzjrmefvXn6Dx25HxVE8723xS5w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797907599; c=relaxed/relaxed;
	bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=PffE/aew3FDppQYwmFIM7uvOH+JUzP9kk/WmaK95/C63fQ7gYIeazYjIKN7fSz/V13kWfsxwz+2Jd+zygzuxaB6vfjXVlbBwrNpUZV8X+ovHNWuxZshQQI4t1H4Fg+3sy/ueudQ+Gfn4OXpzc/ws5pvXAwOzc5l15JcrBHNXB8c0sU355oU3xKutlrdhxvKwnJq0oj4Y8eSSxrU2kXWxxHiSHgCPw6SlOr4fGXlDXDSNXxJXBlNWFfiEPET8SRXOX5gpXdrZ95kvH4f3C/XVGCagP668Uc/DiT7ypU+7LdaF1Tq/duS/U9p3SUuGnigVR36xaWiXlaYZNLqV+KCXDQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=zlK3bqB3; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::536; helo=mail-pg1-x536.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=zlK3bqB3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::536; helo=mail-pg1-x536.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x536.google.com (mail-pg1-x536.google.com [IPv6:2607:f8b0:4864:20::536])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtff5641Nz3bZs
	for <openbmc@lists.ozlabs.org>; Tue, 22 Dec 2026 13:46:37 +1100 (AEDT)
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so238962a12.1
        for <openbmc@lists.ozlabs.org>; Mon, 21 Dec 2026 18:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797907595; x=1798512395; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
        b=zlK3bqB3P2YRS32+Sua7rSe8f8Y2sIkAGKTb/I1SHyl3Hayi/sVzLvkONsYvF0pUlJ
         B70+GUJhOxg1MZ0Dq6hcIWJ9/gK5kN163gEUeUjSuYQIiDfCKeqtlzkM6DKz/cdcdQQt
         2HzMddw60GWTNmbRtucNcp3GVJawInaoMbFXwyDlomDsMA4c2ZL2ixEch6XjCQ5783hP
         PWFCUDGrygTGRPmFIMgnmySvXlUS+9i/UMcCjdx1Gw3QAlehncSoSNEUl+bi5sEXUGit
         yIpAemJSuf+Sm9uPIT5bT1SIpvDkZuCbzO2zUSpUFibO4jf61t8qXJsWnttlemVeeAiD
         w68A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907595; x=1798512395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RE+PfoEivF9yfX4LeCD7Gw3MyEyImiHgaCcA68bzNss=;
        b=adjAAIU9PSEBXeTdPhaKvi+/mtQnPciWjw96YV9Y7A4r1pzufMCy0G3gQbxg3K/24V
         ojjN1Zd20WeYWvEv7gp5i/TD7qXyDO/xedjCAcYLvmuJeBfSCcfM1tlLZKiSYvz3bds2
         us4QXcSQrOuUofMJoCBfvwF55hHeXDDAgq5lWL6IFUQYUdbtdHf42mDsrLVb+quLfABt
         3kcU5DlIYN1DLuDt1RyjG4g+XFsurjhWvwNLwze8TX6jAEmdAk8lAmlXuuuwC92yqZAj
         EN+DvOFm7NU9s2OBXinR0m+gxgt1/Ezr2fVP2qUskRSHPEpx+ldC9kYubtPgnqlCnFAQ
         E+UA==
X-Forwarded-Encrypted: i=1; AL+hErFRfUI2ne/cPtygz4djLAYqrCCwEl/NpgNaAQkf0TeecGLB4+QWOslqo3davNJUWx8JKMROkP32@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHcJE90F7L47UFQWYmoTOssODhOYvk5utSkML2n+rSPp+DmhrP2
	pYlfoV7vpgvjuGoa/AqC3SFh9U4PDQ2VLppJscif7jOZ0PuYtMll8sdLlb+9l1h15e8=
X-Gm-Gg: AZFdTZegVbGW7Xz/fhZGnj+qHx9LSGwPoEwaNREsqPRZVOxNwNhm8WXuGODCzoI9TQU
	KVbwxzyVyLioA2RZU69MavDIi7QvvbU6hqAanrtVXH0HyigokEz6H4BhHq7dEC4j8nq0eC5AfKL
	Q/CarSjX5mv0mqpBuRlbxF2MYk55clDLCSA3JNaU+WoMlmV2xG7pXfEUjY48Oi/GbOYXULZN46b
	YTgHrjR2D/iaDbz1Jle7Cq4mvjS6hoqfXigfKKAJOoF18nfpVcLI7PfN6Y+vaYrnUjCMQ/4ex2z
	n/QmaiP6ntJg1BXZcutWgi3oxp9o/GE4G1Bs0DEP8kKKNj3V0xou2vhR+56vkU6TSn82UYw10Gk
	En9GsH6d+SPhVoaLpCfmkBL/ZfTCoVazdmksbaq57a9ZqqHCNohAWNfAqi3SCQ2pZ8rFVqKzrjA
	oFTLbwL3OmpVgW9nkYEDKIMLUf7D921pq4DHw56kPqJy73qVcrM4giZOodJMIhlVM5qKc+Onggz
	no7rs4l5xk7sKd0uCzHKb8+SqQWKgwK+xJqs3i2Enj4xyQ3V+Y9oMxHJOPOFkPAtyvNgUBE1x7J
	6oH7pgP+kGsMx63VkU62fhJqr89UHCCS/k231s02THEUkFwx7lPlMsvCfiSugf5s8HILVO8M7nM
	HqrizwPG4Db3e8T/3Qnnpim5zesbSConxJVU=
X-Received: by 2002:a05:6372:4590:b0:41c:d3a2:4d9f with SMTP id adf61e73a8af0-430dd12c578mr702583637.32.1797907595263;
        Mon, 21 Dec 2026 18:46:35 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm7238965a12.23.2026.12.21.18.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:46:34 -0800 (PST)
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
Subject: [PATCH] arm64: dts: nuvoton: npcm8xx: Add stmmaceth resets to GMAC nodes
Date: Tue, 22 Dec 2026 02:46:34 +0000
Message-ID: <20261222024634.2155203-1-william@wkennington.com>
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

Wire the IPSRST1/IPSRST2 GMAC reset controls into the NPCM8xx gmac1,
gmac2, and gmac3 nodes (IPSRST2 bit 25, IPSRST1 bit 6, and IPSRST1
bit 21) so the stmmac driver resets each MAC on probe instead of
relying on the bootloader to leave the controller initialized.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi b/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
index 4d1f8b9..da4796e 100644
--- a/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/nuvoton-common-npcm8xx.dtsi
@@ -65,6 +65,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x24 25>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg2_pins
 					&rg2mdio_pins>;
@@ -79,6 +81,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x20 6>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&r1_pins
 					&r1err_pins
@@ -94,6 +98,8 @@
 			interrupt-names = "macirq";
 			clocks	= <&clk NPCM8XX_CLK_AHB>;
 			clock-names = "stmmaceth";
+			resets = <&rstc 0x20 21>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&r2_pins
 					&r2err_pins
-- 
2.98.0.rc2.307.g244b56dba8-goog


