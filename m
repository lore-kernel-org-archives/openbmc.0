Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC98606A326
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=EkFpYgTA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFcl749hz3c7d;
	Tue, 15 Dec 2026 09:45:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797288311;
	cv=none; b=g0HDwZOjBvDICWmiUMBCQj72Pc8PhztdoVOcZkWxJ1gCgDkgARpEBKpDl0vTXdp//zjMDhQbTUUBahoF3k+tijYwdkjJCxRsRM6OKzE2P+QmSfmog136AdQwclCbMgGGqabY0MOslF+q/1BgPPe3OUQBXEx1jHcQGnRSQYUsoDP9wOoXJfOP85NTaQiS2zMghEIhISntxOb8xItYl5FBxpY/bL5mD7d4tEyXgBU4C2Blweze79mJv8gWpc1fnjo10tO9+HEjIjHtuWaZk6SfI3uyp8Bsz9G4k0F1lKNE8/OsKpYsSDHS3KTOMl++9y6Nb8bdYFGG8PsfzSxEg0SQFw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797288311; c=relaxed/relaxed;
	bh=y5XE8rh6YbIpT7sY0ubR8P82WrLPa2YkigVwS4ZS0lY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Aln3i56/AhsjmvfurMmcEQKy0oXY8QIUISYVdSxez+rC0UngPu+2XLA0Mrk3s0vukRcTEDHIPnthCMKUPRtsjRHRW53mCDM7OCfWTIFZ9UYVcNz7n2+CcGC7gjQcsqh1eIoGiLJnBKCXpZM4N3Bi3RRisZwrSuE905ZFcxnfqd89GoGSgDgu2Nvz7DEgrqf7Gjef02QcMPgoEJEbBfdIY/KajzjH62olb3XgSZ8oyfqs2m4RkJ0DVG9r498iKITLwnyi2Q3hXdB0qVN2qm/v4NTb/dMJ3In59fIbF4l95YAiM/+8Y4EEsHFF1V2ZnXYM4y3t/Wc18gxXqeaMWLLJyg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=EkFpYgTA; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=EkFpYgTA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFck5RtFz3c64
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:45:10 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNM5PfNzlfl5x;
	Mon, 14 Dec 2026 22:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287665; x=1799879666; bh=y5XE8
	rh6YbIpT7sY0ubR8P82WrLPa2YkigVwS4ZS0lY=; b=EkFpYgTAeIxeCns+ickOi
	hsnM/brD0Molc86LT+HT05+WFd766rMnyAnoQ0M2UXjzZ+3FVrIHQYFcqR9psCgL
	N4mQF6Kp0/bBNUTKYElYG2HkrG1Idt8wBCidg7hDxlh6bB11E/SaV8jwYJ6v+CXD
	LhKToKbxiiNv0OHp+tsMBr4aeMCoAjXsbGIc4vNq5WOKL9+0YqMHGXbot6zc45Sz
	3+9qpsF5spZkjTs9pDFgsjpWjS2cxixANe/Uu/Qb5EdUBmz/oNay8Jcy9YiTiCxN
	niPSDo5/dahISTvKn94rzeBRDZxY8rIG73SQsd7EB/TIqxiGZsitmbkuZLaRP/xW
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Lgc_hwoZyptT; Mon, 14 Dec 2026 22:34:25 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNJ525Yzlfvps;
	Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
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
Subject: [PATCH v2 16/23] hwmon: (npcm750-pwm-fan) Rename _data parameters to fix -Wshadow
Date: Mon, 14 Dec 2026 14:33:57 -0800
Message-ID: <5a2f981d207b7255b11f91a1ed976d37604d1cd9.1797287344.git.bvanassche@acm.org>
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

Rename the _data parameter in npcm7xx_pwm_is_visible() and
npcm7xx_fan_is_visible() to drvdata to avoid shadowing the global _data
section symbol when building with W=3D2 (-Wshadow).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index ac0ccb6fae48..30038b5388b4 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -545,9 +545,9 @@ static int npcm7xx_write_pwm(struct device *dev, u32 =
attr, int channel,
 	return err;
 }
=20
-static umode_t npcm7xx_pwm_is_visible(const void *_data, u32 attr, int c=
hannel)
+static umode_t npcm7xx_pwm_is_visible(const void *drvdata, u32 attr, int=
 channel)
 {
-	const struct npcm7xx_pwm_fan_data *data =3D _data;
+	const struct npcm7xx_pwm_fan_data *data =3D drvdata;
=20
 	if (!data->pwm_present[channel] || channel >=3D data->info->pwm_max_cha=
nnel)
 		return 0;
@@ -586,9 +586,9 @@ static int npcm7xx_read_fan(struct device *dev, u32 a=
ttr, int channel,
 	}
 }
=20
-static umode_t npcm7xx_fan_is_visible(const void *_data, u32 attr, int c=
hannel)
+static umode_t npcm7xx_fan_is_visible(const void *drvdata, u32 attr, int=
 channel)
 {
-	const struct npcm7xx_pwm_fan_data *data =3D _data;
+	const struct npcm7xx_pwm_fan_data *data =3D drvdata;
=20
 	if (!data->fan_present[channel])
 		return 0;

