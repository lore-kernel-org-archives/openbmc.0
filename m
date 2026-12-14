Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6BD606A332
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=PCyiqkfp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFNK1r8Wz3c0n;
	Tue, 15 Dec 2026 09:34:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287664;
	cv=none; b=IYkKUv3Wc05xno8G2TXoNa/xa1axzesMxI30eKsT3z02TNoljLNG80egSO7qZ6RWLDstxPlSBk121fq3rWUfnVW0HRByrlRmjRXigFKtGuZCLnaWJfYjZr/anKZN7jHrI/JBHMxO9wvLgSK538OZx87Xm0wruzTYY1x24bBwaeU2UBy2khsXkybQlWsUVc2xcWxxxsND98b3xU+07RqoEgVKtc9Aumi84uAzT8hkSb4+iO2k0C2cqSucmE+h398Ow2GWQ1rUAvRuMyVoqPI4Zn9Lo4XGOTu7JdICIvp9vj1EeRL+SpzJP9KavZxJeJ8hRSOWOmQ47QqUDqCWCMPpEg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287664; c=relaxed/relaxed;
	bh=xLph2qj5zQYgNjBQSWF51VfV0Cy8AEo2JZnadLUPDAw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=XTT6tLgyUS+OE3Wdmylua15GhkebliSdLYP9WGzV/WjjbKr4HgoPJAg+2HhW7WmcMPsJupPYr09vWMqf2BKZkKVKVja4beNT1VCuys8mykKXdD+4vngtqCbNLEtakYPSSC8hHggaTCydTSbibdNy/nRR4PoH225L1gtwv/hSK+r+ug62WIUFK/ydAqSHf+nCFe/SLs+ty7+zOfyJkTkcguWstNsw10fhC362d9D9OzsM6qBt5H8nOginPNJXYMjrTHDg9k42JWBWpS2gRUAbYZM8Czb/fhjkSXfjXvpgi3jfYV0VDYz5Goid3KzaHfOvb6P3MVPKW+5Jeo6KAGVE2A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=PCyiqkfp; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=PCyiqkfp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFNJ0zDDz2xnv
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:34:24 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNG48YhzlpHMl;
	Mon, 14 Dec 2026 22:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287658; x=1799879659; bh=xLph2
	qj5zQYgNjBQSWF51VfV0Cy8AEo2JZnadLUPDAw=; b=PCyiqkfp34Ga5OFUtpPTZ
	52RKvyJwhbn23CsU45Rb6wX6PScWe4kJylvNAd4def6Az6swRGlHXN7HE3xGu6zr
	mcogk+DKX9pf0PSmYG60qddtbPZRHePzHbDxR96jF1hffWihFYrHha6IahSWfgLz
	MvCDn3GL+612oSrQOGZPjv2L0ylr3fHGcv+B5dxq5wY2DBTpY+R6UYadUjnwwSPD
	/NePS2fCHJa2VP4K+QWSc5eMu50hbAp/VFXveonjyPAdoGLLzVNd3lKH+XzyhScU
	90xPvBgxWg4zVwm73sSrAtNNIvV1L8ziZTfUpx3ufpvYBulG8cKMflQiO2joAriJ
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id NkjdFjeJF-ia; Mon, 14 Dec 2026 22:34:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFN75Tn9zlfvq2;
	Mon, 14 Dec 2026 22:34:15 +0000 (UTC)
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
Subject: [PATCH v2 03/23] hwmon: (npcm750-pwm-fan) Return early in npcm7xx_fan_start_capture()
Date: Mon, 14 Dec 2026 14:33:44 -0800
Message-ID: <f0d2efae5acbab57b58c8764ff81646bee7db56e.1797287344.git.bvanassche@acm.org>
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

Invert the FAN_DISABLE check in npcm7xx_fan_start_capture() to return
early and unindent the function body in preparation for moving the
spinlock acquisition into npcm7xx_fan_polling().

No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 85 ++++++++++++++++-----------------
 1 file changed, 42 insertions(+), 43 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 6e7a38a875fe..bda67520ef36 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -268,58 +268,57 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pw=
m_fan_data *data,
 static inline void npcm7xx_fan_start_capture(struct npcm7xx_pwm_fan_data=
 *data,
 					     u8 fan, u8 cmp)
 {
-	u8 fan_id;
+	u8 fan_id =3D NPCM7XX_FAN_INPUT(fan, cmp);
 	u8 reg_mode;
 	u8 reg_int;
 	unsigned long flags;
=20
-	fan_id =3D NPCM7XX_FAN_INPUT(fan, cmp);
-
 	/* to check whether any fan tach is enable */
-	if (data->fan_dev[fan_id].fan_st_flg !=3D FAN_DISABLE) {
-		/* reset status */
-		spin_lock_irqsave(&data->fan_lock[fan], flags);
+	if (data->fan_dev[fan_id].fan_st_flg =3D=3D FAN_DISABLE)
+		return;
=20
-		data->fan_dev[fan_id].fan_st_flg =3D FAN_INIT;
-		reg_int =3D ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
+	/* reset status */
+	spin_lock_irqsave(&data->fan_lock[fan], flags);
=20
-		/*
-		 * the interrupt enable bits do not need to be cleared before
-		 * it sets, the interrupt enable bits are cleared only on reset.
-		 * the clock unit control register is behaving in the same
-		 * manner that the interrupt enable register behave.
-		 */
-		if (cmp =3D=3D NPCM7XX_FAN_CMPA) {
-			/* enable interrupt */
-			iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TAIEN |
-					    NPCM7XX_FAN_TIEN_TEIEN),
-				 NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
-
-			reg_mode =3D NPCM7XX_FAN_TCKC_CLK1_APB
-				| ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
-							       fan));
-
-			/* start to Capture */
-			iowrite8(reg_mode, NPCM7XX_FAN_REG_TCKC(data->fan_base,
-								fan));
-		} else {
-			/* enable interrupt */
-			iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TBIEN |
-					    NPCM7XX_FAN_TIEN_TFIEN),
-				 NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
-
-			reg_mode =3D
-				NPCM7XX_FAN_TCKC_CLK2_APB
-				| ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
-							       fan));
-
-			/* start to Capture */
-			iowrite8(reg_mode,
-				 NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
-		}
+	data->fan_dev[fan_id].fan_st_flg =3D FAN_INIT;
+	reg_int =3D ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
+
+	/*
+	 * the interrupt enable bits do not need to be cleared before
+	 * it sets, the interrupt enable bits are cleared only on reset.
+	 * the clock unit control register is behaving in the same
+	 * manner that the interrupt enable register behave.
+	 */
+	if (cmp =3D=3D NPCM7XX_FAN_CMPA) {
+		/* enable interrupt */
+		iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TAIEN |
+				    NPCM7XX_FAN_TIEN_TEIEN),
+			 NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
+
+		reg_mode =3D NPCM7XX_FAN_TCKC_CLK1_APB
+			| ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
+						       fan));
=20
-		spin_unlock_irqrestore(&data->fan_lock[fan], flags);
+		/* start to Capture */
+		iowrite8(reg_mode, NPCM7XX_FAN_REG_TCKC(data->fan_base,
+							fan));
+	} else {
+		/* enable interrupt */
+		iowrite8(reg_int | (NPCM7XX_FAN_TIEN_TBIEN |
+				    NPCM7XX_FAN_TIEN_TFIEN),
+			 NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
+
+		reg_mode =3D
+			NPCM7XX_FAN_TCKC_CLK2_APB
+			| ioread8(NPCM7XX_FAN_REG_TCKC(data->fan_base,
+						       fan));
+
+		/* start to Capture */
+		iowrite8(reg_mode,
+			 NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
 	}
+
+	spin_unlock_irqrestore(&data->fan_lock[fan], flags);
 }
=20
 /*

