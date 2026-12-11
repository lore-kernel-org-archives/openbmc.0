Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F76606A325
	for <openbmc@archiver.kernel.org>; Fri, 11 Dec 2026 03:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yDmMMLAe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlwVS1x1vz2yYY;
	Fri, 11 Dec 2026 14:46:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796959272;
	cv=none; b=B+Xk6BgfuI2PG5mMfGxcRU5dPSzJHV4QhQAikazd27hxTueIW0jZ3r24GODzRuQhGxBy7742ISXDp7R9LWGxmFNBWfXU6kDRFkWM0Qu/NpUwHwBhz/7UUTlSh/a9ijaVs6XFwpxOV9AoQr29LoP3sGEWLnZvhYlfgdXbbQSm1yO/GXCwei/MdPzBRQQx5C/txnCgFfE8nDPk1afv5Ssy8XIW5/2rUy/BNlkmHgK3ZdN+MtIYjvzyh5cG/Oyf145OSHBrODsjc0C3QpeybVVbwmVzr+ovZF0ovOTb/cok3wXgyMh7ymK9hi3z6y0+SFZfM21F0K2u/9Njr+0uE+Owwg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796959272; c=relaxed/relaxed;
	bh=dSwvO0xtIKBcT10EUPa3aUujtNZVGtYJGRq552GUoMQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=U7SSUHvkF+oL5aGkwJYXg3U7e+C0t9bfLaMWhvhzvaVl/jb1/P7gXApsXN7CgEwo3NkJaAjW4cGB0Jgz1j1RZ5SKXApqYUYYrOOyiRJXfDbJ1yx87aqqjDrwPLv0kAE77l/wenRKd897NEhW8KtkZNmpml/bSu5YUdPgkkLX+oTfcmuzBqHZSrAVSXHadL34nM2NLPNS/oqdzUufWLOpPlvFoXcrhtLbu5AWLcWoMJT5xVSE6a3Vb4EkWQ6cWRHA6PH39AIrRbyM1KqUFHZ1XExmKXW6YT/h2Hm+3Hj3Co5YEsu+ozpZnGbNHGI7HivBBmmOOY2nkgUpQCp+K+PPQA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yDmMMLAe; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yDmMMLAe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
X-Greylist: delayed 189 seconds by postgrey-1.37 at boromir; Fri, 11 Dec 2026 14:21:11 AEDT
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlvx34mBCz2ySk
	for <openbmc@lists.ozlabs.org>; Fri, 11 Dec 2026 14:21:11 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jlvsL6l4Nz1XMfrb;
	Fri, 11 Dec 2026 03:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1796959075; x=1799551076; bh=dSwvO0xtIKBcT10EUPa3aUujtNZVGtYJGRq
	552GUoMQ=; b=yDmMMLAefbrUL1n3+K0ZuobyaBZ11FBKm/V3PdHE45T149Xz0z2
	79hm7kZFnQSlb7IsB+RKYgQWnMlKwcRk4wPcYptQRt1mHTqHxkgnLnIac8BrH0nN
	Z5laPZadZCTtQAkqfaEeX8yTn0PiNb9i4YWlc+X1egUAtaCGSafWpYRCBTVrQPOL
	IZFCPe0euN+nsbzmnbJusinw4ELrZmEyPuTrLn97EvNPWQFLSfnFn9lkXmgEpNki
	d1xE8IrI7I8npYcYruQAPWIY/eCVFvssb7spjWn17S5xiVGlcKDWggCbeYFpP5Rc
	5angxXbJ5KuGwCcZEltamqgfODfMwTC27zg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id IkCWEecUS4sm; Fri, 11 Dec 2026 03:17:55 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jlvsG4cJlz1XMfrZ;
	Fri, 11 Dec 2026 03:17:54 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	linux-hwmon@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>,
	stable@vger.kernel.org,
	Bart Van Assche <bvanassche@google.com>
Subject: [PATCH] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Thu, 10 Dec 2026 19:17:44 -0800
Message-ID: <20261211031744.1496331-1-bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
module loop, and passes that pointer to devm_request_irq(). Because
request_irq() stores the `devname` pointer directly in `irqaction->name`
without copying the string, every loop iteration overwrites the buffer
and returning from npcm7xx_pwm_fan_probe() leaves all eight
`irqaction->name` pointers dangling on reused stack memory.

Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
dereferences those dangling stack pointers and exposes corrupted stack
bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.

Remove the stack buffer and allocate a persistent per-IRQ string with
devm_kasprintf() inside the loop, returning -ENOMEM on allocation
failure. Because devres releases resources in reverse registration
order, devm_request_irq() frees each IRQ before devres frees the
corresponding devm_kasprintf() string on probe failure or device detach.

Developed and verified using Jetski (KUnit KASAN/PROVE_LOCKING tests
on x86_64 QEMU, plus arm64, arm, and x86_64 builds with W=3D1,
KCFLAGS=3D-W, sparse, smatch, and arm64 checkstack).

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Cc: stable@vger.kernel.org
Change-Id: I5f234f7ffe0ec9cf924ef1d691f0fcafee4c0edf
Signed-off-by: Bart Van Assche <bvanassche@google.com>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index f41fe7587f81..c8686bbd10f2 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -937,7 +937,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_devi=
ce *pdev)
 	struct npcm7xx_pwm_fan_data *data;
 	struct resource *res;
 	struct device *hwmon;
-	char name[20];
 	u32 output_freq;
 	int ret;
 	u32 i;
@@ -998,13 +997,18 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 	}
=20
 	for (i =3D 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
+		const char *name;
+
 		spin_lock_init(&data->fan_lock[i]);
=20
 		data->fan_irq[i] =3D platform_get_irq(pdev, i);
 		if (data->fan_irq[i] < 0)
 			return data->fan_irq[i];
=20
-		sprintf(name, "NPCM7XX-FAN-MD%d", i);
+		name =3D devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
+		if (!name)
+			return -ENOMEM;
+
 		ret =3D devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
 				       0, name, (void *)data);
 		if (ret)

