Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE57606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=zOl5TtcZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRlF21cVz3bp7;
	Sat, 12 Dec 2026 11:14:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034473;
	cv=none; b=BFjaZTB6/ILWDStrBP3YGDboFf69wmLbtvnFoeIVVflnwznvgEES397obOMR09v4gl20DMbRxZc3/FCEceYgTbs5Zv8PkvwJBwCybm/9LVSk+ejWMc6lokjHYDJQfQ8KRGmLD0msnTeLW3mRJKw8Vb3qOcJJXRbMbRhkDrdD7SRVNfWvMWyE8UFcy1RIjWGJgLWBbIOFiMoczSY7TDsEpUGkcs3qwRiaAlRN19GWd9P+q/QNIaeu22hCnNyjJhV0uSA4frQIHEWIo3/ugBAWXGwP6b22mMNZrPV9nTw69QOFXDrWuhzvURyMDn5w0R6Is1R6/4IZQHoHBWiHu22zUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034473; c=relaxed/relaxed;
	bh=aRmk860XX+m0tS0qhwgXPDNOMS3eqaPopzrr4LXLJ+Q=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=PbrRtsB8m1ufa1HDyC5s6FQTwmmJW78RPMKWAx7IXmNkuspKGrLKeUjvnwUdyO6aq/u536CgaT/8SumR8Qu/v+c2H49tIcgpr62x42PmvSiMtKxPo3KC7toZzw3/7f31wSQzzXK950hqmZXvRF5GvqjUWBljhH5TaC+b3J/5RNFSSgCta6ub1u1ulPtCFGjNfDkGVc3TKyhNpmQ8/1PFQP8efwF17oO4i+TB5gwRDLMjWnK0qurQHsmXMbPQcdVax1xxvGK/+NHKrJf2cJN4xCE6RCNh5JlEJnJ4OHPHfh8Jkm0j5NzuMapDZy0Qj69iSKZ+8cOjJVmAAirjhORsMw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=zOl5TtcZ; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=zOl5TtcZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRlD3PVHz3bkT
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:14:32 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlB0CBhz1XMlXR;
	Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034466; x=1799626467; bh=aRmk8
	60XX+m0tS0qhwgXPDNOMS3eqaPopzrr4LXLJ+Q=; b=zOl5TtcZ+oP/J0OYa7QLe
	Nb2hdCgNnPtOAuoTa716d8bF++2LRNcZxnRbf2YJL+b10aMy7XXz7gieF3+tdOqe
	spmxiZ98aMdpNj6MMiIS9rD+Xtw/2pNKIY9HPAnTSVuG2kRU7rrrV4r3w4eEkr9a
	s/nKInEYA1RnpgjrxzC+eL1a8RTT54cRlxuxXxRGVcr76tRfc8/OtIE+y2xfeeKR
	+gpNWQEP51Cdr01omPdvE/+GtPnxZEwET0WLpOjiLp7s962rRj9USBulpXc5U4Ts
	651dfePduVm6iWqTjEA31+GOuFn025JaEsf3E3XhHEC/IAl69VwiAQuYAl89oY0P
	g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id wboGGeIO0K4H; Sat, 12 Dec 2026 00:14:26 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl15cmmz1XMfsZ;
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
Subject: [PATCH 08/23] hwmon: (npcm750-pwm-fan) Validate fan-tach-ch indices and loop counter
Date: Fri, 11 Dec 2026 16:13:49 -0800
Message-ID: <e941c696228984db83670e716d7b182a87fc267c.1797034230.git.bvanassche@acm.org>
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

npcm7xx_en_pwm_fan() indexes data->fan_present[] and data->fan_dev[]
using entries from the "fan-tach-ch" device tree property without
bounds checking, and iterates over fan_cnt using a u8 loop counter
that wraps at 256.

Validate every fan-tach-ch entry against NPCM7XX_FAN_MAX_CHN_NUM
before updating driver state, and widen ch to int.

The bugs were found by code inspection and have not been reproduced.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index fc61265383ba..788e3f954f08 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -978,8 +978,8 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 {
 	u8 *fan_ch;
 	u32 pwm_port;
-	int ret, fan_cnt;
-	u8 index, ch;
+	int ret, fan_cnt, ch;
+	u8 index;
=20
 	ret =3D of_property_read_u32(child, "reg", &pwm_port);
 	if (ret)
@@ -1010,6 +1010,11 @@ static int npcm7xx_en_pwm_fan(struct device *dev,
 	if (ret)
 		return ret;
=20
+	for (ch =3D 0; ch < fan_cnt; ch++) {
+		if (fan_ch[ch] >=3D NPCM7XX_FAN_MAX_CHN_NUM)
+			return -EINVAL;
+	}
+
 	for (ch =3D 0; ch < fan_cnt; ch++) {
 		index =3D fan_ch[ch];
 		data->fan_present[index] =3D true;

