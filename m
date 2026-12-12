Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE79606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hZn2t8NS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRlH1h91z3c00;
	Sat, 12 Dec 2026 11:14:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034475;
	cv=none; b=kMnCOf8kebZunTPiGbdg/EtfF+0MhZVRU6/r51EZA9LG3Je5PDBjAbxxCsCOJ7ahDOwnX/kWdl3A4Met4RgO1Fw7uiHRcz7N0FdLB/SFwHNW8F/RF1iUfpy0BCPCm48mLOw3lgA/yoTOHZEPIWYxqDi/CGtCTEN8sLEXdC2/xc4IMOImh2Vh/H/mXSnE36oQiqen0brGh1k5L2gz4jePQ20kvhRES5yz1r4KubAlplv934zj/GalLX8Cf668lWzej+6/YEQDDd3DlFY60nZpCoN4o0o6VV4RzMBiaONacqTlDmtRkyw/5xeGIQsZOuZmj6KUtHeVD13OsqgPSJnXQA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034475; c=relaxed/relaxed;
	bh=5DlBLesN/0b4neCZrwRzVAp3/JdIgXx8NF0SRqfnS6w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=m01E+UYFeT19q/JB+dAAngCzVuy/GeR3O9RGbDfCwbNpO0/ohoM5uF+Y0K6VjofFPPqR9CGefpCZjHOdMCvixK3wmSGGlzEbprp1g+DLaqrFNSVkKolajvZgrKsGn3TNQxcfGuAjuMBOw07QJLJ0/l4lYx9Y1YJtDPgSh8pIMhUhIZx7bGAU2AkiEcO20nThnptKFjwUZt4MH3uKqiva5MBqj16zIS5OhhGQnJQhMHIWRyAn5YxQSwXyjgV67HXo6rUqdZYLCY6zzQKp9xCxDHYp5LSI41OlpbT1vwa2XVIPJuNPd6mpQ9wJh4zdLMpJh6smuNN5N9tNzNinvI8hVw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hZn2t8NS; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hZn2t8NS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRlG40D1z3byT
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:14:34 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlB1VS8z1XMYJN;
	Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034466; x=1799626467; bh=5DlBL
	esN/0b4neCZrwRzVAp3/JdIgXx8NF0SRqfnS6w=; b=hZn2t8NSIQ7e2Fwav+3Yt
	tYj9//DoCNvGVp6LZ3uF0OB1yUPbMhty7agNbTLYllwUr1uOcRarV8HTSCJzO0cG
	VhBU03xIHbAfw9g7TCR1kC7fZgjShEkjzQNLzBMVkt9HwECnC25zh1B4LAwzm+8j
	XmOLOmH55JhHBoQcwNsgX4Ckc8qhXvA1yTQuBQiJzap9HGccplyIrsKP2OQg00V+
	JKR4KyVn8Bpj4jG8gfaderhhfUoYlAYD/WKqTCret6HUhD60Zjm9ECkqQ8+WQPNw
	YaGG5GDcUfBHjaFfNXNQiBu204Rxaf2hGsnmWOHyWFriiscjB+HVjgPi7qkFs9IH
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id RRE2ORcgpPHR; Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl227ztz1XMlX4;
	Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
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
Subject: [PATCH 09/23] hwmon: (npcm750-pwm-fan) Skip cooling device setup when THERMAL_OF is off
Date: Fri, 11 Dec 2026 16:13:50 -0800
Message-ID: <2966a43e0609b8e606ccc71841494d99bedde388.1797034230.git.bvanassche@acm.org>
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

SENSORS_NPCM7XX only implies THERMAL, so kernels can be built with
CONFIG_THERMAL or CONFIG_THERMAL_OF disabled. In that configuration
devm_thermal_of_child_cooling_device_register() returns -ENODEV, which
causes npcm7xx_create_pwm_cooling() to fail npcm7xx_pwm_fan_probe() on
every device tree that specifies cooling-levels and disables all hwmon
PWM and fan tachometer support.

Guard npcm7xx_create_pwm_cooling() with IS_ENABLED(CONFIG_THERMAL_OF) so
the hwmon driver still probes without thermal cooling device support.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 788e3f954f08..d050ac84ff74 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -994,9 +994,11 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (ret)
 		return ret;
=20
-	ret =3D npcm7xx_create_pwm_cooling(dev, child, data, pwm_port);
-	if (ret)
-		return ret;
+	if (IS_ENABLED(CONFIG_THERMAL_OF)) {
+		ret =3D npcm7xx_create_pwm_cooling(dev, child, data, pwm_port);
+		if (ret)
+			return ret;
+	}
=20
 	fan_cnt =3D of_property_count_u8_elems(child, "fan-tach-ch");
 	if (fan_cnt < 1)

