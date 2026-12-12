Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B11606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hSm2R2vh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRrY0VJpz3bY7;
	Sat, 12 Dec 2026 11:19:09 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034748;
	cv=none; b=F9JYkuHwHD1xXdwKcysqV3F9LMkxQnnaQHf2Jzb+wguk7ce44FB8jVupWWnGSs8WReA4wEchSHYPfcOWZ3p9WNRRyZ11TtKP392THOa02T1f9Ok+VQU+iGJzQWHkz0P5xkkbYnKG9Ll+OBziZ+lA+0M/NQOxfbEQS9bM2RYV1hx2A4ksglxFpuWdtImAd0eSLQbVYFQN03SyUQU2OW3RBpiQm3FCLnYpOEYBgyDmDg2+mUF4WWq7bjpJAvNdZZE/JlGoRpyak1j3YCy+sps09xnrD/Yfllwa3bRoYNI2hL5M/igExm8X+tpYo7m9dslvOodsU5kQ+cJalM+u8cZoGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034748; c=relaxed/relaxed;
	bh=k9YkA9qHzWDdY+nvbv9VQLCJBiyz+z3zWdcRAKRWLos=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=H2u9sp9Ht+IwKuXK/aaoepIowkoIvZz10Eee89wCST55PbBeU9hWrMZEovE+9hFpiBZ3PXBzbC1vZyBwCyP+wQOD8nFZ6rNYEZ2VlbYrYTepf9u7a32gihnvqRwDeatu0MMtb1nMQqqMyYDdG/nGp6D+DSm7VVurqAAQzSD3S7F8r/i/BQ24pWbYgYMNqLCltJ665U0FQqYLrlz74Vb/EH0JYivy/l36AowoDH56rRrPiEbOzrcOjums+62fHxYhmSaAWprOEL58eBPcXtUfWURmHQLG/lN0EWVwa5RajOpqb5fVGiqoG7P7l+WpyaYUHA5G8wXVDNP4vqD26rmRhA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hSm2R2vh; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=hSm2R2vh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRrW6S26z30hg
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:19:07 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlB2k31z1XMlXS;
	Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034467; x=1799626468; bh=k9YkA
	9qHzWDdY+nvbv9VQLCJBiyz+z3zWdcRAKRWLos=; b=hSm2R2vhpsGEu0HdMiCj3
	xFtPMSKIzQ5KUcMVXv9aj29NYn6T7rLFngr62SqL4gzvbyqfSzOfqBO2AXJmKAOc
	rRcH5ZnLU3vguLl5Nx66Zi1NtOKdqdYXJDMdJY4lFBF3oo0ae2/TO7F/MPduTJvt
	UoiIb3JY0Lu4WfTAikhNnB5eRkZ+qq9YR0hLOzHHJXAOYLxp9P5aEbmDScL7+Ype
	FGGYozybWoT7VEnmLlkebgPDQjO9453o4uKK0+yVMZbrtN/Ug8tAJYHXCfGt27n9
	ybNRSLDOnAmfkGlJnO+6kJmfuCNeNhw0CLv9Myti525YESDoJgC67uy5X8oFtL9c
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id i6kHBvrtzSWZ; Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl32Qj0z1XMlX6;
	Sat, 12 Dec 2026 00:14:23 +0000 (UTC)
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
Subject: [PATCH 11/23] hwmon: (npcm750-pwm-fan) Use guard(spinlock_irqsave) in npcm7xx_fan_isr
Date: Fri, 11 Dec 2026 16:13:52 -0800
Message-ID: <7f59107726f47ba4cdbd766cffe1244f9be43306.1797034230.git.bvanassche@acm.org>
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

Simplify npcm7xx_fan_isr() by replacing manual spin_lock_irqsave() and
spin_unlock_irqrestore() calls across both return paths with
guard(spinlock_irqsave). No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index c2beb31bafe4..6fb701eb5f78 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -492,23 +492,19 @@ static inline void npcm7xx_check_cmp(struct npcm7xx=
_pwm_fan_data *data,
 static irqreturn_t npcm7xx_fan_isr(int irq, void *dev_id)
 {
 	struct npcm7xx_pwm_fan_data *data =3D dev_id;
-	unsigned long flags;
 	int module;
 	u8 flag;
=20
 	module =3D irq - data->fan_irq[0];
-	spin_lock_irqsave(&data->fan_lock[module], flags);
+	guard(spinlock_irqsave)(&data->fan_lock[module]);
=20
 	flag =3D ioread8(NPCM7XX_FAN_REG_TICTRL(data->fan_base, module));
 	if (flag > 0) {
 		npcm7xx_check_cmp(data, module, NPCM7XX_FAN_CMPA, flag);
 		npcm7xx_check_cmp(data, module, NPCM7XX_FAN_CMPB, flag);
-		spin_unlock_irqrestore(&data->fan_lock[module], flags);
 		return IRQ_HANDLED;
 	}
=20
-	spin_unlock_irqrestore(&data->fan_lock[module], flags);
-
 	return IRQ_NONE;
 }
=20

