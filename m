Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C17606A326
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FDa1xtzM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFNM1wl6z2xnv;
	Tue, 15 Dec 2026 09:34:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287666;
	cv=none; b=kE9BV2OfN+EVycHlnSuT1F5RhUKrk+g9wjJpLQoFJHeHm8QbA7ax/C+RS7RHNzCvQKYVApdyD1R0nqJDvtxY7YDu/qUtqqHHmtMPBshXB3A3bRHXfJhdT++gOZh5NySyEwnDwJRzSSlgi1ZYr0ywILHOwN0tG/KdxlOjnaKLA21d2hMJVlMnKUSGqKg90k/EoBtTbeJ5TEWmBRc5ViCC/B5OCVsL5tyEqWfE50bCGW+NQlzZqnzr3WV5GsDrxpJS68Bzb+0zp5Yev8GMNNpZc28JEBtuqtfTlu+dcrSF8yuvja2oW/tnIX20uEPZ8tXaHudeE3PvK5ge15LHgcA3Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287666; c=relaxed/relaxed;
	bh=FBYxtatQ6TihEJFuEtQ68DurTjDthF4bVjvFwGO6Qx4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=RPiI+f/KL6ggfsw7ItjDXpbGVZNuYMvXW99aV7YEUozysa9SpmRWcGuCxABLG1hVmnrVeORbwzpMJUDoVwpwbVeO1tnaB+FTCoXoA8nm4ZW6Y2//N02ZG8yPLT4p5VGnPr/Ag0kAKN/WWwudPSDvTljbNiygb2yTNP2Uj0TKBiqsxPVQCeh6b305orkYdEtuZqfIdk19xM1Ll9OvgIzqSJ5cFVcMRw5hv3RWzVycnrlUVQXGiOoMXa/VWWpHJrgoJmkBglfu22GXTnbkuO5iA0lH4IbcocM3HuUGJdwMxBit3RCOZMPmGdBifQ9rMcVOYT4v+pWDHRuXGUsGKGVeKQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FDa1xtzM; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=FDa1xtzM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFNL33JKz3c2P
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:34:26 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNJ00wKzlpJ45;
	Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287660; x=1799879661; bh=FBYxt
	atQ6TihEJFuEtQ68DurTjDthF4bVjvFwGO6Qx4=; b=FDa1xtzMJ7N5HHWtiIBUo
	CXwha2wl+X/tdhRsAFJjPYm4Uyfv3APQEPfGznBoHr1pZRHDGuuTwVostyYCEI3E
	OjvTuzy+XU8/efJp3rxsvrS0xpZFVOp2xW1wyhGdis91cEg9CVJ07dIsWNMLu1bI
	GFjBNyenYp0Qc2NKKEi8d21EPLbyvbzVvv0+5FQgj/D/HcPnhhqjI68sLpm1Uqji
	y6fFZhEoADSTwcb9+m/ijUcrRgLrM8sw2nk+yggDtjB0n9c1v5CS+z2+B1z/w8an
	mUt4jMamoF7h1aZElHMtNoUJLZtBXbDiUQpjDy2maTqn05QrV7FwHQT4PUrFDVk8
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id O-_azMi9Lg9t; Mon, 14 Dec 2026 22:34:20 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFN90vq3zlfpMn;
	Mon, 14 Dec 2026 22:34:17 +0000 (UTC)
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
Subject: [PATCH v2 05/23] hwmon: (npcm750-pwm-fan) Set cooling device fields before registration
Date: Mon, 14 Dec 2026 14:33:46 -0800
Message-ID: <a079476999bcfc5485ceeada1d3845c9ace9cd66.1797287344.git.bvanassche@acm.org>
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

npcm7xx_create_pwm_cooling() assigns cdev->data and cdev->pwm_port after
calling devm_thermal_of_child_cooling_device_register(). Because the
thermal core can invoke cooling callbacks such as
npcm7xx_pwm_cz_set_cur_state() immediately upon registration, those
callbacks can dereference a NULL cdev->data pointer.

Initialize cdev->data and cdev->pwm_port before registering the thermal
cooling device.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 3c7c472eb568..a01933018936 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -871,6 +871,9 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	snprintf(cdev->name, THERMAL_NAME_LENGTH, "%pOFn%d", child,
 		 pwm_port);
=20
+	cdev->data =3D data;
+	cdev->pwm_port =3D pwm_port;
+
 	cdev->tcdev =3D devm_thermal_of_child_cooling_device_register(dev, chil=
d,
 								    cdev->name,
 								    cdev,
@@ -878,9 +881,6 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
=20
-	cdev->data =3D data;
-	cdev->pwm_port =3D pwm_port;
-
 	data->cdev[pwm_port] =3D cdev;
=20
 	return 0;

