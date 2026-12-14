Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE9D606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0rl5HNP4
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFNR41ZHz3c5N;
	Tue, 15 Dec 2026 09:34:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287671;
	cv=none; b=BSHma6pMIpotujKryLPDS6ocSXY10DSrUiyOZs9rJbwcXUt3znmz+Ccz4+lBsVKSsEomn/h42tCmhIBFl8E6ez7fNKYIrYRFzD+TWLYCbdDcpbKV2Kfwg+jdHtY0G5Olo7iokQNGd5w6ZLT1tozqgfvBXLQ+gxYvN2eMcczwfyzu8PoARueZrULbypvow+FJ9gl3dAYyqK0Wgsf2BCNbzjH0W77EAXTXr0Tnczdc1Dz3/lFoo/F9fFMJYWCoMbrCARCJKuIsRgoY/7PZ33XZ/xs92fqrVp+hjW9yhH66T23V2dpui+vyXDv30Tk4/7o7fmkNCWzQnb/hyPdijVFbuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287671; c=relaxed/relaxed;
	bh=qu0UH7ls+V5O6SVp6/SawWRymXpOomxRMdgSNwthqzA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=lKuXlISVADd1KgcozOZRCIyfMsa3SGtpYKjWVm4ozfOH5jqo9OHH//1UO9oAzI/ck3C8VYqPjJDrB1sV+o3S5stDcKyQjV8pYHECc6twu1jjp/KepGqQ48GKy1f3C+4F6kUJA/u+3PNozAL2V3aAAvHGyAKwgByh/9bvub+DDdgY0eyAoDXgyCT1oIuqnhhm8v8pS8XemtCfMDiO9LdxLVvBe9/J3n1LDXcSOunskI8RFd23ZAqXCrKbAd/ZH232ylfRIT8O+nVIBY/fv95MlEA2gij4pUcUJSiBFi1g1G1SxHX6tLs2DU4Em6NbFvrqk0EXc0p2x60ur0d2GJINUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0rl5HNP4; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0rl5HNP4;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFNQ3m9Fz3c7H
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:34:30 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNK35CQzlfftZ;
	Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287662; x=1799879663; bh=qu0UH
	7ls+V5O6SVp6/SawWRymXpOomxRMdgSNwthqzA=; b=0rl5HNP4s5nBnXnjYpQBQ
	P9OjEuvzbyUYPAL8yDUV9vHzYuqMIFkf1F/TdHl+IRY9ytQjavsH1GqZ2ZjLQuZ4
	T+pwfO7f3MLJ9t5XM4YnXoBIYo9P/yS54IVBCajyl/gwj+hoJgEUyxvHHLttR/kc
	cv0G/lRzKxGIqRxmyUUooxI1V7ItqFfMXBU+m4PKUEkksrVFPV7u2gKiwSeGF6uc
	oETpLzI2DLPgtmTSlRFwTixIUYthD9NMp3TYc1AZqtriEBKbpyN4eZ44Dp8QhEYm
	M72spQXTVOeRZIAFbUMwJ93Alac50gW8EPt1OItvYSA/0P4ZDTwo7gjBE0E7lfNp
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id PH9QFzkX_hKB; Mon, 14 Dec 2026 22:34:22 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNC6MXdzlfvpq;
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
Subject: [PATCH v2 09/23] hwmon: (npcm750-pwm-fan) Skip cooling device setup when THERMAL_OF is off
Date: Mon, 14 Dec 2026 14:33:50 -0800
Message-ID: <381ad5b23b455327657a3ba306236d52349cce47.1797287344.git.bvanassche@acm.org>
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
index fa5daca38d4e..91b39646948d 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -997,9 +997,11 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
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

