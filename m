Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4EBA606A6AA
	for <openbmc@archiver.kernel.org>; Tue,  8 Dec 2026 18:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GBWXxL0b
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkSWK2wRVz2ynn;
	Wed, 09 Dec 2026 05:42:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::530"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796755341;
	cv=none; b=mkrtLdmUPYrq8UrrY3gpe63vqNUKaWAW1TeJjjIsH+R0KeUPV1wonGt3kUqt40v2ZvYQVUJ4dfNmxWOLf6eUERacR9LbBThGu4eeuERvXubN6DItF62f1Lqp+vae2O/P11UhttOCM6wWC/JJFMlUMI17Z2Qxa+L9x5dPCtUZQDeJyoYlgJlKK52XAjJzhgdJl102c286IxoVgJeaoImUifbxplAzhSRjz8XI/Xa5jHsSYIknmMW8IKkuGEkan4ZWqfe11/8qZJO671KQWusgnADc+IDw9VLw3aVaOE/3/2lCaZbnHYCRybN2hjrhGkGUVBPyUiOPnTpHPUfLNA+T/g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796755341; c=relaxed/relaxed;
	bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Ea35RwHTNPhx69Jz2Lib9xg6yx5AD6JTg5fveFc+W/1zVeTdR019zmSKcuJMdWuCmD5+TiwH0hZR7DokhDJBu9bclx+orhK92YIgMV3+jdGTM7Z/+/LgU1f+FMJwWUN5yw5teZv9x3BQOIP8i+6xYtlJw2FH7IgPIrY2m2/VsP0z5lGlUMdDINuxTZoDNaeGOw1cJRF5K3gDJajDhQ8Z/NXEpoiMmQCHwPqTIHtuDowcJI+L8IB4+TRXNMaVgDx0jbLyqrfV52kZCRA98kJClKlFQ7tLpGsGsFRL03GUasldhN8jep1IWJDBb/pnAMxNmb2kNV14P/+qDNk2DKODkA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GBWXxL0b; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GBWXxL0b;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x530.google.com (mail-pg1-x530.google.com [IPv6:2607:f8b0:4864:20::530])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkSWG744fz2ySW
	for <openbmc@lists.ozlabs.org>; Wed, 09 Dec 2026 05:42:17 +1100 (AEDT)
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce1304755b3so22350a12.2
        for <openbmc@lists.ozlabs.org>; Tue, 08 Dec 2026 10:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796755335; x=1797360135; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
        b=GBWXxL0bDZ3WpG2YexOsI2ULfHMXZBl5jDbSLirfogYSApTQt9A0fMyKGPf2NRi/i0
         OQ2A7Mcvnq8M6tqhirJfBbtLNq6xkZB7Ey94WMfweHpfYH7TxEZv6HUFpJo+jEBscVb7
         ZEVBcJmg95rSz0FjG8IrGLaLeXEyHO6oFG9IEn3OFxAWxQMubpLC+2lumJKmyUIwKM4u
         DJMoJrtwt23ds50WKUDFEDLQy8j2dJBItDzr5duiCkCSpvvbpieSEiJ/90HLIaaQolS2
         +xJrZKXAZVnBbZoH0izvU6TPvGKtaTCDpP68xE1FMbqkBliKgWKqghslwuwlvmDKF75h
         TeiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755335; x=1797360135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZxnR0lptsbNDKcJNt3L3D7OS4fmsX8poI8y1/knq40Q=;
        b=Au3W5VW1cbr+TLwcDnXP1MT57Skzn3gkymxfBgUM4Mzw/6q6Cn7UU9VILTmEN9d/nU
         T5ZCV7d16n79JIiz5Ejsfi9FsF3miXLiDSzVMnBFeTS32COxH9GqOYNmWQ2i3+SCKWN/
         dprSMp6xYk7r5f0MfDiW6DdF882xCPUCh6Th8neNDO205k3568BghHptsUmy+snlVuQP
         XFSFhBeDH8OUq0Ov/CMHHbIpC3nrS3c8V3w5tRNB4nx4kuLkOKBApQOQ6PCwhj3gjgPc
         5Tpwi8GfcxNt1bCqt9KMjE4lgGd+RNCqyP1W//yJ5t9C8vk5CRouhmY3law/rvnTRO2I
         LosQ==
X-Forwarded-Encrypted: i=1; AL+hErE59nCk4acQf821n30dROp/moHd8Dk6wMBMIXSht/v+KpkesS8f/uZgOKqVUNJJIMUinA7y3PnI@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFs3QGaz5l75i+RSvPTVyTZrkzVUK0BCefV1NModNYRTv61A3lx
	hUQkyCjzrxfXjwoz6SS5a5bwDZKZ2EPTAYRBVY6XMYO6WSSv/jAjTZf18Zkrz4JV6FI=
X-Gm-Gg: AZFdTZdkwdxw0FOq4EosTThehQ6i0AkBzgiI+wtR3URNsdSFBrd60ZnIQNDuhNisjFg
	DQRwwMNLPPDt71Cu1LZ5w6aeS8LX0M5yhKSSA/Ulw1TnukV66XVqJ2s3O3zA400vDnTzQvY/Njr
	zJnLlVSNd+as1dYZOzXbkNKgcnOs8EWFguTEKpu0i/amHN6z47Vh4NtIPGC5eBJGtSAOYVsTolf
	3C96AVMRG8p9hWTrpCk9QhQs16yeIBLRr/zXS/7r+kJoRx/NwpQ1x34C6+1Cfh8+lcwZ+iTqjBg
	pYH4kj7wiiUAUCQopKwmqT4GOwsKu8BZWq849S3ZSvJxyDyvmdJMY6o8WiIQk9sWbCHltihXfAg
	f1hsBIdjyd8120iqOqd9AvLaE6r/mbVHS5dgdVZvC3wmQ58PNv5zBQk0wJymyJNJtgi8ubXojTg
	1oCGPzhANP/wHlw7NxhlWc1KMDM1LjyMBFn5B7tT0Sr+J+8a0daxBxxNF5CJnTuTvzjFkJmWyDk
	kgdyP5mltIFpCS1P8Mg29+q3hJ1iZiYSFzCKZKIO9TEGdawAo5bLNL94Koiyf4driZhfB1GaV1m
	VkadGiQ1zh/LTiZqEI7jNwDx5gcdwDNb7hhsfZboebCbOCss7Djj6UqNwmjsCqlD3pP1SRIoCCe
	m3NwT0Wig8OlZ/g==
X-Received: by 2002:a17:90b:2d06:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3b86f58159cmr430522a91.63.1796755335453;
        Tue, 08 Dec 2026 10:42:15 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm5534624a91.12.2026.12.08.10.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:42:15 -0800 (PST)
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
	Corey Minyard <corey@minyard.net>,
	Joel Stanley <joel@jms.id.au>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	openipmi-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Tue,  8 Dec 2026 18:42:13 +0000
Message-ID: <20261208184213.4102611-1-william@wkennington.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On NPCM7xx, the three KCS channels occupy even 8-bit register offsets
from 0x0c (KCS1ST) through 0x40 (KCS3IE), with each channel spanning
0x12 bytes (0x0c..0x1d, 0x1e..0x2f, 0x30..0x41) right before the BIOS
POST code registers starting at 0x42.

Because lpc_kcs@7000 sets reg-io-width = <1> with a 0x40-byte reg
region, of_syscon_register() computes max_register = 0x3f. Every
regmap access to KCS3IE (0x40) in kcs_bmc_npcm7xx then fails with
-EIO, breaking channel 3 enable and quiesce.

Extend the lpc_kcs reg, ranges, and child kcs1..kcs3 reg sizes from
0x40 to 0x42 so KCS3IE falls within the syscon regmap range without
overlapping the BIOS POST code registers at 0x42.

Fixes: 77c72b33f0b3 ("ARM: dts: nuvoton: Add new device nodes")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
index 83cd10b47..edd212272 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
@@ -293,16 +293,16 @@ apb {
 
 			lpc_kcs: lpc_kcs@7000 {
 				compatible = "nuvoton,npcm750-lpc-kcs", "simple-mfd", "syscon";
-				reg = <0x7000 0x40>;
+				reg = <0x7000 0x42>;
 				reg-io-width = <1>;
 
 				#address-cells = <1>;
 				#size-cells = <1>;
-				ranges = <0x0 0x7000 0x40>;
+				ranges = <0x0 0x7000 0x42>;
 
 				kcs1: kcs1@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <1>;
 					status = "disabled";
@@ -310,7 +310,7 @@ kcs1: kcs1@0 {
 
 				kcs2: kcs2@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <2>;
 					status = "disabled";
@@ -318,7 +318,7 @@ kcs2: kcs2@0 {
 
 				kcs3: kcs3@0 {
 					compatible = "nuvoton,npcm750-kcs-bmc";
-					reg = <0x0 0x40>;
+					reg = <0x0 0x42>;
 					interrupts = <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>;
 					kcs_chan = <3>;
 					status = "disabled";

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog


