Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEE8606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nneLI6g/
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFTt1rXTz3c97;
	Tue, 15 Dec 2026 09:39:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287953;
	cv=none; b=mtFPIuGUuNMahpovmwxy0jImVft0mIUnAIa1E9OwUV/37fVTul792SnBrBM5WrltHZL+whIFP+umFHHucvpWFyAwzCQiItvOdYXMhNu/mShd94zhSub1PfmIi0TL3B/rOPn22Mhm9he0hjqBq+EVxwfGohziOMjmAQJO5GqMgeXAKybQDW8gbSujEYJzmLy2sGUfl8/4MRRrM/0/TDVx7IvlYrVpxnLcFuY/dm16FESp2L4m88R1u6j4hzfykQ6YdBe5XWMd3t82dF+2k9/Y8Hatyuuj5T8l19+x2u4o0yMk7lrmQwP5aecv9/IqVGHfHlRA8KtaBZe5ZrC80wgn7g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287953; c=relaxed/relaxed;
	bh=EpM0gy4watbn2t7oOW4W9qBoBZqsmPi+EcDET1y8+BI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=b3TKLrlWFeB3iKsQwGkpIgF4dZeTX2EnPuN/Yo/zcVQCsBLiZ2qlff5cr3z0XPzJ4iYGTc7yxe0cbkf/Cnt5cB1bUHlgk05+IWF5XCEsXU73Qp4FRAWlwv6tAFJ8bRQZWN9zYTiwdh/F8hIb4pSi20jXuEsWHmqjEWypi5Cjp1NzLPAVnEeDob2hwgZThpZyu9LCE4TWSWMjEM2I40iu/gF7dNX9FTApUeCty3tl/gjxFRO27CL7PO/rz4x6iMokqd4O5PVeLooB5ooOZ5Ed0f/sAzQWns+ZfgX6omKM0cMydz1jzC5jrhLl5cZ0oewEwhnvVcVOTqj5gR3wuQUVvw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nneLI6g/; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nneLI6g/;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFTs3TqLz3c7d
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:39:13 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNL0Vf3zlfl5d;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287663; x=1799879664; bh=EpM0g
	y4watbn2t7oOW4W9qBoBZqsmPi+EcDET1y8+BI=; b=nneLI6g/BRXXJLyJrYa3o
	s5b6QoVFC9j9cpMX2IWe7dRcxZBJkGigGVBC+EFjjc+W3jyTTVIxP368h5wRZco3
	k+sZadI2+TlDGX7Yj2BoYM1LqmXEeXGqQxV2uoj3vNpVr8bgrdsZiheKyvljMSM3
	43d2dam7M8GNTr3BfP845sDStjcbYrcVKBfwqcAQxAbt/SddDmjJh1gLpHnsapDs
	WB/eMLhSI/TZIv05dQj9RrNCFtMZdb/Hdwow9FdgpwVGNgHB77tRPJPlTiBXMely
	3n6uC8r0p655gDTb7CdwbxuRl04I/rHEY36CnwzZSHqe+zcea3rs/xmt4RJbb7n8
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ItM93h13tgz3; Mon, 14 Dec 2026 22:34:23 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNF1wjlzlfvqD;
	Mon, 14 Dec 2026 22:34:21 +0000 (UTC)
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
Subject: [PATCH v2 11/23] hwmon: (npcm750-pwm-fan) Use guard(spinlock_irqsave) in npcm7xx_fan_isr
Date: Mon, 14 Dec 2026 14:33:52 -0800
Message-ID: <065fca3e7a05d09df358104c5725667a748bb275.1797287344.git.bvanassche@acm.org>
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

Simplify npcm7xx_fan_isr() by replacing manual spin_lock_irqsave() and
spin_unlock_irqrestore() calls across both return paths with
guard(spinlock_irqsave). No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index de73112f13c2..7bfcaa9d73a6 100644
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

