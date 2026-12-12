Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4D3606A31D
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cjMm3OBR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRl61s8tz30W9;
	Sat, 12 Dec 2026 11:14:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034465;
	cv=none; b=JY/2aEXVwQd6EOnLmAISwNO1nVt11eAhZPzae3IlvGZCDbm/6dJ2tZPLNHaPVXf5zwPilPVChMSInF8AAvZtHQFSDMuhHzHZpp1CiRJKp3yzqvHsb7S7xVRWav0bFLC5tJ6m4JnSoFqewdKBBjsVcdpdbJK6AinQbKqtEZlcpgHiHzhGLD78qA2eGIaI0Ar33NUwBECzSvvT2MbO5Z1fhshMbrGJibddKyGltVB9JmocfqQwjWXAcF7RJdw0kQDiCKsRNpFqNDUUigx4KuybGvj3uWif+HY9pP86douUykrrlbhrjI3X1+SjVpFmqK3UnxUuNKFCZpnM1kZNBBDgCw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034465; c=relaxed/relaxed;
	bh=hi2XPLmUBWZdaBsg3lmYj0zfVKny0ivIBvX3pwwYuF4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=SfXvkC68UO/c2CVcsYNea5WpoUwGRpqFK8DctAu2gGvwm74G4Axf5zMbP3UHXN0ToBPYZX4TkwnKUA2sJswt5UGLGGZjpoAEdKhRK/JBh35GAqqtDvzgBi3sZ1poXX4klTfrlKaJHNKKzOe7orpJX11ZDk0UjAQv+oYEL8ZVSgnoRVCWQE/eN9QKZ7SlNNOb9JUmQSxQzbF6B/t4JW9BkxMDX/j9MziIF4ld/UOlaX2lJdwgjgY0qwtbBTujPTqwqCJKVAPNJuCnEF9I4yCBVm3IhAEgi+diRVOsfYwK5lxa+hx2/XVlracDK7I1msJvnCLkwzqJiT1NNhuru0qIag==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cjMm3OBR; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cjMm3OBR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRl503hSz2y89
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:14:24 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl22P5gz1XMlX5;
	Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034458; x=1799626459; bh=hi2XP
	LmUBWZdaBsg3lmYj0zfVKny0ivIBvX3pwwYuF4=; b=cjMm3OBR+xp0YA/n/2Ol9
	WiUEdAYNgtCrnK7pfLba+0/DBsh4rw3R86KLscPiXJjKz7mTPcByjJbYyQvgD4Pt
	qVYmlXhMVkpu4ue17eQ78lefKlW3TiZLwgzvJ4BE2ZFdmGBLma7rgzecfNzJpBNc
	47S2RgWVXi5L0C+j5v3inL74Cmj00v3W81Lw9OjRT9Ph3SaDUEEsDANgVaLJ0AlK
	VTRKFXCVTmBHqR3ZUOitpeEPw1DyxU8HAlZCteEmh+sASneGH+dXHdnOhzN6mYTW
	xtcZtcQqI4qkBzLMACM3zhmXbKdD/N9Lynbs0Qc/b5BI5uSSQr2AB03BB7ackBeo
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 7d0TCA_l_rPW; Sat, 12 Dec 2026 00:14:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRky17lJz1XMYJN;
	Sat, 12 Dec 2026 00:14:18 +0000 (UTC)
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
	Bart Van Assche <bvanassche@acm.org>,
	stable@vger.kernel.org
Subject: [PATCH 01/23] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Fri, 11 Dec 2026 16:13:42 -0800
Message-ID: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <cover.1797033821.git.bvanassche@acm.org>
References: <cover.1797033821.git.bvanassche@acm.org>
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

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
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

