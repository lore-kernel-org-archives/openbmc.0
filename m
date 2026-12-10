Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B6E606A695
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 10:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lLgKddO4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlT7t0bGgz30VT;
	Thu, 10 Dec 2026 21:14:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796897641;
	cv=none; b=bMWQx6HopxZ+ewE0mmzev+/pqJ/Oq61rfHfXsG6LXQvIag5UQqyM2qfRt4R7AJQg9aICIuPm+2twFEHiW1F64/Otrwp3gvLawPYL8mnImQKDbhOL27DHRkr/7VLwvR6gCzJCWIz0HtUS0Xh/B9CD1mnVO+eBNhhQdhCPrGSJJHYqdJS765If/kuAsegTJszkNsq/gm/Ss764j6yHF3/+h5gs8bF6TGllfipt4bLEVxac5FHkNLvVp6Mn7uJauUqOPl0LKGK7VKWOUR9k3w517HlFA3tThGJRgID1XnSM5lgFpH8Zz8U4qKZhkkr1ezRua0zK/O6cYzhYmKVknLgqoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796897641; c=relaxed/relaxed;
	bh=IpkJ26INIkcQc2WsaM1eVfd0DC4GYp4x5ATJYhMGQ0M=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=gQifS/2j8TkYKxNFoCMfOjU3NBxinLfolhmZkYHcsuWV2OMHmBMsZ07lRa9P+eyVzkCGVSCtBb+0SRP9gnGEXMxhKrkWmCzNZPoBpT9ERGyNhC7JNllCDfTyZpMKk3vr0R1DaLRKu8HT9FJySFD+grhGW5pmnPKZXRNsvsl3Y2tLI3UwqnoYxpV0t+sLPIkGR5vfz4RlMho3p6E4QVUDu1mqdvU1sAy5zmF/uesQyKmZ9jHDfzPYiNI69KdP9GiMWYJjUAZAlHs1l+Y9biY15qbh3X3BHKUjj74V9JgaUsIiBojisP6kDu5dPdCPX8iDckTo8Yl8/ZZMDLduSgofKw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lLgKddO4; dkim-atps=neutral; spf=pass (client-ip=185.246.85.4; helo=smtpout-03.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lLgKddO4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.246.85.4; helo=smtpout-03.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlT7s2Q0cz30VM
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 21:14:01 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D39AE4E41950;
	Thu, 10 Dec 2026 10:13:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A8662604ED;
	Thu, 10 Dec 2026 10:13:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F0C8111ED2720;
	Thu, 10 Dec 2026 11:13:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796897637; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IpkJ26INIkcQc2WsaM1eVfd0DC4GYp4x5ATJYhMGQ0M=;
	b=lLgKddO4JCpLPWcCpTOdmRcbPI9Sjdb4wCnvVm55+QZMqbdVUmuGk2HDDKXxHP3vjzcFaS
	Pu84q+UW0MGTU81zxjZL4GexPBo2UoBLDr4etcaKQuQWaWG/FWw77Lovu1jz770HSJYboa
	ZIgrXatBLEAIeOFyWEvA+Ropecqv1K9M9FEwv2MT/ESHHnn4AqxRZ1lND1c9Ds1Nu2dyJ2
	9axjInK9UiYXjroInCNg/gdMK0aSPN9k7G+P4wGS6g+nS23i1LTIFdBnuJtsnJtNDXQ/js
	LibxFPqI4PAhRtm5OhlLLhQaGS4PO1gD1GkKH3kDbSrphAW17REc2nZctZHf3A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 11:13:41 +0100
Subject: [PATCH v4 2/2] arm64: dts: nuvoton: ma35d1: Drop HXT clock output
 name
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock-output-names property is not useful since there is only one
output clock, and the naming of that clock would already be clock-hxt
after the node name if we were not providing that property (so very
similar). Just drop it.

Clean this name so that both HXT and LXT are defined in a similar
fashion (since from a description point of view they are identical).

Another solution could have been to rename it "hxt", which would have
been more aligned with the other clock names. Sashiko complained that
this could break DT compatibility with an -EEXIST error because of
the colliding names.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 1 -
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 1 -
 2 files changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
index 3838bdfdab83..7752e85734ac 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
@@ -35,7 +35,6 @@ clk_hxt: clock-hxt {
 		compatible = "fixed-clock";
 		#clock-cells = <0>;
 		clock-frequency = <24000000>;
-		clock-output-names = "clk_hxt";
 	};
 
 	clk_lxt: clock-lxt {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index ae9360f5449f..5c65f1fe5da9 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -35,7 +35,6 @@ clk_hxt: clock-hxt {
 		compatible = "fixed-clock";
 		#clock-cells = <0>;
 		clock-frequency = <24000000>;
-		clock-output-names = "clk_hxt";
 	};
 
 	clk_lxt: clock-lxt {

-- 
2.56.0


