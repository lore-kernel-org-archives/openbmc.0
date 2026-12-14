Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A735A606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=udGg7TIM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFNQ4r68z3c7S;
	Tue, 15 Dec 2026 09:34:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287670;
	cv=none; b=Wv7Vo7TJtiNSpPEjW+vjh4Lh5rlL7y2jT/UI3m+LUWgRXFX/HemRp7QzO47pOCtsYqxRx5itMSspl0lWnLkCqPYWhmoxbEw2d+eO9OnCy0xejs1ha0nAwJk3bWhwFN6/reDCCwrk6nI76TZZ1F1U0RbKfe6ZbR2MzOTfaacWc2+ik2jkHWFI2KNDg8RHg7mxeM72RM09Wo8Rb+NOz61C0wpavAhoVnBCtjxlmjlmGVlm7UTqxRyXf+wcU6L97IA+vYk5l4XB1UAkGUQCICia65nUpCKvsT7ZaE/HLtchasBZJH7Qca71KVw2MDSpg60xT2ttAW4onGCRu1ooLXOhIg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287670; c=relaxed/relaxed;
	bh=TA7sJXTw1+i7XBZinPD91CunuO+2GBDia623wMyd2MU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DHVLYUHOJ191x3Sq6xW1+xxPilBfkylvddY8n9uZ07NnoGnTEHd9YEHZpIq9WHuWjEV5ssy5+SaDTpZFP8K3qeyNKbS3Ja9Ok/yqJwJTZx/hpgXfc6AkcDyanh7LGyp9V++SOy8OvqX+BKUVlNgPFcOSqJTLoZjad8/FeMG6S+ssctwAtOhxrDvAYgA8K7m7vOIqrAI40b8NT7Uzt77p7PQkj6qn0rjOeOhgaIE4bQ5aGO8JXOoorpLff20YfxYWy5Q3hbNqr36bwEvleGV6XzWcaBDruv0mFaD/040hll85qq8q0XawvsXygWDjOb7+xEK8rlo1PGLnRf5nWm0SbA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=udGg7TIM; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=udGg7TIM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFNP6gS6z3c5N
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:34:29 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNK1Q08zlfvpx;
	Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287662; x=1799879663; bh=TA7sJ
	XTw1+i7XBZinPD91CunuO+2GBDia623wMyd2MU=; b=udGg7TIMojUWMS2Gw/Kbb
	itZGVm0EmINn+mx+6P9cLaxTgMLfaHu0UYZqbUIMAe5l72/+VZD0Vg9rno/09kA+
	u12BiH83uTWiK+M1lVyddtE5c5YiMH5uPQUZ6ayaiM/gXCJzOhLvJNYNfg2+/Cc1
	skxAOsp4xllXdVveP16CW4PAa6g+CHEksyCQonqFvt84SYG7VAMc9zbPg0TCLhrd
	4xQ3QUcFoeyP2GsSX/B8qAzCAcwurbmzD1OrTqM1WN6kq0qHQkxaxEOWJw8IJ1go
	ijESEXHvfULumBs05PLoJ5GazhbIkV0L/Id8QZB7JjEpI1e6pmR1PwBhClPFt+OR
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id TuQmVlEziPlU; Mon, 14 Dec 2026 22:34:22 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFND4815zlfftZ;
	Mon, 14 Dec 2026 22:34:20 +0000 (UTC)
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
Subject: [PATCH v2 10/23] hwmon: (npcm750-pwm-fan) Hold fan_lock when enabling fan channels
Date: Mon, 14 Dec 2026 14:33:51 -0800
Message-ID: <56ca066b236b8ba74a39754d8dfdad30998be98b.1797287344.git.bvanassche@acm.org>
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

npcm7xx_pwm_fan_probe() requests the fan interrupts before iterating
over child nodes with npcm7xx_en_pwm_fan(). Protect the fan_st_flg
update in npcm7xx_en_pwm_fan() with fan_lock[module] so all writes to
fan_dev after devm_request_irq() hold the per-module spinlock.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 91b39646948d..de73112f13c2 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1021,9 +1021,12 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	}
=20
 	for (ch =3D 0; ch < fan_cnt; ch++) {
+		u32 module;
 		index =3D fan_ch[ch];
+		module =3D index / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
 		data->fan_present[index] =3D true;
-		data->fan_dev[index].fan_st_flg =3D FAN_INIT;
+		scoped_guard(spinlock_irqsave, &data->fan_lock[module])
+			data->fan_dev[index].fan_st_flg =3D FAN_INIT;
 	}
=20
 	return 0;

