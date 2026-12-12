Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369AC606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yYTGQ8Fk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRlG3qnBz3byP;
	Sat, 12 Dec 2026 11:14:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034474;
	cv=none; b=TqP8ze1I2ZToNiPefjWkdY1cg26XDVCCJlZ1v+IkUx+aIhmMe6/fMOYA451Z3F8I4JjcfBTPevU8gWCJxs/TL/SQDh5PRr0S7jEJaCE2ypJ0FV8p3KBWTOlXy3sxaqCIeTDmvJnmkJl7dgWM7QptPZWJR8JybEFCSCQewvD9AOYLlvU9toxmHvoUfWoozy8OyrvhmIR6KPBIJyyr6Khnf4FHmpTTA64fERTfQG9q3s4tOScJpKKz250p7etnAL9MSSmpPiwPHgDzZg8kBxRAqVBE6Bqw8J3w0CaUeF8J8Q1LcINkJnZcVAaxTv1c8xQ6/D1jE19gHA4DMmd56qKpJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034474; c=relaxed/relaxed;
	bh=H0QWL4KlZtaD1OEO0FIySdTdxtqZ8fIlUPZuV4uO7IY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=BucDORoLXlyVMaLU/1d9GJ93d6kXN3iDAcbQh90siHFzlnrtX/+yiiCTIciIA6UsEczQGWqUfx2MmkwOIYpVhPcmyuS3+9Q3RZuFLWVIjfA7BULhl0Ft6lUKFBmDoRhJJQB/aRE/mrpZ4snEON4Avy9gx7mlBt0QrosElQqid9eEwpaKVuXDvnfngWjLarS88XnItGSnrxKlUm2LcXiFZ8uriwzKatsS+4yQ0EF4sPBT98zBCwm1gi5wjpZ9ySywTsGgwkVfGeLr6NoH0Y8jBfnrxxU8m/d2qapvpkwN305dlueTTHBixU03NYynUhsiUl6wPOK9pMXAdgKiDp4LVA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yYTGQ8Fk; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yYTGQ8Fk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRlF5ldtz3bkT
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:14:33 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlB0lSLz1XMfsZ;
	Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034467; x=1799626468; bh=H0QWL
	4KlZtaD1OEO0FIySdTdxtqZ8fIlUPZuV4uO7IY=; b=yYTGQ8FkVsW3X4BlLozbF
	fmz2EAs5sScgVCJWKN2y+aQgJWdm1EmvJikJBEVG172flFScAu8w8ohLqnDbcvK0
	Ari2gYT+7Zria6UVsCiBpympPKU2bl1D4bO4fwUx7gxTrf83ByUACVuMT+F20qLk
	bWvHiE4AJ2yI3icpYBieOXzkZqEg6EKoabliruG3rLKD31XB5XQ7AMGGQK4GYSwI
	sZXAUm1fe0CL4bBRnf0sXRWhZwahD+9bkUZjYkaeb41KP+kamJwE8YB+iyzOgupa
	MHZVz9X0U1gzmLd2eSmHkDf1bDsnEFszXJGR5DrH2dtsMJpSbH9osnGnco/LURmj
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id JKnQKWPYtUyQ; Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl25vrLz1XMYJN;
	Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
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
Subject: [PATCH 10/23] hwmon: (npcm750-pwm-fan) Hold fan_lock when enabling fan channels
Date: Fri, 11 Dec 2026 16:13:51 -0800
Message-ID: <4f0fb607366be8909c129a41bdaae86a6a9a35b9.1797034230.git.bvanassche@acm.org>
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

npcm7xx_pwm_fan_probe() requests the fan interrupts before iterating
over child nodes with npcm7xx_en_pwm_fan(). Protect the fan_st_flg
update in npcm7xx_en_pwm_fan() with fan_lock[module] so all writes to
fan_dev after devm_request_irq() hold the per-module spinlock.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index d050ac84ff74..c2beb31bafe4 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1018,9 +1018,12 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	}
=20
 	for (ch =3D 0; ch < fan_cnt; ch++) {
+		u32 module;
 		index =3D fan_ch[ch];
+		module =3D index / NPCM7XX_FAN_MAX_CHN_NUM_IN_A_MODULE;
 		data->fan_present[index] =3D true;
-		data->fan_dev[index].fan_st_flg =3D FAN_INIT;
+		scoped_guard(spinlock_irqsave, &data->fan_lock[module])
+			data->fan_dev[index].fan_st_flg =3D FAN_INIT;
 	}
=20
 	return 0;

