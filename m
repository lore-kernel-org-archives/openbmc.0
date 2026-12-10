Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D06606A698
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 10:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v+jkum0C
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlT7r6z1kz30V1;
	Thu, 10 Dec 2026 21:14:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796897640;
	cv=none; b=WX3xUCGEpqpWg0QFY5uOoXM+561j365Z7vGJthIVhIqz8yVdxT0aTvUVCboOfCj//2QP7j03BCfYAj9x7NiKvDGNEqhW6hKVotFdwcqcHENmPvd1KZUUgNSnT+wk9r8anhNpXyYgE38yDOBBYNfWGBP0h36ehtT3puhLUCpa8qqb1mR7Ha87gm5nlGkqSaeUnhH8FtwlIz2J5LFW6ynuvwGmr9h5j5cj0MlTECeb9sSe98b3iYwySFrudjXFaHSxRxyllqBj4haUtd6qHtXE60AkJ4/nI4YdZdKbcYogHyG1OWA7fYWOmFVJt5RHw5D6Pj0J3eabzj+SKC+w5MzJ+g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796897640; c=relaxed/relaxed;
	bh=xHsAjIUfdTWmb7fVertERcBFTSCSwZfc7p9XIW7YTog=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=GQ+6EZZ2lrE6jZosYXsYg5eHJ8kJFqs4TOwBrJCKyDoXjn/03zOGoOZH/WY8TiNJ0qlYSYvBe/un5JIPnMXI9cwNI4PeRdIbNqxuSD1Mc8XMLYkMyJwjkKJZB8VQ0tGFmYQACC2Burl3AqZLZ4YRkolag3wNy+2h6xrOgfuliNx95zLSaRB5mmgTov+eoC1DHYXOaZ8Elb/1HT22HCNoYkWpm5rHsU2TlficGCCNaUjHrNtEzAemxX+hl/mybQDeTMCpb6MVw5TJWuyEW/RD+oEfXsnZY9Gcr6UY4HTEAuorkLxai9iNlNvqkrgJ5OdddM97vGaMiuD/KT+Qmpf+DA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com; dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v+jkum0C; dkim-atps=neutral; spf=pass (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org) smtp.mailfrom=bootlin.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v+jkum0C;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=bootlin.com (client-ip=185.171.202.116; helo=smtpout-04.galae.net; envelope-from=miquel.raynal@bootlin.com; receiver=lists.ozlabs.org)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlT7r0Xj7z2yfp
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 21:13:59 +1100 (AEDT)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6AAEBC08CBF;
	Thu, 10 Dec 2026 10:14:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F09B1604ED;
	Thu, 10 Dec 2026 10:13:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DD05D11ED2737;
	Thu, 10 Dec 2026 11:13:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796897634; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xHsAjIUfdTWmb7fVertERcBFTSCSwZfc7p9XIW7YTog=;
	b=v+jkum0CqQOR9Cj0BkR2zjl253syhUEQDY95O7jqANfqGdWbaxoylMSe+0Q2/P6jDVDiKn
	tTDC2D0b8Tw9lsmO66m1bcptSiiYE9H6565ljkFXoDZfDAp7TcoqIErRhA8H2UZqQwWX9n
	iFEyHjq7x7VZuYXAkURwwUi6R0LMaD7vmF1tX37UR+9AcGVlMgpGTdmZgOyKrXuyWmusi3
	7HRawZwy6OyYjfPXJsUJPtt88I28ojvsCwrJcyXt7Rs7bFw5H8FERTHcFUqK+rtMDYVCLa
	7r/Tsd86xkLqWbTfKU0qPnfdtGl55YRapP4aJ5AqujuLw0InQR0fHsGTizVIRQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Thu, 10 Dec 2026 11:13:40 +0100
Subject: [PATCH v4 1/2] arm64: dts: nuvoton: ma35d1: Add LXT crystal and
 clock-names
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
Message-Id: <20261210-perso-ma35d1-upstream-dts-v4-1-67e778368c77@bootlin.com>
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
 Miquel Raynal <miquel.raynal@bootlin.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock controller takes its two crystal oscillator inputs from the
board: HXT and LXT. The LXT crystal is not described at all: add the
fixed clock node for it and reference both inputs from the clock
controller node, with their respective clock-names.

Fixes: b69af0984732 ("arm64: dts: nuvoton: Add initial ma35d1 device tree")
Cc: stable@vger.kernel.org
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
---
 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 6 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 6 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi         | 3 ++-
 3 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
index 78534d613486..3838bdfdab83 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts
@@ -37,6 +37,12 @@ clk_hxt: clock-hxt {
 		clock-frequency = <24000000>;
 		clock-output-names = "clk_hxt";
 	};
+
+	clk_lxt: clock-lxt {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <32768>;
+	};
 };
 
 &clk {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc..ae9360f5449f 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -37,6 +37,12 @@ clk_hxt: clock-hxt {
 		clock-frequency = <24000000>;
 		clock-output-names = "clk_hxt";
 	};
+
+	clk_lxt: clock-lxt {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <32768>;
+	};
 };
 
 &clk {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 9eec44128d28..28607b4535fd 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -92,7 +92,8 @@ clk: clock-controller@40460200 {
 			compatible = "nuvoton,ma35d1-clk";
 			reg = <0x00000000 0x40460200 0x0 0x100>;
 			#clock-cells = <1>;
-			clocks = <&clk_hxt>;
+			clocks = <&clk_hxt>, <&clk_lxt>;
+			clock-names = "hxt", "lxt";
 		};
 
 		pinctrl: pinctrl@40040000 {

-- 
2.56.0


