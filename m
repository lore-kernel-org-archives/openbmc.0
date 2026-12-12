Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2694F606A680
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:15:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=b/4LI5wC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRlB2rKxz3bfV;
	Sat, 12 Dec 2026 11:14:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034470;
	cv=none; b=AYSmbi7eYEDcErD9NWQHuoq3I4JMvcwJRN1HeG+x9/yPRTEDQcc6LblazJJe4E7p6EhRtVHOhvSaoaNmcUW9xeSWjiTbDaPDfrSlg0NG4p9mwDwgWpI9T0fQnh/QRlsrGXwqLpIgsi9M4K1w83qKgfheL+r+BhtGqKnzCdGm8PeAKIKobWE2Eepfezc3iPR/4DjbNA/CyrSV4aImzLFNEB/YlwI7mT7YJPPguI0lwKr6xBfXrwbKaIHovN980GbW4r0SzZcOHJ7YKEZdOe0jTgCGcIkRD28YyDBHD9wHJXK/c+L31sQ6tIieBYhFMQuAZdZZho2CjCajUQINnhchLA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034470; c=relaxed/relaxed;
	bh=xLph2qj5zQYgNjBQSWF51VfV0Cy8AEo2JZnadLUPDAw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=cbRwtspmgPbPx39gjFXAFuqS5OUpAuBROLLrs/tJ1BODfc3pJWFIIV9pGwpo7xAUNorx4NSrSfZLk37mH5wCeirWEJHwjHUBFJ6q1If0isCYFnGnaz1hLs9pMrljcU2WHwJqlFLRu9F1ULeZoFz2bYdh2CsQK2OdS3pkfcb4dfCjkWGMDJBSI7VwzWrfx9Zz5xoO18JEusfAqGqGAc/OvSjQ0t3/MpT6gjmrehPpsAsnTVNa3FlOBIooIzYFS0yCQTlNIGStj6zGvvjD8tTHmKrDpApQpXcu2VrkC0QhLjcZSYSDH+gCylp4Hgq1XGDxQwsanEg+jG0qvp7t17GYBA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=b/4LI5wC; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=b/4LI5wC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRl956rzz3bQm
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:14:29 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl71sFdz1XMfrq;
	Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034462; x=1799626463; bh=xLph2
	qj5zQYgNjBQSWF51VfV0Cy8AEo2JZnadLUPDAw=; b=b/4LI5wC9MQ+QOAHCeOm7
	vvAXiwvvHo8pzD2+8RGVNbLglFcqHN9gkHWDtxDhA2Br50fSxS/Tui9cqCZ+2tGv
	QAiamzpwCYtlTuzhD33eHeNfplUBnXELVEkGDKZaUJeyzw/6Sv4excxbFFXTIILP
	A0n1Z790F6CkyU/TXDjiqcvEFGgeNirXoLvmS1+kQ6XsPWXxsSSFaSBL4E6aRqKg
	nBqAYVXleaoMAYKHPFIGdpwCv4xOlrt0onJeUVkFqr+DF1OSwR/6hpuyCfBUZv5m
	So5ctrDi8C1YlyzW9zV08fkBTqr8lfjK4QBcpKKDeI4ZuAL0q5fnmJtE/zRjghgD
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id vj4wgvczfKoE; Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRkz1bNwz1XMYJY;
	Sat, 12 Dec 2026 00:14:19 +0000 (UTC)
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
Subject: [PATCH 03/23] hwmon: (npcm750-pwm-fan) Return early in npcm7xx_fan_start_capture()
Date: Fri, 11 Dec 2026 16:13:44 -0800
Message-ID: <c9d474cf658c885fe289854a7c36ede2eb56654a.1797034230.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
References: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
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

