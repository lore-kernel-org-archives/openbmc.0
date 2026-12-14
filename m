Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8423606A31F
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 22:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=47liMyvI
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpFTp1CG1z3c5h;
	Tue, 15 Dec 2026 09:39:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287949;
	cv=none; b=am3nq9P/d6PfKriCTN0EbakoZqecETNkL7PbqcuF1Dm4M0hHJufogWxsOdXruj7MiT07mBrcGPh9oO1HyWPRQ8AxrajGyPdA8WcyJF++U5+VyF/l+FHIPMd+9ornlNsDtghEGG0zfR60tD8W0+/wr9JlRyvBcQ4c9KeaLASMsZGm2wPRZYE2vTTGt0MLlGFuYtwF/VGL0Dfitw1bN340ioRWWFgTlf2MruIvElEJAHWhqpNsDI2f72EqBZF26vRu4qh8SRV6zHVJSSiJR3n26Bcpi9eNj4vbPPqd8ZUMMAEf0dcHuXs7agRaWn1WnTVsuoRyu3Pu5FybGuTXZXht8w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287949; c=relaxed/relaxed;
	bh=esqdvoKUZuuv873dkwgwOeIiL8i1GwJedcmKAxKBa7I=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Iw1MHCXk8yrEKMVSnAKPRqpG0xj9EHxyOtgtv6EtYtC0Y/S25YQOuf3Le5LmwcAgDAYJKot24sZoPiT0Kzxkphhu+xYYQHE5vLufmXEl6ivGWQKr62kjjzkpNO4ThWHXDkFriWqVsaY33m+uLcSwaBH8p9l1LiGwvl+71qYObsXPt2yJmgUTehqoAUoE0yXZf3QV9gwaV6KSdQ29jA9PsCDiGJf8IHlt7kk0XzaRyvUDDVt6CJLGMCqwYI4sPM/PxDToBtCgSNYX/jaaNULnzXiFghiyvdH0KAFHFHv7sNEup+8AQs7971Bs5R2/ECagqKKspvqZ4/VRaJ1ezCVP5Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=47liMyvI; dkim-atps=neutral; spf=pass (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=47liMyvI;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.16; helo=013.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpFTn2b1fz3blr
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 09:39:09 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNP6L7wzlfhPd;
	Mon, 14 Dec 2026 22:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287667; x=1799879668; bh=esqdv
	oKUZuuv873dkwgwOeIiL8i1GwJedcmKAxKBa7I=; b=47liMyvITlYX0OC3SwsGA
	SiKMreQRqPS/xoWZYj9U5ToWlatRkYjuwp9aY5TgRvlYPF8ivYEA0nrVdfpXkG5M
	9eWODPNFM8f0SYGr15yAqs4PQw+OtmoTUVtrckdz9F0DixyA3j3MqmX5KBqdXbto
	6DOvKQXqgv/cRakH3TidFfJEi2tPvcTrMi+kQn9okV4qCoQIpnYpQP9oZq5LJumV
	N+v4ABrFo656saHpFDZp1v532DrWW6ZWFMguzWcFXncCov+UJD5jzPPXIYcvaWhr
	SENgrDWAKArtLtfEkw77wYDhkjyk4m6sYUnTCPuR84S/dYe7Zk6ZN2GuV1hqf9zb
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id CugeLquDlYHm; Mon, 14 Dec 2026 22:34:27 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFNL5TvPzlfl5s;
	Mon, 14 Dec 2026 22:34:26 +0000 (UTC)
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
Subject: [PATCH v2 19/23] hwmon: (npcm750-pwm-fan) Use dev_info() and %u for probe log
Date: Mon, 14 Dec 2026 14:34:00 -0800
Message-ID: <cbb5558e41cee97daf11a450c1c5f3ee5619bdfb.1797287344.git.bvanassche@acm.org>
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

Replace pr_info() with dev_info(dev, ...) in npcm7xx_pwm_fan_probe() to
include device context, and use %u instead of %d to match the unsigned
u32 frequency values.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index 0626642d6226..50c6bec0a97c 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -1127,8 +1127,9 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 		}
 	}
=20
-	pr_info("NPCM7XX PWM-FAN Driver probed, output Freq %dHz[PWM], input Fr=
eq %dHz[FAN]\n",
-		output_freq, data->input_clk_freq);
+	dev_info(dev,
+		 "NPCM7XX PWM-FAN Driver probed, output Freq %uHz[PWM], input Freq %uH=
z[FAN]\n",
+		 output_freq, data->input_clk_freq);
=20
 	return 0;
 }

