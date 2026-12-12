Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7496F606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=UAXmKDgG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRrg6D3Rz3c2F;
	Sat, 12 Dec 2026 11:19:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034755;
	cv=none; b=J+WigVT4S9XF0Ucgxocjv12PKfLS8nUv2jL+yrmlCefjGm5jseKc/uX+1EAev8fsG0WZMcA+OggBVZUGhW/ko7ZRhw/A0g0mZ/sa13WBFhwKIaEKEfsS0K6XrIkB6BHs8w2yN/Up1eRtpLLhjDSGauBGP/W5EUjNxrrW9tQC8gXHjScsILreJ6f/XheVK1dRy9TSZLFwhNZb5OxlGTR/3Kmp5Q2mDr2lXCZNUJGa04IV6I6/bZusw62knQv9MM1cNy+f+8IBKBJO0coyb6eUHrpSotymIxZt/TrLk0+gr8AF0MSRhUXg7ctFq1BoKaV9mocAz84Cml0rhUjIINh8Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034755; c=relaxed/relaxed;
	bh=WwY0PBUu2pvIc4yw4YQmOMLXZ+H7gzZIsL4H7qxlPEQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=YgITjygDav9KATZE8RDfEJ+dulXGgdprXeQdVTZU1Icrt32XTSnH0ZQ8nPgpcI7ykCFTnYlqGyHDLyy2SlsqESJKmptIAfKdvB4Twf8Bo3FTAES0rkOqVsZdF9cDUlrAOel8Vk3s/sHmVXaUYvnUTGrovaL5NZsKNX6yQqjc4yKDdrH+Ut2qb4vdaHVG+5dVCLPh4+Q/6d9Exa6nstqHd/Ugr/Wgo7f9ltNuustuyShWG0euPzlXoUVyZM01uY5Ai1bYYZrp6vFc5tWR0sNxvfDNRDGXcZn7l5E4o5KgLuKjzUB3PdZwBl5ARaUd4wYHUPlDQtSHCwtuDizWObTk/g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=UAXmKDgG; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=UAXmKDgG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRrg021Cz3bgw
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:19:14 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlD1nvBz1XMlX6;
	Sat, 12 Dec 2026 00:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034469; x=1799626470; bh=WwY0P
	BUu2pvIc4yw4YQmOMLXZ+H7gzZIsL4H7qxlPEQ=; b=UAXmKDgGj8rDgKVqbp5CY
	wEzN2A/l+2W2fCURpKTrnE6v23JkKI9OqNxQHr/C79uZ92BizDHcFSFpbLgCtnYW
	6JKO9A1eVBPVD7ar0RpEFI1K8AwfZV1LHHsFfx5SYHh0q+RLT4TCh3rDgyRCh89c
	oAHwr16fzi1wnflJ98tkNXcineefSU3Xw3cuL1fh88bUKh6PZbkV4Ss7d7DyC0G0
	e7+fADNBCStweMIh3pP9ztQCCDKC5k1WTcxYx9FGZY86zHVOmo+kaELKfQ4Fur0g
	ECqFK2xOmucmZTxlmJbTCWWIersXXIy6KihngkEXz0DDrjqbTWAY/FpGVWUmI487
	w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id yDnSnrCcpfI4; Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl46Hpvz1XMlX9;
	Sat, 12 Dec 2026 00:14:24 +0000 (UTC)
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
Subject: [PATCH 14/23] hwmon: (npcm750-pwm-fan) Free temporary fan_ch buffer on return
Date: Fri, 11 Dec 2026 16:13:55 -0800
Message-ID: <c748bfeb9842579ca9bb98fa04f9620ec06334ab.1797034230.git.bvanassche@acm.org>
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
index 729c24ddcfc5..fac98046fed7 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -972,7 +972,6 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 			      struct device_node *child,
 			      struct npcm7xx_pwm_fan_data *data)
 {
-	u8 *fan_ch;
 	u32 pwm_port;
 	int ret, fan_cnt, ch;
 	u8 index;
@@ -1000,7 +999,7 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (fan_cnt < 1)
 		return -EINVAL;
=20
-	fan_ch =3D devm_kcalloc(dev, fan_cnt, sizeof(*fan_ch), GFP_KERNEL);
+	u8 *fan_ch __free(kfree) =3D kcalloc(fan_cnt, sizeof(*fan_ch), GFP_KERN=
EL);
 	if (!fan_ch)
 		return -ENOMEM;
=20

