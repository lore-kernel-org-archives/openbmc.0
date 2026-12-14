Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D69606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=MhgNleNn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFTr2yRQz3c88;
	Tue, 15 Dec 2026 09:39:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287951;
	cv=none; b=UZhiCHt4CKhTirW82zXrXRWIXS3ZfHCz+g4n+XZOkIfu65fzSApQZOqhVIeHnJFbvv/RTkYFg39EBdh8JCLdNsxPuU0sOKhh+LQeRKlo5begIzDyBf40pALR0hXmE5YCW01gyjDwYQjQyAcFYk3UMHvcZbO9B6rR2Lo8vWid2duQ2zNjaByCoHsXM6l9LT+AKixt7AGcQ0j+lfD/6mfbw98TyEKeP7fl2TZiqE1AcrBYZPEfOdmQG1CY73AalTaMyx1hYTyMEPe1KRgc3p5X1TB3Ud6cVclRmEYFzuUreEospdq15lz8ZQviQPHcy8U6pL4mZSgTepCBSojaWB7v8A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287951; c=relaxed/relaxed;
	bh=anRQuYX/pahV+KyYJsgCB5fgn2rGdaU/voNt+E/6Wbs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QmtI+Hb3dclv+1ICylsqer3+Tw6wSV0HSj7vhGUm7erOUoi/Oban/StJN+zuil/4JjEzW/uY7JNo3nzUXccyGMLieR2/VIVTaVMt3j4X3dhF690cTBLEYMk60NRYM8hBSPqgmnwZHbWKqrp2TBjKBoHXOBzkAq5g89LeaugvYsMRKlhHryZ0syazIXjLQ0BugUEK19o6xBDTMu0Yb/DC0MoJNifx5Mx9C9IzjPHhLmsLDEyyeHQLKs4hEgn8ksFZG4u87B9U816sI06VB2la0RLw7QxcbGDEslONiLbH7kjha2eaQeddNJN5HWlud6/6SAFy+8ZRgKh1NK7F3zT2rA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=MhgNleNn; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=MhgNleNn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFTq31sMz3c52
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:39:11 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNL4rqvzlfl5n;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287664; x=1799879665; bh=anRQu
	YX/pahV+KyYJsgCB5fgn2rGdaU/voNt+E/6Wbs=; b=MhgNleNnVeQIkNSuE5ANu
	K+ghxayILAL8MJr8iGrdWJbVNVwi9MwYWyYdJ1RNHVkewDbrO4fDZqPhtB5RdFE+
	Inb6wt5w8XxOvngqjlHx5c4u9OcPExyYs0z+jEpvkB+/5Uyd3FDv6RLw+mUUrUTE
	0Se7vNN9goQcDP8QedIYHo+e54bic7//n1unY2IYnpLeiwrshvLLozveOYPC/OKo
	nZrHFcFpX1CBS1/heOKU/QDe7uTsIUIFDcXrJPh0dImOpVuirs15B3Re5n2TQO4X
	aBcyPA+e5///WqH/PhedotxE8jfSYBRyV87kJJzcC9IdnAgdDaK69no6P6KNgveZ
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3F-PguvjQ1qu; Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNH2M4VzljKMY;
	Mon, 14 Dec 2026 22:34:23 +0000 (UTC)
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
Subject: [PATCH v2 14/23] hwmon: (npcm750-pwm-fan) Free temporary fan_ch buffer on return
Date: Mon, 14 Dec 2026 14:33:55 -0800
Message-ID: <e4b59c101055dc7382d2d696ccdf88d9f41402e1.1797287344.git.bvanassche@acm.org>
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

fan_ch in npcm7xx_en_pwm_fan() is only used while reading and validating
the fan-tach-ch device tree property during probe. Allocate it with
kcalloc() and __free(kfree) instead of devm_kcalloc() so the temporary
buffer is not kept for the lifetime of the device.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index c06b40a3ab9f..c705b2870b9e 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -975,7 +975,6 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 			      struct device_node *child,
 			      struct npcm7xx_pwm_fan_data *data)
 {
-	u8 *fan_ch;
 	u32 pwm_port;
 	int ret, fan_cnt, ch;
 	u8 index;
@@ -1003,7 +1002,7 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (fan_cnt < 1)
 		return -EINVAL;
=20
-	fan_ch =3D devm_kcalloc(dev, fan_cnt, sizeof(*fan_ch), GFP_KERNEL);
+	u8 *fan_ch __free(kfree) =3D kcalloc(fan_cnt, sizeof(*fan_ch), GFP_KERN=
EL);
 	if (!fan_ch)
 		return -ENOMEM;
=20

