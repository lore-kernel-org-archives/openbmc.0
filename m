Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DEB606A31D
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=u7dZl/ga
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRlC19gvz3bj7;
	Sat, 12 Dec 2026 11:14:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034470;
	cv=none; b=bw/v7sJ9qVhZMHGe8mlazek4qkX46ilwqXKnbTTY9Vh+vcndIw1paOPs2scYvCQbNlNEVvsK44aXjeq1BRMdqxJ8o5qiA0LjG9M1x/hkhfCjXAJpoMwJPy9k2gES40MQOe2qLZsy6bbthbimFNl6mVCp7IOvdxi+vzv4I++0bW7k1Ut0/O5hEq9Krdxb1TfqTz7B6DDGPUlmGnIxS0O9lvla1+dsE5DSqXrwxfWazRS4CsMyLz2JHtgjHXtlG2jolEuCL6ZJ3t2clpN3eKz9rQYgUKwP0kWrxi0gHDBRqOHJKjqBgK4lIOkE40s6d3wmgkdQq6km/V+lcIzUDGnEZA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034470; c=relaxed/relaxed;
	bh=qN8Z/Hlhr1rtCMw9ll+KVGmENKQAEMWBmZBfr6S5bwY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=UWik70qeoFYnS4wGzEyAG0n/xbCTS4qPkpdL/WYua4vPbKLPTQbiqj/V717fnTBw7AA/5xsgMYJJcSdga7xP68+yQhiGGeVVvXlS86gkkPgGydbq8jc4LyVTwj3Vf244vMMIL34HPBeXSUcf3ModSKZaRFGn3zS6OkrC71g1IWRko4As5iDHM1HsZBHKHTiuv6ugPvfMtU3Fb9f9/y0U8M2EvTIR517jcxgddWWvQTCQs3jo8jogpXIrCgr8XCKz34qHoTMaoijGmKHI3sYBdfw21EcBTOvrvTIbhb8IPTf5531ayyuJX+oqiWAivG8cwRw/UebqlRqQCV8ctZE/sw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=u7dZl/ga; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=u7dZl/ga;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRlB2Y67z3bfG
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:14:30 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl82LKMz1XMlXL;
	Sat, 12 Dec 2026 00:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034463; x=1799626464; bh=qN8Z/
	Hlhr1rtCMw9ll+KVGmENKQAEMWBmZBfr6S5bwY=; b=u7dZl/ga4lyP77KNuKi5I
	06kya5bgPsVG1xhl5kh1/+aGS0by46WsYAUmQuyw8Qrwmwff9UgAcJvspasceFpV
	iESWcR6eHjr0j49h0surMn5G1O/6A5IQIJFXzrHecWtqMfMEQwAvF4BNApPF9hw3
	97aobZr8RW9G0rFXdI/F002Dw8JvhrIeY+51Pq8FRpggv4Tzstd/3sA6C8Grv6wt
	xkxd8uZUmox1GjRkutZs7GiUwdzHe62QLph0hs2f10C8H63+0xCkjlVYIkPreuQ9
	+x8kglI+Lt3ye/8RlEZLj8J3qY2JxdswXlN6cad4Yh+HkuiL4pr9PdMIsIS7QGll
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id eHRQqI7qpQQf; Sat, 12 Dec 2026 00:14:23 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRkz5BvRz1XMfrp;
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
Subject: [PATCH 04/23] hwmon: (npcm750-pwm-fan) Serialize fan polling register and state updates
Date: Fri, 11 Dec 2026 16:13:45 -0800
Message-ID: <fec6a8888b1bfa03a6d04fefe5b0f3a2497c126e.1797034230.git.bvanassche@acm.org>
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

