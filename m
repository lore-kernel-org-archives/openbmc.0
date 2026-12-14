Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E56A606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=o+Y1f6mt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFTp43Pjz3c6q;
	Tue, 15 Dec 2026 09:39:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287950;
	cv=none; b=AdfBQSaIXT1X5N3ihhdC4JI9Ez4BmhphhDBLIPXUnDi4HSKFQjPtvfqxdvxzffgD2MU79rS0cPVE6N7jIYVNwiOAX08JqzIq4nz6rjWGOuOJf9BMpDtZpzizpCJm62aIlrT8PYVGfzKBm1miw3PuQQrmHu2rI82oRpMX1rQh011MB7txdy8/FH8dTQsvdc4UYg3IAsjoZrMkQ4PkP0TB29X0mrzCWlJBESHZBLzc3i85fjh7gDuNG3j+cfcJh3Ldfo9/i9cJJMoIZqpSWckgqOgDV5iZDk5iFyevE8zGamnZYXNK6M/KDnm6A+Hcxkos1zeKtVLZc3sfvUdfU3sMeA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287950; c=relaxed/relaxed;
	bh=Roz/5pwemy+H6hkQrZFbm3lcVkUqizyXBs7ERG8IvxA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=GOwbA8pGXfWMzywuyvYKAJFl7JCXxqgW+gldoaOcvetVkX7qFPJRyLsIg5cVNedhrZJNBVIoFMmbz2ly7n6PjX9Un2uZ8n91nuwF0hM6MJzJOLqVy13orgRtxwvCO+2JNB83ils8SpmY525hj3gRC7WtEg4Of4ZB+Jnwb8G0LMLP489qW9ZcNJnE1UY5gC2ujyz1OLkGa5U8EIZiRm4qhVWPDbCRR3DQZlsgpBKs1uyDds+69iw1c7O1p1uboOjfnUQsnzFJyAM/ABbnJ3kBwI86YwErjyMMaSh5Y1Zo8KTfe1nBUEq/VbTlxTEYbZtBBe9D0mjuQ0jcV7SKZ9aCsA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=o+Y1f6mt; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=o+Y1f6mt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFTn5J8vz3c52
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:39:09 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNL4rGwzlfl5k;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287664; x=1799879665; bh=Roz/5
	pwemy+H6hkQrZFbm3lcVkUqizyXBs7ERG8IvxA=; b=o+Y1f6mtLn0PLSBqS7aJA
	iepyYYvle1FqIkF1gnfb6F4TDHPQIOh+X5Nb5/8TC9kp2HbcHLUctoFvcDl1A/Xt
	dy3UE5WxDSize+nYzTCChT+25gDqg/QVae6ZrQCPiKZoV38n53wBodzVO3hODVS7
	xxzlIGFdz1MZUlPYfp3jw6rfKRu2AE+9PqyLCK7MdYbCI4HgfN78Y0M315CIWyPI
	N0eSsIbOo/vL7p1LkeMpJmzZjtHFxri5a8kkZW6VVH7pz67bAIcjmeHcK3PloKHP
	V9UvJbpCAh7Ttv/pRKclIneh8LcFeGTwmhiVf4u1DZp64sucydMLtT/Gteayel6m
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 4zsbJhorcgka; Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNJ08P0zlpJ4N;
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
Subject: [PATCH v2 15/23] hwmon: (npcm750-pwm-fan) Remove write-only cdev array
Date: Mon, 14 Dec 2026 14:33:56 -0800
Message-ID: <1de6581210faa599ac7f090230c6d34e2fa2f0f3.1797287344.git.bvanassche@acm.org>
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

npcm7xx_create_pwm_cooling() assigns data->cdev[pwm_port], but that
array is never read anywhere in the driver. Drop cdev[] from struct
npcm7xx_pwm_fan_data and remove the dead assignment.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index c705b2870b9e..ac0ccb6fae48 100644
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
@@ -966,8 +965,6 @@ static int npcm7xx_create_pwm_cooling(struct device *=
dev,
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
=20
-	data->cdev[pwm_port] =3D cdev;
-
 	return 0;
 }
=20

