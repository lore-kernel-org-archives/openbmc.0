Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FB6606A31A
	for <openbmc@archiver.kernel.org>; Sun, 13 Dec 2026 00:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=JlhCOskL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn4Xh667dz2yRM;
	Sun, 13 Dec 2026 11:52:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797123156;
	cv=none; b=STDgkMFN3c1EBal138dH61oTqcvQ9P1qYP15kIAGrKXgALpsqFpXdmM2VVdWtAYvizgKPbtQq+Ad7xcEQTj1+9a5cc51rptXixqhJJrGiRPFOJgJ4QHKN4Gwh6VG/nWqb977UujYfEO0+6zljBYvR4ckqb2Dspvb+YN0Rxdy7ZgGZZaOhbpfvZW20bV+QFm9Y+BDMcgR1DNxDVSakKIfg/mTKJiw7eAeR8Dl3NCfN777qX/jFHBvZpsfYwz5Uf/jFNw1ot932ChCSOadH9iNj1mrMq04wl4sXr/LWODzOBKMVPZfp/c0iRR3XmKLVsQfkMGkoIeMThWL4jhT7ZrfZg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797123156; c=relaxed/relaxed;
	bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=LVZAtWS/Q9TrDRw245WgJwJ1epkyqua6wg4senyebpITSVBdNeVW0d8lKLWyEW3oKNfQdi/ydhbVe4h6e3fLa0bO82VK8rHUN6tmVjDBhDnEkzT+AO7him4SdykSsH7JHZF7O3ld9tVVWF/lywk0tAlAMfzs05MmzjDIZKAg38JWIC/2R8LgmGdf3rXks9krAhPCRui3FkJlMBq+/z202gy3N2Hn87nN9Kx8DTuU9ET/0mQRuQyDc4E6/QyZWUJkciKEmagkpFEEfs7rTKle7cWahp8RawC8K75aV0bFQLgDlslSN6uaJFErSSjOEoWJ8iypfldEjo75Vi9hBLlsuw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=JlhCOskL; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=JlhCOskL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::435; helo=mail-pf1-x435.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com [IPv6:2607:f8b0:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn4Xg3fpsz2xxr
	for <openbmc@lists.ozlabs.org>; Sun, 13 Dec 2026 11:52:34 +1100 (AEDT)
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1309999b3a.1
        for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 16:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123152; x=1797727952; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
        b=JlhCOskLqGFyc/82Q/sgUB4uU05/EkuVjlQFC3d3G7UjWI7LMOyR2BJzjD+StILKS5
         U32JpW0kZFyhXTQPimFKqi0kU/c8fHsMhWw21RrKU4/9aHBuVSYR5lBeoqxHufess6Vt
         PThPJ5/JZZjCHFRo2TcBaYNgbbLLTU9wGY+ZBura2PeRetFIWbEli8yd0DUIZykbvnrw
         6v5aAwO3EVGXKOktft6FZp1WGAnF85QJTZuPJ7H/q9spbX4BJWZOTvCZPEm4MOLIP3wI
         cMQFWc/IAuZ/lfvaBtcSuDAVsBJseCnNUhU0BLMulJm598VuFx/I+n77vUQIRNF/YWfL
         snyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123152; x=1797727952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UtI/s3zyk0WZ3Gjk1udt6bqtCvwbOpPIYK6Glk7R6Js=;
        b=naLs5ueV2S06PsPVf3PDXu+AHQ/JhVknNgmsxK5b2ZzZuo2wljbZ/Me4JHnPmJwcFJ
         /TrDqGti93oNOzgg+eK3HeaMUqRM/OLobncaxvK/6UIoAu6dWm4WY99NLO5uziiEjoeN
         Oe6PSG4RZuOmvh/KoMUS8FgX2pN5o9xwnGMjATQ4Hpq36NnRjrRy8CIhBHVUS7lCKVkb
         NNHMsyNVXwFJIrTNg4JIlM0llRBf8VON3OYkZAtLCDuMuHkTCkBvpfIT4+zDYG8vRXcW
         Nlc1wjWxo+w3rJAT5B6MhzWT5Ke1yFy93SyJVixkBO67IHa2XfgSYokfNVP2DInaRm5U
         8KiQ==
X-Forwarded-Encrypted: i=1; AL+hErHnc1OPhu8HxQ7UI2GrQbIcdMRW/KA6KxBFpqfUCN1dq1XnSPNqcl85Rd6tr60Rwjm5xN0CbvOV@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH0cle3EzD4VlK/XTEXnamR1Fe5xHpalRvd2nI6azXVd2b/PzJa
	DccvCpXX5EHsQbuWegvC7yPjEEGkxur+k2EUmUqauiB5vRd2Zx1bjtQ8qgsej1CB7RQ=
X-Gm-Gg: AZFdTZer/LMMyAHPQhcW0f3WtNOfRDBs71299NgVS09y0qeBc3aIGdVT8RLpJ+lyl3I
	PLVMsJOdTXKpvrr8t8FuPJP0jqadANN+bOG6dz/fsFBMgKKTx6VNe0Rcl4Zi6QF4CHHeREL6b0y
	OHust4NNiCgX5RTYuuqZOMsqpn+woGC1cS0bHbMNg4bxzfTOyoqA6ufMqcBWAqXTcJAPWb4FQGp
	2zy/wKfnikNvYA80x+2xA33sicNsUIV49H7W8r2fpSm62r+R/4tyjueiezBLUSbWZ5pEDLdzSKG
	gQUtgwK6+FFbQy2mOLTB/8k404GCIKCCBUvggDR+hLwqkLGdCPRrcK6T/IgdbzJGgKCVuM6tju4
	Tf265fIX1OS7uNMd6slzPCB8NElG7cHMThW9J3ZkA7s91KnwKkQmx3esY4Fm9M0rwcQJc9X2UQj
	Ij/pOAU16xMgiNZcq85KwGtPPtZmfV4HXczUo9YIAUNKHRF7ymZR94xTyJham8UPrn0x2U/W/Im
	17rEvFiYCEi7zTZcvYueX7OXN3e02At6Op9pVh1ygKm84ADQixlECFZMrfaJhYiJkOU56vcjfGQ
	7MIBGCe70OInAae5FJGOOaZ7HSMfWzGgH/KYnqf0dZHvDfGMc8aBYNcSlr9TJ3vDFqB9vK7+myn
	7B4d/Oq+JHAMNEpJ7g6rkWbDvzl/0WHhffd4=
X-Received: by 2002:a17:90b:5186:b0:3ac:bc3d:6fe8 with SMTP id 98e67ed59e1d1-3b8e9fef551mr1610473a91.34.1797123151987;
        Sat, 12 Dec 2026 16:52:31 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm6396373a91.2.2026.12.12.16.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:52:31 -0800 (PST)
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
Subject: [PATCH RESEND] ARM: dts: nuvoton: npcm7xx: Extend lpc_kcs reg size to cover KCS3IE
Date: Sun, 13 Dec 2026 00:52:30 +0000
Message-ID: <20261213005230.3679794-1-william@wkennington.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
Resending unchanged: the original mail bounced from Gmail recipients
before SPF/DKIM/DMARC records were published for wkennington.com.
Link: https://lore.kernel.org/r/20261208184213.4102611-1-william@wkennington.com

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


