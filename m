Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442DD606A31D
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=R94NsUxK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRlD3tJnz3bkb;
	Sat, 12 Dec 2026 11:14:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034472;
	cv=none; b=TpTgWYlEyAQHPJhsrIGMx+HmY+Hiul+Gf3cTB6/BNBSO2wFBlbIL5nMIZQyIosPdve8VpHf774kA8tQJ5fTNQM2z/F6LxspHGnHu0mjJzkD0gurkWr15enh3HS6cIe04vzhj6+56W08UGQPdCUmV2KFRUAw0vJs44+Wln9qbyFXm85N/o4SDgeeFmCwvoB5TtLBq2FHC18SLsKjzcYDEUbvqUaGAUMJUR00qvfGTO5Wr/RyUWnr+8NVEab4z+dUjB0gQzVuDHHRaUMTXir8e2tc57ysul2eJTljsrm/4avzVyXVEPsq+Puzhv5eYbS1Amty9Nn3kFIYxfHTJsiD89g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034472; c=relaxed/relaxed;
	bh=81pZtY4ayMxdLvKzl7YHCtA9c5YlfCpH9ui4TDGsXaI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=hTUX6m9rZ6VYsMTK7Xlu5WKeQa8Pl76ct2RnuThbqX1g61nE73neySfDvNYmI/HvSoZiySd5gwzdHrNhtKAYNOMNm9b/8uiLAGxLR9P9qJLRSNeIrxmc3i6pSyS+pZAHndZNC4nOIq9MKDVsisNEaYnrRq+Y/kqBVaTpcpftxAhT604lM+sjePWVHe7WPzT6Cf+/lo6ugOeZ6t0RJyanN6XwO5IWmDcihU2KCg40Piry2Yn6luirRLG1guYyP5KWXrsNk/RKZwaAVlpXkM9y6VCM0RFBdNse00VeFs/klH1Iood50kvYEnP5KBbV6CJPuy6FI5Y9uDk/RVK2V1rpmQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=R94NsUxK; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=R94NsUxK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRlC5NrLz3bfG
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:14:31 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl90sPQz1XMlXQ;
	Sat, 12 Dec 2026 00:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034466; x=1799626467; bh=81pZt
	Y4ayMxdLvKzl7YHCtA9c5YlfCpH9ui4TDGsXaI=; b=R94NsUxKU8ntv7AVe+HWf
	DC+UDj9nc+Gy4P0mvsFct3AnW0yxWqh7hb7U19Dn0b6NU73ASwmK4CR2RdEa9kLn
	Z/kZW3UZJHrCmIWyAQ1djY+CP+GCg/4vfDYaLhe7ZL+nV2oddQq5ng+JhOJCzx6P
	faPchJokFvF2PHsEdgzjUwsV6bP6kN9oIjmeN/ZqUvFM/0kKPzQDjqP2zSpe5UW2
	+xnEW0lyHCnKiC7dWEg7AnYitgMTtxq/EFTyAQgGXjwiMC58JtlXwRzMAu4Wnz6k
	VfePYM/zVkM9WGAb9pIUfWgO3D6b2g7dZHtnW3SrgceyyZpIGWd8PkX3N6s8SLUL
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id OSS72eEyYsuw; Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl11z5kz1XMfsM;
	Sat, 12 Dec 2026 00:14:21 +0000 (UTC)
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
Subject: [PATCH 07/23] hwmon: (npcm750-pwm-fan) Validate DT PWM channel index
Date: Fri, 11 Dec 2026 16:13:48 -0800
Message-ID: <033fab9be5e29cb4bf22d69a6b3e244a3cceb047.1797034230.git.bvanassche@acm.org>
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

npcm7xx_en_pwm_fan() indexes data->pwm_present[], data->pwm_lock[], and
data->cdev[] using the "reg" device tree property without bounds
checking.

Validate pwm_port against data->info->pwm_max_channel and
NPCM7XX_PWM_MAX_CHN_NUM before using it.

The bug was found by code inspection and has not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 27072a7288f0..fc61265383ba 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -984,6 +984,9 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	ret =3D of_property_read_u32(child, "reg", &pwm_port);
 	if (ret)
 		return ret;
+	if (pwm_port >=3D data->info->pwm_max_channel ||
+	    pwm_port >=3D NPCM7XX_PWM_MAX_CHN_NUM)
+		return -EINVAL;
=20
 	data->pwm_present[pwm_port] =3D true;
 	ret =3D npcm7xx_pwm_config_set(data, pwm_port,

