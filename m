Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D828606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NeY3j0uE
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFNL46n9z3c2h;
	Tue, 15 Dec 2026 09:34:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287666;
	cv=none; b=LeyZ9it29n1cMrtfd+ncUhhb8fsWlbzZmMtQAoxOdgEQyvojjheLz+vckt6Ql5fa1aqo2X3PCgFXC0IQW2u29Q9NlSkOoe4JHL5gm+TelUodGYhP15PsnYEhbcUTlEGb4YuLOHKUsw3L1gvlvwXW9AVi1TJIk9Kv80F6A9IZs0xvXJCToeCKNap0XI4lAVsM0yb91JIvb9JrgwqCAIp3eJIyHRK8MA0Isi84IJjvq4b+2a8E5/H4YkkZVTSeW1QSdybB8teuw4zISRB6QPR5D6wGd6LOND6gVDUZ3LxDWVzhy7XdHyKspqFDJeghbYVZ9D/HMbaajPuv131iL8fDLg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287666; c=relaxed/relaxed;
	bh=qN8Z/Hlhr1rtCMw9ll+KVGmENKQAEMWBmZBfr6S5bwY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dsYX4a0Fa8xDFBgVr9AafbKqcMaTpDlJi64DNK6jtnHc/7TqLerW8HwjH1kKNyO1hNpcztkgEJJnOIzjJW4gMdXTYHjo18zw9/whZayCc3g23IqQhlZwJR4I6L2UaNc69K+5ynACM1jG3i7q7FwOGZ/uHd+pkCFy3C9IvGE1mS3G05HqlU/fnVX/Dv7lqBsrMewlDtILDr82h5vULM21uAsWUc5iR0gjzRbJcJQEeozM5BGXKoujgjjytC4uRm0LIz76M3uDtOUS3v/QiqBZmaRNN4lhtPjVKIZQjyBUF97bhV4BSUOIIqUSQ8NyYUSDA1lyyJbVGyjqNNP8+LEKrw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NeY3j0uE; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=NeY3j0uE;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFNK62yVz2xnv
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:34:25 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNH3Mt8zlpHxJ;
	Mon, 14 Dec 2026 22:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287659; x=1799879660; bh=qN8Z/
	Hlhr1rtCMw9ll+KVGmENKQAEMWBmZBfr6S5bwY=; b=NeY3j0uEJ3mA+O77E9Qgd
	qtwxcqIjpMk2Ozf31UVIbuKXg5oX8IBoG8S9jYUskAkLcyCil+MbRdbLmOjWig8z
	Unf6RK3s+SHS9VC5UGqWgc/FBLWZSpdkTwpF7KIe/dfROdsWZFkPDGZhGHE/a+hv
	zY59yp2ncMvrqB5pgRcsrpuHkcVshp70hVIDfKvBcVA5MDVGYifbGoPaPFjMKTLN
	Pyv7Sn9X37fXhLBJ+6KeGBr2cpySPKwqti9DmwDKhmtUVUcY76vH6lmDzw3f8q+x
	LkiBPcHpILsaCWH90dLYcuLuhoMM49/QH5AcHPEqu627gsZbSxMpYRZUl9M/xEXR
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id DoeNB46E4SCM; Mon, 14 Dec 2026 22:34:19 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFN83CNbzlfvqS;
	Mon, 14 Dec 2026 22:34:16 +0000 (UTC)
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
Subject: [PATCH v2 04/23] hwmon: (npcm750-pwm-fan) Serialize fan polling register and state updates
Date: Mon, 14 Dec 2026 14:33:45 -0800
Message-ID: <231e2fbe45e5972bf75254a70bbe97b0fea583eb.1797287344.git.bvanassche@acm.org>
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

npcm7xx_fan_polling() clears TICLR and resets TCNT1 and TCNT2 without
holding fan_lock[i], and npcm7xx_fan_start_capture() checks
fan_st_flg =3D=3D FAN_DISABLE before acquiring fan_lock[fan]. A concurren=
t
npcm7xx_fan_isr() execution on another CPU can therefore race with
npcm7xx_fan_polling(), losing pending interrupt flags or racing on
TCNTx and fan_st_flg updates.

Acquire fan_lock[i] via scoped_guard(spinlock_irqsave, ...) around the
per-module register clears and npcm7xx_fan_start_capture() calls in
npcm7xx_fan_polling() instead of locking inside
npcm7xx_fan_start_capture(), and annotate npcm7xx_fan_start_capture()
with __must_hold(&data->fan_lock[fan]).

The race was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 38 +++++++++++++++++----------------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index bda67520ef36..3c7c472eb568 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -267,19 +267,17 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pw=
m_fan_data *data,
=20
 static inline void npcm7xx_fan_start_capture(struct npcm7xx_pwm_fan_data=
 *data,
 					     u8 fan, u8 cmp)
+	__must_hold(&data->fan_lock[fan])
 {
 	u8 fan_id =3D NPCM7XX_FAN_INPUT(fan, cmp);
 	u8 reg_mode;
 	u8 reg_int;
-	unsigned long flags;
=20
 	/* to check whether any fan tach is enable */
 	if (data->fan_dev[fan_id].fan_st_flg =3D=3D FAN_DISABLE)
 		return;
=20
 	/* reset status */
-	spin_lock_irqsave(&data->fan_lock[fan], flags);
-
 	data->fan_dev[fan_id].fan_st_flg =3D FAN_INIT;
 	reg_int =3D ioread8(NPCM7XX_FAN_REG_TIEN(data->fan_base, fan));
=20
@@ -317,8 +315,6 @@ static inline void npcm7xx_fan_start_capture(struct n=
pcm7xx_pwm_fan_data *data,
 		iowrite8(reg_mode,
 			 NPCM7XX_FAN_REG_TCKC(data->fan_base, fan));
 	}
-
-	spin_unlock_irqrestore(&data->fan_lock[fan], flags);
 }
=20
 /*
@@ -338,19 +334,25 @@ static void npcm7xx_fan_polling(struct timer_list *=
t)
 	 */
 	for (i =3D data->fan_select; i < NPCM7XX_FAN_MAX_MODULE;
 	      i =3D i + 4) {
-		/* clear the flag and reset the counter (TCNT) */
-		iowrite8(NPCM7XX_FAN_TICLR_CLEAR_ALL,
-			 NPCM7XX_FAN_REG_TICLR(data->fan_base, i));
-
-		if (data->fan_present[i * 2]) {
-			iowrite16(NPCM7XX_FAN_TCNT,
-				  NPCM7XX_FAN_REG_TCNT1(data->fan_base, i));
-			npcm7xx_fan_start_capture(data, i, NPCM7XX_FAN_CMPA);
-		}
-		if (data->fan_present[(i * 2) + 1]) {
-			iowrite16(NPCM7XX_FAN_TCNT,
-				  NPCM7XX_FAN_REG_TCNT2(data->fan_base, i));
-			npcm7xx_fan_start_capture(data, i, NPCM7XX_FAN_CMPB);
+		scoped_guard(spinlock_irqsave, &data->fan_lock[i]) {
+			/* clear the flag and reset the counter (TCNT) */
+			iowrite8(NPCM7XX_FAN_TICLR_CLEAR_ALL,
+				 NPCM7XX_FAN_REG_TICLR(data->fan_base, i));
+
+			if (data->fan_present[i * 2]) {
+				iowrite16(NPCM7XX_FAN_TCNT,
+					  NPCM7XX_FAN_REG_TCNT1(data->fan_base,
+								i));
+				npcm7xx_fan_start_capture(data, i,
+							  NPCM7XX_FAN_CMPA);
+			}
+			if (data->fan_present[(i * 2) + 1]) {
+				iowrite16(NPCM7XX_FAN_TCNT,
+					  NPCM7XX_FAN_REG_TCNT2(data->fan_base,
+								i));
+				npcm7xx_fan_start_capture(data, i,
+							  NPCM7XX_FAN_CMPB);
+			}
 		}
 	}
=20

