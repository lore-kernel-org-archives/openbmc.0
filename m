Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FB7606A31D
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fFRDrraq
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRzT6qhDz30hC;
	Sat, 12 Dec 2026 11:25:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797035109;
	cv=none; b=n2cFahQWnAImSk+QRKGFc6cDND0Ly1FkaIKJ78S9bTfaqxyMtJ8Yh34aq5+2uXG7AJUPbLukdi7XSJf2Pd3IVyoiBUU+LQmV1JWwzMhQKhcNm4jGNcSMc878/+/AiClxZoQmVfmiIoNmU1WkxutDIooPyMXh4rfmXKezUJbqAIxvcmeR6fK+mBNb8wYaGiw+UWyutAqtmyPoDPF8maW6WhFeqN77uVNotgR6tmktaAa7G89ti+JirTPkg1dGSQmICRVac1HGJOxqEoNbPt+flYwV5nYXxiKMOmtR0h5pwaEZlFPV8FHPtFSFSht6xippCe299eQb303NvKYGqGafIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797035109; c=relaxed/relaxed;
	bh=8TGiG+zrcP0B/KQ4H3YI7T6lMhn1taP+QM2MHnlFvfo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HzRnqOxWfaEP1XKkToupv4Tcat5AJaF3W7k6CDuHsQVVnoOpkYHYSyDu327S2SeJy7nj42nFBrRN0KSUHc3zLODE9xJDyDSbLMqTWwKMnYMipkSLxQ2vM4DN4XqeKISjvSrdyl1ru4D0Ow1UhV9HcvrfG//QLgQ1codAY0w+bKkBMUnk+ZyZOM96YXXZZlhWLnsRRe4vUfXfuybgfpBp6okJpyVF1cAfwkd2S29v3U+xZrlqjuSHtO5c/yxO1QoRAPmP6OOExR6417UM9k+8KflTq+tWRI9iKlrTs1KWaF2zUZ1CkmCAKOg+/mG5+pL4yciXCRrR7UYgcPfZbYmjKQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fFRDrraq; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fFRDrraq;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRzS5TDMz30WJ
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:25:08 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlG088bz1XMfsH;
	Sat, 12 Dec 2026 00:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=8TGiG
	+zrcP0B/KQ4H3YI7T6lMhn1taP+QM2MHnlFvfo=; b=fFRDrraq4IK6oG/+O6WTG
	HjrSJHbEeNKdKLVdHS4AeZZmnL2F4lyPY6HOa0LDjs90IlCWCgDNd+NY9QcjCzsG
	YXVlzUSjNF7N2DQEBfpevSSK3+MFz1K7XfnY6dhO6Kjlj79cTFPuriteWxLskrQM
	8pQP4AgyZM4qvwXxcswxF95TYR7fNAD1F0yfpl40MmMtf7mOlZDocoknzg+XmEc9
	ah44bQcqE9w8+AMKqkodZmwZTs1NUXOVjZcRvMGeKY+wKOYnFdGHLxoFepUijQVH
	I3jfVANgldjBBXNCQuQXysUdQdZlP5xlaRpFvQWpewAIVOWbDFB+UyDSwvA9kLXU
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Oas9-oKp7yEV; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl66cBLz1XMlXM;
	Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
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
Subject: [PATCH 18/23] hwmon: (npcm750-pwm-fan) Use dev_err_probe() for clock lookup failures
Date: Fri, 11 Dec 2026 16:13:59 -0800
Message-ID: <ea04d969dba9743b8841e975f8ba3ee3fc1bd3b3.1797034230.git.bvanassche@acm.org>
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

Replace dev_err() and PTR_ERR() returns on devm_clk_get() failures in
npcm7xx_pwm_fan_probe() with dev_err_probe() so deferred probe attempts
are handled quietly and consistently.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index ae26ac2dc771..a98d8ba07851 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1039,10 +1039,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_d=
evice *pdev)
 		return PTR_ERR(data->pwm_base);
=20
 	data->pwm_clk =3D devm_clk_get(dev, "pwm");
-	if (IS_ERR(data->pwm_clk)) {
-		dev_err(dev, "couldn't get pwm clock\n");
-		return PTR_ERR(data->pwm_clk);
-	}
+	if (IS_ERR(data->pwm_clk))
+		return dev_err_probe(dev, PTR_ERR(data->pwm_clk),
+				     "couldn't get pwm clock\n");
=20
 	res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "fan");
 	if (!res) {
@@ -1056,10 +1055,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_d=
evice *pdev)
 		return PTR_ERR(data->fan_base);
=20
 	data->fan_clk =3D devm_clk_get(dev, "fan");
-	if (IS_ERR(data->fan_clk)) {
-		dev_err(dev, "couldn't get fan clock\n");
-		return PTR_ERR(data->fan_clk);
-	}
+	if (IS_ERR(data->fan_clk))
+		return dev_err_probe(dev, PTR_ERR(data->fan_clk),
+				     "couldn't get fan clock\n");
=20
 	output_freq =3D npcm7xx_pwm_init(data);
 	npcm7xx_fan_init(data);

