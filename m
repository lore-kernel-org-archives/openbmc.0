Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E46D606A31F
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tqIYZ9ln
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFNN4Xl2z3c5h;
	Tue, 15 Dec 2026 09:34:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287668;
	cv=none; b=BipbaAuabq99sq+CKOE262omLyawdpwomzPfEgLNXS5VtgrvXIp57c/chvagBvs1QbsVIfNR8pJfaP+hjYGMNcPMGd9cmidCw6LL6PbNkBwlXZ91+dUUySeCQEfdAFbdw03Xyd5to3/YEJ9rcsvptcDqSXKliHirQcmGkyY3Pf1mySp8nGFUAQoFy8WX5sfAXoWB2qYMxM/tM9FIy9fUEhL6fMragzNgwpapuHgD5XM164TFm11uGT8ZnU0nYo8S+5WYBmEfKPCR1RWc66nTyfk76S+BPPT4z4SQNtfZsyHYbVQVmYTf+IztkZokUtYQlWWHuXLQ7lfWQ+s3ypb++w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287668; c=relaxed/relaxed;
	bh=hI2msnQKuBnMUd2v4ycPoWUirxd/zJ2s7wNidiCCzh8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=YeR9f0KkihZzRRyJGtwAtX4HkS6LkeBPZIMhLGnirihFdsP2XW/jePU47LPwG+mCFFT9ug7V+fxqlnqbRZw9rh41nlR8Qo7WACOcIH9xt8G8uw5EOSDn4gZ9VlMnlt47TpVvWzVz4QvH/sG9P6qBQdFNTGPREY9dP714A6vAFi0Yp0qX6AHDuWd8BXcruwyWd8sxkO6H/cnb0ORLzPiAUj5gxrfmHs5cP/k6xYOZcziqsmxHre+bxRf/WLNYLXBA+ds/eh+BNPS20i1E19m67c8CzbhVI3lsBAh0p5bJiw2s70rq/pWUHfh2mI/SO3hTvdbnqN+nipYBiYrJcEiZLQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tqIYZ9ln; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=tqIYZ9ln;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFNM6TW2z3c2P
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:34:27 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNJ3lDkzlfpMn;
	Mon, 14 Dec 2026 22:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287661; x=1799879662; bh=hI2ms
	nQKuBnMUd2v4ycPoWUirxd/zJ2s7wNidiCCzh8=; b=tqIYZ9lnvctgGu7F69/We
	dMoLMwaphw9C5DlZaUrEGbZ6GPKh81FbLQgzp/jcmso+qPHlscdDJTap8rPrI7mA
	TTQIMbO0aALWVe1+pELCIZ6fz8AVtNXTBXTutxMEplv6OrIpJVoFBY7/ftj+JhFo
	PITR7NiAzRUcwJQr1S0rAH43EwqEQfEeAFem6RQ2rjkkpEJh6vqmMkM4fHA3LvEo
	nLb0iN9Dl94p/qw109cZsi/xeg0zlikfJA9fFEDSIGqZt3WnYGz/knd+buacgBj0
	kDtoxEuIteW2BV7qPokiMm6FrVGaQp8mPElpEmd4dP2YGT4UO5ii2pJBxdnlGUst
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 7bkLQv7ps4LJ; Mon, 14 Dec 2026 22:34:21 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNB3pd3zlfvps;
	Mon, 14 Dec 2026 22:34:18 +0000 (UTC)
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
Subject: [PATCH v2 07/23] hwmon: (npcm750-pwm-fan) Validate DT PWM channel index
Date: Mon, 14 Dec 2026 14:33:48 -0800
Message-ID: <ef807d532b17f49bbe5819b845b8d382dd0a96ef.1797287344.git.bvanassche@acm.org>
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
index 3a11a7d6b3f3..cafc6a58ebdf 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -987,6 +987,9 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	ret =3D of_property_read_u32(child, "reg", &pwm_port);
 	if (ret)
 		return ret;
+	if (pwm_port >=3D data->info->pwm_max_channel ||
+	    pwm_port >=3D NPCM7XX_PWM_MAX_CHN_NUM)
+		return -EINVAL;
=20
 	data->pwm_present[pwm_port] =3D true;
 	ret =3D npcm7xx_pwm_config_set(data, pwm_port,

