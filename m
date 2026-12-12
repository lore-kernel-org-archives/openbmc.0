Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3A5606A31D
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=QiEwKJ6q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRrb25XZz3bkb;
	Sat, 12 Dec 2026 11:19:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034750;
	cv=none; b=W/Jn+FBcqA0YK6SOy5zUuXoJnezXS4N6u++Xl0SNdaU/3S18M/2D/1kb24HDSu/EXFPL3o2MZz0UPRqWiinrQO3Ywv+ghBICSG2ON3zN9ZpIAQXUH74JHNammU0QeI6iRrCjXYOMEo100ybJ6qHWvf0S8jKvW9E/0g86Tf/M0Yrk06FW3LO1kn/MYcoiO9UhPheAzRvEKhqEzPi4CQ50OU6XwUaXwElOmuI3MsVvJEP6ZAlmfopZBFcSE5oo8IF2fPaQcU85srGzAE9uMuh3f9rFICT2V7YdmCwMFeCoX3ZNbpco0MNQKimUsWCeOzSucUqT1EwR/1QkoCyb8N924A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034750; c=relaxed/relaxed;
	bh=MF+0Bzr0RCxQ25YBIXO6mCHPxz29wZ3kHmFM2rsxxCo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ogEYkuh1JSnF7QlG+xqEMHxRNo98zCCLgnxxkWTqtjZtboXpEM4mkXBE51JmQQGjUwRPhtxux/POYg6f7FafTYxbf7bIHspyMLIiET2kuQxEnm33grX3CuU5b1WQhKnhsWv7hAxrOVkcUp0UXJUsigF1OJhLGesg5nl8lcyhZZbWlxPU5/oi6WhesBxEPpNyL+N2WoWTUQtEhbJ17JVcLa2F6jzZVMKmo9AC2vQTorjgKO5eLf41f3TzdGRN1t0M0XCaxVD2BQna5DgHHAeRqM7zX51lvd60BlZJ/gyn8oARrv44vhp4yUQHdhNXWTEy5T/bFzIJU42dFIkRLlv7mw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=QiEwKJ6q; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=QiEwKJ6q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRrZ2Xx8z3bgw
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:19:10 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlD2GKCz1XMlX9;
	Sat, 12 Dec 2026 00:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034469; x=1799626470; bh=MF+0B
	zr0RCxQ25YBIXO6mCHPxz29wZ3kHmFM2rsxxCo=; b=QiEwKJ6q4vO3vxFXYtwni
	Bkh0+Ux8Xdsatq7wnf3Miop0txBb9X5RRlBPxK/Q9f7fLTNCW9MCe09xzYN4VRwr
	FsRPbEHz5zTSSFfvdGwcmeYNOONOC9nhLYGktRv69XK8lr/pSyTK+g6P1n8lSShu
	ULMbh5Q6OPCy8Jz4hEmGmlzmz8nYPT9/xfJNIIfnRdxVCQoWSHYi2j+mn5WeYWOH
	gL3lZ4yRPzQ3u2GX93pGoEnM3bLSJN+mzDwJDEsGlLBGLzIjIVuswyv0fVsF7EW/
	6yRULLDdYVFlYAIGqGyLxCEJliIc6/tJrZ6HYpR56/KCmB9/8+EZrASJF0dIF7i4
	Q==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id OJAQFeB78V5v; Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl52qXSz1XMlXD;
	Sat, 12 Dec 2026 00:14:25 +0000 (UTC)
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
Subject: [PATCH 15/23] hwmon: (npcm750-pwm-fan) Remove write-only cdev array
Date: Fri, 11 Dec 2026 16:13:56 -0800
Message-ID: <9f298209a6a86d5ead4591c8d3d37cbc77bb4952.1797034230.git.bvanassche@acm.org>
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

npcm7xx_create_pwm_cooling() assigns data->cdev[pwm_port], but that
array is never read anywhere in the driver. Drop cdev[] from struct
npcm7xx_pwm_fan_data and remove the dead assignment.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index fac98046fed7..8b3a46643596 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -212,7 +212,6 @@ struct npcm7xx_pwm_fan_data {
 	bool fan_present[NPCM7XX_FAN_MAX_CHN_NUM];
 	u32 input_clk_freq;
 	struct timer_list fan_timer;
-	struct npcm7xx_cooling_device *cdev[NPCM7XX_PWM_MAX_CHN_NUM];
 	const struct npcm_hwmon_info *info;
 	u8 fan_select;
 };
@@ -963,8 +962,6 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
=20
-	data->cdev[pwm_port] =3D cdev;
-
 	return 0;
 }
=20

