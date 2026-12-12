Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6817F606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=A0A181tu
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRl83gycz3bTR;
	Sat, 12 Dec 2026 11:14:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034468;
	cv=none; b=e6eDcuD9wTJflGboIktXKMIWeTF6pNycb6GMzuENWkZNFJ2hER/BvUWcVZOco6K15qpbVEjXSC7lBvtFA7EOhLxmu08tV1Wfbk0V5X/d499sXJ7RbJDlXofmrWQLm7aTSgk/0yEiOfGLcNJqwWx83w14MwLNkmDu7HZNBS/FaVV/xWLdFu9UzQmLjBjqpKiZhi1Z8A5U79KVilKsw75CMt9sDN02c9nvwCgKp2lLnRFFT0ZBclJFWdTM8IvLYJECuLQHjc1r99G1Mu1x+XFCUjTTKUvX0DWumuuYnf5QRQuN7DMaX85Csfrjh6v9g1pWSNs0d6j/yk3KiOTsrhMkOA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034468; c=relaxed/relaxed;
	bh=ZtjNdSgVroXlfYjp5Pj3oZME0vX9Tpj5W3Ulh5TzR6o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=XDopwC3V7aCI2g5k7MAJjbBQgyvJ0hNlXIx2qZ6GZHahJbtPdVP2UyHHNqBgrKlImkPQ3t1Cb251ZgoNRlM3M0PIHi+viA1rIxOYQ4DysQsSY2k3pGjOWB2FZ0bDQHr/sIIasICBilncQQJM18o/MCa3jHc+kPU6z5DBLxqveJ6LfCx7R+QFNwRF2jmUlHEy0/QTS3q7a4Mq68ZJQk6K5TcTaoshb5ybQlZhT4YBOoMMY1Rfkp+ImbcPBtmVgFzyGxckCM3Jdtml4D7DYmb6JpI6sMj71/hB8SH++fDADqieiX+6p4r5Ecu5i/mQ2lkGPUJetWCCU/dDJKd6Y8xrLg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=A0A181tu; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=A0A181tu;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRl74K6mz30Tf
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:14:27 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl60x9Fz1XMlXG;
	Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034462; x=1799626463; bh=ZtjNd
	SgVroXlfYjp5Pj3oZME0vX9Tpj5W3Ulh5TzR6o=; b=A0A181tuAZEfrWKwNYo0Q
	QwV9lNlynfilWEwnWnKnl3HIoDp3GXVvADRmI2jflpyJgAnpWDitV4mop0r6uON+
	sXJ11OIiZmX8w/WZIlzT8HvrkewGlEiQ+kaoe8prQ5xZ9TRqWTLxpYm2bJXq0Kt1
	cZlrrCW1FvVDLN032dazBhwZUSRKrXbNwBqi6N7XIivMabHpW7K65D9DMIlaJocw
	F5sIePLPHEvw/EyCQCaqyLv8bq8D3l3TDLHkR0UIWivK6upkM/m0WdqzLnfA8P3i
	XMpRM9Wd20M7EfP1DETAAL/jzb3mhfpMDlkF18ipoqoGTlrpZRgxjP3mTfuceB2i
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id RdV1HhRan7Cn; Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRky52Y9z1XMYJT;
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
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 02/23] hwmon: (npcm750-pwm-fan) Serialize fan_cnt reads in npcm7xx_read_fan
Date: Fri, 11 Dec 2026 16:13:43 -0800
Message-ID: <5f811c41746f37d2ee11a7325bf8590b677039d6.1797034230.git.bvanassche@acm.org>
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

npcm7xx_read_fan() reads data->fan_dev[channel].fan_cnt multiple times
without holding fan_lock. Because npcm7xx_fan_isr() updates or zeroes
fan_cnt under fan_lock[module], a concurrent fan timeout can zero fan_cnt
between the > 0 check and the division in npcm7xx_read_fan(), causing a
division by zero. Similarly, a concurrent update from zero to non-zero
between the <=3D 0 check and return can cause npcm7xx_read_fan() to
return a positive value instead of 0.

Read fan_cnt and fan_pls_per_rev once under fan_lock[module] in
npcm7xx_read_fan() and compute the RPM using a single assignment.

The race was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index c8686bbd10f2..6e7a38a875fe 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 // Copyright (c) 2014-2018 Nuvoton Technology corporation.
=20
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/hwmon.h>
@@ -565,19 +566,21 @@ static int npcm7xx_read_fan(struct device *dev, u32=
 attr, int channel,
 			    long *val)
 {
 	struct npcm7xx_pwm_fan_data *data =3D dev_get_drvdata(dev);
+	u32 module =3D channel / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
+	u8 pls_per_rev;
+	u16 fan_cnt;
=20
 	switch (attr) {
 	case hwmon_fan_input:
-		*val =3D 0;
-		if (data->fan_dev[channel].fan_cnt <=3D 0)
-			return data->fan_dev[channel].fan_cnt;
+		scoped_guard(spinlock_irqsave, &data->fan_lock[module]) {
+			fan_cnt =3D data->fan_dev[channel].fan_cnt;
+			pls_per_rev =3D data->fan_dev[channel].fan_pls_per_rev;
+		}
=20
 		/* Convert the raw reading to RPM */
-		if (data->fan_dev[channel].fan_cnt > 0 &&
-		    data->fan_dev[channel].fan_pls_per_rev > 0)
-			*val =3D ((data->input_clk_freq * 60) /
-				(data->fan_dev[channel].fan_cnt *
-				 data->fan_dev[channel].fan_pls_per_rev));
+		*val =3D fan_cnt && pls_per_rev ?
+			(data->input_clk_freq * 60) / (fan_cnt * pls_per_rev) :
+			0;
 		return 0;
 	default:
 		return -EOPNOTSUPP;

