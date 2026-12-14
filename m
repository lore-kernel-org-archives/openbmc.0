Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3925F606A31F
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=rAcJAJGC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFTr6K0jz3c8W;
	Tue, 15 Dec 2026 09:39:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287952;
	cv=none; b=fq7oY/i5t862z7sfxiunwsGYQfzc/XEpM6Br81ndr6C1/ROffB852oqOT+XMx3LHSZZ4/U2CF+ToQwN8hCgy3tXFmP0RzADyz6AL6T5iCDICsJpbUlwzJbLg7D2BPaNYKz67mvJSzfZXcHJsfW3ln//mazJaKx9aRPf3+QShIm1wzqCmshSV8kjIcHFf+TH3dHsN8SnJKDZthKxs82XX+TNCpqpU81qDwtDfDMLg4D6BUbzP2NytZ7CTVKimO4Pe8wxLRlDUuEQ8S1p77cWaEn8XUrad9lFuPUbWQ2A60c9Y4yFE+IWY/mePlJA1F2WiTWPJDyl7odM2qOVoXJtKDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287952; c=relaxed/relaxed;
	bh=7MolpEVsCdaF1p0WPNI7SXZENd19bSNzEFSB3JQ5sQM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=mvsWGfXDmB8NnjDOjww6BbMlqLxMTNCsiR7o82xcKuEO7UQMd20HzlB/hNYaBaxMo7FVfdpSPk67yyoLaFFpVXKqMbojKzpZA58JMMq44+ma2dnV4CAY7g6yIMinTMtwpZyFf1lyASXMtYVmzxVv8JonM8Wfkgh0CVseg+fw2ETPsL3p8n3AOkjmaQrp8SavAkMrz8qV87w6G3Fh0p7zNV+3cfApQfPdadhIYi/G+baQ5X2OFvZRD+q6sSbZEh2EiJwi+QCS1Uc6LkK9/sRDaRNxSK8W37EkDPg9cemzCfz0sHatMqK87ADAH3kd7ptgrc/VZqJLrOMgZ3I/XL1cTg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=rAcJAJGC; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=rAcJAJGC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFTq5td3z3c7d
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:39:11 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNM6mlGzlfvps;
	Mon, 14 Dec 2026 22:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287664; x=1799879665; bh=7Molp
	EVsCdaF1p0WPNI7SXZENd19bSNzEFSB3JQ5sQM=; b=rAcJAJGC87b9Fjd5eAp8d
	6nrt8F2M0jqxM1053q+3PAEXl3F6gks0bfgoPTjMAMmMohbeW054keyfMdsVGNcg
	0rUAQE8QAn6zV9K4fw5nd76AcvWbR3wAz3A8MQPqwN7WVfyR5lkblE26JswsscLd
	S02WOImajaPIWMKJ+De9GeG+NhcYVQ7U0P5SG4OTJChV8UU9GyIFBYwKyz4NXJsi
	rFvUKC1A/g576tC6IGwOlBY/e0xzyDDn4s2GzBdZqmkksyx9zRgOxoHSYHClGOZl
	kyCkUnFLzp0peCUaEtIvxHtu8K56kqdkt7B5juIcRy4VngRbs6XmrFV/kWxWUZGJ
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id nH5JeCIOyfmf; Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNG4ZmNzlfvq2;
	Mon, 14 Dec 2026 22:34:22 +0000 (UTC)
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
Subject: [PATCH v2 13/23] hwmon: (npcm750-pwm-fan) Pass fan_module pointer as IRQ dev_id
Date: Mon, 14 Dec 2026 14:33:54 -0800
Message-ID: <5e35ebea24b32e882da6ef225c1549e27fd8ca4d.1797287344.git.bvanassche@acm.org>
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

npcm7xx_fan_isr() computes the fan module index as irq - data->fan_irq[0]=
,
which assumes Linux virtual IRQs returned by platform_get_irq() are
assigned sequentially starting at data->fan_irq[0]. If virtual IRQs are
non-contiguous or lower than data->fan_irq[0], the interrupt handler
indexes out of bounds or locks and services the wrong fan module.

Store the parent npcm7xx_pwm_fan_data pointer and module index in struct
npcm7xx_fan_module, initialize both before devm_request_irq(), pass
&data->fan_module[i] as dev_id, and drop fan_irq[] from struct
npcm7xx_pwm_fan_data.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index ad4b8786ac6a..c06b40a3ab9f 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -182,8 +182,10 @@ struct npcm7xx_fan_dev {
 };
=20
 struct npcm7xx_fan_module {
+	struct npcm7xx_pwm_fan_data *data;
 	/* serializes @dev and fan tach register updates */
 	spinlock_t lock;
+	u8 module;
 	struct npcm7xx_fan_dev dev[NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE];
 };
=20
@@ -206,7 +208,6 @@ struct npcm7xx_pwm_fan_data {
 	/* serializes CMR/CR updates from hwmon and the cooling devices */
 	struct mutex pwm_lock[NPCM7XX_PWM_MAX_MODULES];
 	struct npcm7xx_fan_module fan_module[NPCM7XX_FAN_MAX_MODULE];
-	int fan_irq[NPCM7XX_FAN_MAX_MODULE];
 	bool pwm_present[NPCM7XX_PWM_MAX_CHN_NUM];
 	bool fan_present[NPCM7XX_FAN_MAX_CHN_NUM];
 	u32 input_clk_freq;
@@ -491,11 +492,11 @@ static inline void npcm7xx_check_cmp(struct npcm7xx=
_pwm_fan_data *data,
=20
 static irqreturn_t npcm7xx_fan_isr(int irq, void *dev_id)
 {
-	struct npcm7xx_pwm_fan_data *data =3D dev_id;
-	int module;
+	struct npcm7xx_fan_module *fan_mod =3D dev_id;
+	struct npcm7xx_pwm_fan_data *data =3D fan_mod->data;
+	u8 module =3D fan_mod->module;
 	u8 flag;
=20
-	module =3D irq - data->fan_irq[0];
 	guard(spinlock_irqsave)(&data->fan_module[module].lock);
=20
 	flag =3D ioread8(NPCM7XX_FAN_REG_TICTRL(data->fan_base, module));
@@ -1097,19 +1098,22 @@ static int npcm7xx_pwm_fan_probe(struct platform_=
device *pdev)
=20
 	for (i =3D 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
 		const char *name;
+		int irq;
=20
 		spin_lock_init(&data->fan_module[i].lock);
=20
-		data->fan_irq[i] =3D platform_get_irq(pdev, i);
-		if (data->fan_irq[i] < 0)
-			return data->fan_irq[i];
+		irq =3D platform_get_irq(pdev, i);
+		if (irq < 0)
+			return irq;
=20
 		name =3D devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
 		if (!name)
 			return -ENOMEM;
=20
-		ret =3D devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
-				       0, name, (void *)data);
+		data->fan_module[i].data =3D data;
+		data->fan_module[i].module =3D i;
+		ret =3D devm_request_irq(dev, irq, npcm7xx_fan_isr, 0, name,
+				       &data->fan_module[i]);
 		if (ret)
 			return ret;
 	}

