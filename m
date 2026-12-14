Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE51606A31F
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Uwnw4zxv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFTw636pz3cBk;
	Tue, 15 Dec 2026 09:39:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287956;
	cv=none; b=nMcSrU3rFTlCKU1mW04das/sU2xgjbHhrp9+F8jpeCE7EGhTbPchdIGJmE8qUhpR6pSTX3hZ6vKuwciz5HE1ni5OxhsNwnNqBhdk6K9BhfKSHnfWmAny8QuMLVQhrgwBP5Sl4eEKMaCdk3KwkOJ5RODE9lzsE8fWHOJ8N+nU9Ibmc2W508jA+VxozpL5CttzJFCZmfeH43FYEqYVPRx2x2H+7GgrGBoUGE4pZqxXMCI31rg7XyKoSZX/QTUTiD+pLW6nTBmfewXIRJPoMyk/TPjbg6rKDzhocRXn7LxGcg4Ka914LrfHezBD26iTDNXqWpEwWuQ2VNmeT+94wPcUaw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287956; c=relaxed/relaxed;
	bh=fANz608uqFvuR2F/bnc1G2xNgdvDuR4cD5bhzd45j1w=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HiNSw++k8/xGIpW42AUSx1zzURC3aKbSeVvSxxFY27p6t4XMXgmq41w2E/4PXkc6bazXYlOgylJpu9ROoQXOPLVZWEKdCqmvZJvgRHOpZzg9uc1nHPxsbGl+FOIN7qTn7GqGORC4p9QuuMJ/6i3E9lYnVd+tGIb70nW0/nCNt3tIlWz2iXWDpE84dWaCuYaYkgj09+DhAxtG87yJAL1coF/IabGfgfYWdZt4u/1l5ArTaRikFtrBIkfqbkmM1nkQEOxEWhWd5mOmeAaHE5fJkodFL2V3qzr7hqNmMKZf27vxtm++Cet3JcdRtB8nLuCHxH6sLCgYrXRD3TKRQu+yhA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Uwnw4zxv; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Uwnw4zxv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFTw0vB1z3c9x
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:39:16 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNS4BBgzlfl5t;
	Mon, 14 Dec 2026 22:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287670; x=1799879671; bh=fANz6
	08uqFvuR2F/bnc1G2xNgdvDuR4cD5bhzd45j1w=; b=Uwnw4zxv5uT7xQUixeneN
	1ELTS3tzNCMPRap5TsXIF+jDDkUl9WMH8mgsgzlX2QNL7OLG4yL1PwEfHdKNU0b/
	CcPsBDo3FBmVDypDJlpQEz42FLxXBHEoOJnuA5S6M62iyJ2U5YvoXRDQrwpDHbWO
	rERBw+qaZ8xNBvvUv+pPhBy9VWirTsQmLSsGILyuJI0qmmiDsjHS/W9OgtW540Af
	QjWXoXLjsfYd/oV7WGiwIncqEQZTWMg1X2LIWjEqBPpUZ6aDhjyL/KvFQyboxr/W
	BFgQl7aaHXSNgC0jzBiFHnXPVOJoHi3NB5o43FWMQHYFEfZczW8ODuAEu0oaHSE5
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 99yx2U_p8nMW; Mon, 14 Dec 2026 22:34:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNP3qWyzlfhPT;
	Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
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
Subject: [PATCH v2 23/23] hwmon: (npcm750-pwm-fan) Enable compiler context analysis
Date: Mon, 14 Dec 2026 14:34:04 -0800
Message-ID: <ea43c9cfc39b5ec6756f07ceae7231091116b34b.1797287344.git.bvanassche@acm.org>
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

Enable compiler context analysis for npcm750-pwm-fan.o in
drivers/hwmon/Makefile so the compiler verifies all lock requirements
and __guarded_by() annotations in the driver.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/Makefile b/drivers/hwmon/Makefile
index d4c345ed7261..46e9d159d6a4 100644
--- a/drivers/hwmon/Makefile
+++ b/drivers/hwmon/Makefile
@@ -194,6 +194,7 @@ obj-$(CONFIG_SENSORS_NCT6775_I2C) +=3D nct6775-i2c.o
 obj-$(CONFIG_SENSORS_NCT7363)	+=3D nct7363.o
 obj-$(CONFIG_SENSORS_NCT7802)	+=3D nct7802.o
 obj-$(CONFIG_SENSORS_NCT7904)	+=3D nct7904.o
+CONTEXT_ANALYSIS_npcm750-pwm-fan.o :=3D y
 obj-$(CONFIG_SENSORS_NPCM7XX)	+=3D npcm750-pwm-fan.o
 obj-$(CONFIG_SENSORS_NSA320)	+=3D nsa320-hwmon.o
 obj-$(CONFIG_SENSORS_NTC_THERMISTOR)	+=3D ntc_thermistor.o

