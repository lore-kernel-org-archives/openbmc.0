Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757B6606A31F
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=2vSUFqKY
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFTm1NzRz3c1C;
	Tue, 15 Dec 2026 09:39:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287947;
	cv=none; b=Juj/9wLvuheKMipUOntiWGJdfMAGuwoAKcPJWyX2h1C4yyEoMjadMg1d9CdKDgtCT0MQJvTvjde5YSBkNg4tKQAl6do6ss5jZ8EHTUvZWbdSrsok6gDS9Z3ivORKOEn9It+C7LJZRTdSmh0viQgJzZ7gOWt8H1Y8z2ftGLbr/Pdj2WR4lz/MHGU9KfjW+Tr0AGSslq/tpdorNqKeRFPwQ3Mk73mkzNgZ6pexYZI67ZxSwFmbt82Fgb7GKHSfUth/Sd2U1I8nJvpNJrULSP4VQFTOODUZNQj9QJAU0FZq01WgKWKBKJghhNIAx8byWZ9ty52zC59fKnyk9k1bkcoQ6g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287947; c=relaxed/relaxed;
	bh=QxqZhhza3Fb7FjqZ77ClbV8xpWkrfDX1plAufpKg3zg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=cCtpFXsIXv8PcXx7CSykNfBjoZ2If93lmC+MbcmNXYDpuLb2kMF7uum0o14l63jDJL30PrBFW+fvpY1J/A+6mdj/kBIts/M5UEarPuBMgrpzVM1OPlQOUJbNvKrn/3ylzv4AgORoXc8NRLFLhuSYKBMyX3YpucsVrP2tf/wDKYSLuYWGJskzGYaNhgt1OSBfB25Voj19fx9H02iXE3Wxr+QsMzXethuOWT1TnBJ990K6LOV/x4yQhge0O19ocrEzu4Cs4MuWnVapWPJDBFDAImfJW7TlI/r0tmr0Hr3076dTjRCvn9Jld7hM7OceQLXCp/gtfrLrG/e8i3jUi4xvtg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=2vSUFqKY; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=2vSUFqKY;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFTl1K67z3bfY
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:39:06 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNP2Xwfzlfl5y;
	Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287666; x=1799879667; bh=QxqZh
	hza3Fb7FjqZ77ClbV8xpWkrfDX1plAufpKg3zg=; b=2vSUFqKY/qkExCF1Hkg7y
	PaBYJ5acUpcxDV4K6m7CRkn/WugvCWMqkDPWPnagt7R66cpO0vJ8/lYfcmfP5rLj
	2IrbUqUeJ2gDKmP3lJC/ISWDe9ml0KzzxvwNqADk9gJu7GhqXT7cnVZBI4n1MPRI
	IutsdBk7b80nnobCV3e6d/GVUWOA/weWNvsxgnAF0Fe8GkZpMWbbEXy+3usM8C48
	dxMHUnlDlx504d/M4Dm6RPMFqR/wRGX4WNezOfA8iYs0mO/Um5/OuKDiL0AqO/1C
	tlt+foo0sXWag+4WhxcyAkDiOMhbFeSBk5qg0wd/iNsnpbUniA4xiDtfBgUD9qe4
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id hGOeWtdbQVEA; Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNL0Z1czlfl5h;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH v2 18/23] hwmon: (npcm750-pwm-fan) Use dev_err_probe() for clock lookup failures
Date: Mon, 14 Dec 2026 14:33:59 -0800
Message-ID: <954747892f4d1fee7e6b92c407a54a7f3b33bba5.1797287344.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <cover.1797287344.git.bvanassche@acm.org>
References: <cover.1797287344.git.bvanassche@acm.org>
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
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace dev_err() and PTR_ERR() returns on devm_clk_get() failures in
npcm7xx_pwm_fan_probe() with dev_err_probe() so deferred probe attempts
are handled quietly and consistently.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 923e64246834..0626642d6226 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1042,10 +1042,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_d=
evice *pdev)
 		return PTR_ERR(data->pwm_base);
=20
 	data->pwm_clk =3D devm_clk_get(dev, "pwm");
-	if (IS_ERR(data->pwm_clk)) {
-		dev_err(dev, "couldn't get pwm clock\n");
-		return PTR_ERR(data->pwm_clk);
-	}
+	if (IS_ERR(data->pwm_clk))
+		return dev_err_probe(dev, PTR_ERR(data->pwm_clk),
+				     "couldn't get pwm clock\n");
=20
 	res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "fan");
 	if (!res) {
@@ -1059,10 +1058,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_d=
evice *pdev)
 		return PTR_ERR(data->fan_base);
=20
 	data->fan_clk =3D devm_clk_get(dev, "fan");
-	if (IS_ERR(data->fan_clk)) {
-		dev_err(dev, "couldn't get fan clock\n");
-		return PTR_ERR(data->fan_clk);
-	}
+	if (IS_ERR(data->fan_clk))
+		return dev_err_probe(dev, PTR_ERR(data->fan_clk),
+				     "couldn't get fan clock\n");
=20
 	output_freq =3D npcm7xx_pwm_init(data);
 	npcm7xx_fan_init(data);

