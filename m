Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95642606A327
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=P3B9993V
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRrj67pyz3c2t;
	Sat, 12 Dec 2026 11:19:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034757;
	cv=none; b=EK2HSYIDA40hhaj8PZheXeOyB8EYae5IAoP29HyzBjaqSEIWIpKINN/kTBndVKvZe9J6mj3qD5zg7EHKzLgbAF0TSJ4aMtpw05cFjji1pTrZ2kze+LcD60jNMhVwYkmbrvU+rZT1BxEnZDm9cteWRmR24xfxf2Fy4Y2BKxD0fsOyBF5qLqNC0nki3bs1tm4rKqEGGxK5OQUNnJDh4LultO6Ap93bIijzGSHU88uhHHfDcq/vUIKIJRRskN3V619b9MXz/aLRNeA762dzbRsW6LCCWg+3rGdlP0jI06NvmOhxnu73H5OLRGG/8e+ahucw2F388jSk9mpGmkNtyVTBjw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034757; c=relaxed/relaxed;
	bh=KJnQBW/T6L3U8KRB9G0POwsGfqxAvLwpSklmBaPVKaw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=gnWo0SiJVgeDIFoMUSiSttWdhXkTBLvpgqF5LCWpZsl/zC5a42TLAuHRGMFN0zAjLUKOJ+pOxw/Q1OIdmmTJBXbUne3pEtbEwRpLaFBV8G9Bbmf9fYfVJs0ADIq+8hzGX1Px2Nu+IVIsk+B9lNzlxK1VE2NzXmTma3G7UlxsMIAGzmu3ZaX0tOcM4406pqkQuj1mq7SbPIRdOTs8+/i6DE4FYgxdu/KHfS6xYI3AbF5+AWGofZiCptG1wNwPwQs2TW9n1Y3PqIay971ZZrpT1s7/fDkSoJUJULb4WvGQZGnwQIf2f3C7l/XV/DOeC0WnPwETJOrNwGbPgjJ+OPNqIg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=P3B9993V; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=P3B9993V;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRrj0Vj7z30hq
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:19:17 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlF1TKCz1XMlX8;
	Sat, 12 Dec 2026 00:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=KJnQB
	W/T6L3U8KRB9G0POwsGfqxAvLwpSklmBaPVKaw=; b=P3B9993V4vPLyng5xFaM/
	9/8JWHHZrxblev+2i8/EIFZVf/31wQrCMPms2NOd04C0NgubNvBk85Sx0iuBJvKo
	M8Ss+D9OGUzWIBeCT3y49CpAnoFf7EQbIDcoK07npClqebIhR8eYZjpuGbobB3eP
	8b530MnqycoJUzfOvCrx6UFfwlv/HxoJGVDuHRPxMVcT8Bv8E37du/Wfei2UmTph
	A29CGg0sSE4T3zxwFfQW1Fj7q+RHguXLl8/NhE+q0smKaDrMidQI+soWETzCXq6E
	X9p9qm2VQdqvK/yHFuzzc/mSksNYnEOvTtlvA9olWeYR83xjWATLDBCcjeRD9WHb
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id LXtwpH1irS5b; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl7370Nz1XMYJY;
	Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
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
Subject: [PATCH 19/23] hwmon: (npcm750-pwm-fan) Use dev_info() and %u for probe log
Date: Fri, 11 Dec 2026 16:14:00 -0800
Message-ID: <b335a73f6d82fc4f8c3b7bc4ae47c733fae02b4e.1797034230.git.bvanassche@acm.org>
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

Replace pr_info() with dev_info(dev, ...) in npcm7xx_pwm_fan_probe() to
include device context, and use %u instead of %d to match the unsigned
u32 frequency values.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index a98d8ba07851..c5721f2265b3 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1124,8 +1124,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 		}
 	}
=20
-	pr_info("NPCM7XX PWM-FAN Driver probed, output Freq %dHz[PWM], input Fr=
eq %dHz[FAN]\n",
-		output_freq, data->input_clk_freq);
+	dev_info(dev,
+		 "NPCM7XX PWM-FAN Driver probed, output Freq %uHz[PWM], input Freq %uH=
z[FAN]\n",
+		 output_freq, data->input_clk_freq);
=20
 	return 0;
 }

