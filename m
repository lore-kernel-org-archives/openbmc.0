Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4AB606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OPnI942p
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFNP1zkgz3c2P;
	Tue, 15 Dec 2026 09:34:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287668;
	cv=none; b=Yt8Be54K+czCS28tr313zCeMbjGtCPLi7GxvqTTGGEZLJE11ccrSf+gttP3RLd9i9kPZwOogbdcI9EIBkdsPKKY36xtZIbyywcqnBEWIoE4HxXG+xqJ5jo7LoEo9NIiA8qSqNSXh1X3MtCB2OxFEP9fP2RM5ZJ2syitgKdn/DAz/ydYZoOt5MvSZhv7Qd+tSayTxfd92+HXP+1OcucIonVXf0q0mHdnY2edng4CWL9vfb7MidAs1tAK+3dCVNX22CCzyKe83aMbqhG/v9v2nqsmSlto/+67cC3jZ/SD0M1fOuU1WzVsb24AFwYQqavzyVcfbFKA48IYT9E7SPAQbHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287668; c=relaxed/relaxed;
	bh=gOpMUjIqzYxJliCg/QjzeppMwThRvBq6LwRC4qmxFSw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=QVFSL2jnhvdmddRHxde81GfcJ96kvwnaQXpuA9Y4g5ZhjoU7HEJ2earNUh3nt/PUbRmOArDFb/aY7Y1OnQpmyEiFkRjpnMhgsdIINdEzbJOTGgrIMcGUoc5SK7tN1oX2wm6CDfb9f/bWAtGyf4jnnPd60j1SNV0GbulKkgED5G6qFhr136IPcEKY7fz7Rbh2Q67M0z9zFB6JwK90j95lH8P73HQuqJvnqxRr4AMaeIhvFnc9PAjthne3nPoZFyh0zewBRRkw4nFGY2MDwjjtCpyt7J3hEc7Fd1jEDGAAfMF5PIaIQEf6F83Ru2THimSDqWuJmRxSK7FjXWA1dypN4A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OPnI942p; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=OPnI942p;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFNN3Wfnz3c5N
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:34:28 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNJ6gqBzlpJ4d;
	Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287661; x=1799879662; bh=gOpMU
	jIqzYxJliCg/QjzeppMwThRvBq6LwRC4qmxFSw=; b=OPnI942pfQJPyoH7ujL93
	9wF7Hhr+KJh6YRbmZVQeMW2snAWe7ojfWKDVmKGQ6NEx4wXntY77e12Xr/Ul0jDM
	XgEMuqnWLlW1Q2CZhshnjYXErUY7B7l0ApM+egcoz5QyLJka+Y9hhIaz80usooRp
	1Whnwe25+J5rW77/ix5f18NprEHiH0o5DUluBJIikynKAAiJM6ozJuQeqIcEMSTa
	4DyzujheKJfUDy6SSJnRRixPm4nDyWZOdiMDLzj6ilpah/MWSqyCROG6GAEbiHca
	tLWUUw/eWrdWMBlyVFcwWhhb+JcxHhV+i2LmaAqLKD27WLK6M/RsTl51vqozSrBm
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3ETJ0aetjv79; Mon, 14 Dec 2026 22:34:21 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNC1XRtzlfcsN;
	Mon, 14 Dec 2026 22:34:19 +0000 (UTC)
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
Subject: [PATCH v2 08/23] hwmon: (npcm750-pwm-fan) Validate fan-tach-ch indices and loop counter
Date: Mon, 14 Dec 2026 14:33:49 -0800
Message-ID: <e84cde6197d126314447cd7270a23904ab97c140.1797287344.git.bvanassche@acm.org>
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

npcm7xx_en_pwm_fan() indexes data->fan_present[] and data->fan_dev[]
using entries from the "fan-tach-ch" device tree property without
bounds checking, and iterates over fan_cnt using a u8 loop counter
that wraps at 256.

Validate every fan-tach-ch entry against NPCM7XX_FAN_MAX_CHN_NUM
before updating driver state, and widen ch to int.

The bugs were found by code inspection and have not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index cafc6a58ebdf..fa5daca38d4e 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -981,8 +981,8 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 {
 	u8 *fan_ch;
 	u32 pwm_port;
-	int ret, fan_cnt;
-	u8 index, ch;
+	int ret, fan_cnt, ch;
+	u8 index;
=20
 	ret =3D of_property_read_u32(child, "reg", &pwm_port);
 	if (ret)
@@ -1013,6 +1013,11 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (ret)
 		return ret;
=20
+	for (ch =3D 0; ch < fan_cnt; ch++) {
+		if (fan_ch[ch] >=3D NPCM7XX_FAN_MAX_CHN_NUM)
+			return -EINVAL;
+	}
+
 	for (ch =3D 0; ch < fan_cnt; ch++) {
 		index =3D fan_ch[ch];
 		data->fan_present[index] =3D true;

