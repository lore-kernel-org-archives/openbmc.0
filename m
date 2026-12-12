Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002DA606A31A
	for <openbmc@archiver.kernel.org>; Sat, 12 Dec 2026 00:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=144sqB3v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRrh01rbz3c2G;
	Sat, 12 Dec 2026 11:19:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797034755;
	cv=none; b=EHPWCZ1tE4w3RbSxr4fFMxaduRMwzrurGYK9tZPBO53nRGaA76ufiupH2Mq+r/Vot5xfIFzXWgAKh5eVAQx89EFjWOg+20F5BMjop3bbOomNFsctDZksC86VK8CbkyBYK1w6lV9FH2DNNNEKv6Y1pxg3mq66sIzmYsKAOD2BY6d/byzh7FXP498gCmmKjEx70DVHCbjmuBrdULFwvWg8TYgxOxTdOzjWiLa0yTe/kAPFTzK9O7Rhl+SrqgBnwSRLAKvW4tRT7htTkftyadSq1y49jB+I12FpdXFA8PZxtnwZIL6NwbAYlfqNvZS2LDHWy1DSzWkuqbCNdDxVfhau8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797034755; c=relaxed/relaxed;
	bh=4WzJaqnaYXxtPzp2GFGCM4eZu5v3OD4Bz03gN6ZCnnA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FPNlRzXfhc/hxXOrb0yRcRhSb36RowDpXcQrutKb4mh6k2Zd0dkdwsbsb2r6mN6aZPh7Ran1b52bdBeO4+N06sYZwRP5Fji8wfpY/SzU/d9X5VxcMtCI1kL4Y338MVF7nSpoh0sNusJjyMnKeA2BpsoTHcpBDYyRqqKbm4cGVQD83u/oIC+ajje4Xdy1vfA3qzuD+keEZ1BJ6f12p7xFDWiIL3CKm7HGNI1gKbIT3U9Ulq+jwc5Nfa9YPPcwqP1vN42pGVqUiBni/H5Ffbb8ooz6we9Inq/rmPw0TAqKCbnmapYWE+j4PnlXqgAtzaM7TzCTdI2V7sfk91YaRBpnwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org; dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=144sqB3v; dkim-atps=neutral; spf=pass (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org) smtp.mailfrom=acm.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=144sqB3v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=acm.org (client-ip=199.89.1.14; helo=011.lax.mailroute.net; envelope-from=bvanassche@acm.org; receiver=lists.ozlabs.org)
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRrf71XRz30hq
	for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 11:19:14 +1100 (AEDT)
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRlG48Jgz1XMYJT;
	Sat, 12 Dec 2026 00:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034470; x=1799626471; bh=4WzJa
	qnaYXxtPzp2GFGCM4eZu5v3OD4Bz03gN6ZCnnA=; b=144sqB3v9TXA+18niDgOi
	Oz+sHodrzuppD1fNPTaLVMuR/EKO9ZmrnQWiogMbTRNom2ur2PPUnfQk4vlihHDJ
	SFKDZqdl8I/6Hxf+VG84cFEzhKzUphniRnMMqqQohnc+cwl2iYSVi1TIl2wmxTN1
	jCoNvzUBEXXUtrBp0LEeRX2fpInH03o8Y5jpoZm4WuefUZqKkuoGG/2mjuo19961
	ogS/ZzqD+RC85bi9G6JC/l04BFSgIlmOS6RE2wXXn1poodeFPS0eZ0s7zg4k+8DL
	npZIiqfR/NuQ5D7/FQOnRgC2UygSmEpz+8mJEXsaElqMV86/P1EuM3bswKPLBvur
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id tSyp4WZaC5pg; Sat, 12 Dec 2026 00:14:30 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRl76lZFz1XMlXJ;
	Sat, 12 Dec 2026 00:14:27 +0000 (UTC)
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
Subject: [PATCH 20/23] hwmon: (npcm750-pwm-fan) Fix identifier typos
Date: Fri, 11 Dec 2026 16:14:01 -0800
Message-ID: <7f4c8403a398b3dcf6b79ddc9a544d76ee35980c.1797034230.git.bvanassche@acm.org>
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

Rename misspelled identifiers PWN_CNT_DEFAULT, pmw_ch,
npxm7xx_hwmon_info, and npxm8xx_hwmon_info to PWM_CNT_DEFAULT, pwm_ch,
npcm7xx_hwmon_info, and npcm8xx_hwmon_info. No functional change.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index c5721f2265b3..b00a1495437f 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -60,7 +60,7 @@
 #define NPCM7XX_PWM_PRESCALE2_DEFAULT_CH3	0x4000
=20
 #define PWM_OUTPUT_FREQ_25KHZ			25000
-#define PWN_CNT_DEFAULT				256
+#define PWM_CNT_DEFAULT				256
 #define MIN_PRESCALE1				2
 #define NPCM7XX_PWM_PRESCALE_SHIFT_CH01		8
=20
@@ -493,13 +493,13 @@ static int npcm7xx_read_pwm(struct device *dev, u32=
 attr, int channel,
 			    long *val)
 {
 	struct npcm7xx_pwm_fan_data *data =3D dev_get_drvdata(dev);
-	u32 pmw_ch =3D (channel % NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
+	u32 pwm_ch =3D (channel % NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
 	u32 module =3D (channel / NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
=20
 	switch (attr) {
 	case hwmon_pwm_input:
 		*val =3D ioread32
-			(NPCM7XX_PWM_REG_CMRx(data->pwm_base, module, pmw_ch));
+			(NPCM7XX_PWM_REG_CMRx(data->pwm_base, module, pwm_ch));
 		return 0;
 	default:
 		return -EOPNOTSUPP;
@@ -665,11 +665,11 @@ static const struct hwmon_chip_info npcm7xx_chip_in=
fo =3D {
 	.info =3D npcm7xx_info,
 };
=20
-static const struct npcm_hwmon_info npxm7xx_hwmon_info =3D {
+static const struct npcm_hwmon_info npcm7xx_hwmon_info =3D {
 	.pwm_max_channel =3D 8,
 };
=20
-static const struct npcm_hwmon_info npxm8xx_hwmon_info =3D {
+static const struct npcm_hwmon_info npcm8xx_hwmon_info =3D {
 	.pwm_max_channel =3D 12,
 };
=20
@@ -682,7 +682,7 @@ static u32 npcm7xx_pwm_init(struct npcm7xx_pwm_fan_da=
ta *data)
 	pwm_clk_freq =3D clk_get_rate(data->pwm_clk);
=20
 	/* Adjust NPCM7xx PWMs output frequency to ~25Khz */
-	output_freq =3D pwm_clk_freq / PWN_CNT_DEFAULT;
+	output_freq =3D pwm_clk_freq / PWM_CNT_DEFAULT;
 	prescale_val =3D DIV_ROUND_CLOSEST(output_freq, PWM_OUTPUT_FREQ_25KHZ);
=20
 	/* If prescale_val =3D 0, then the prescale output clock is stopped */
@@ -1132,8 +1132,8 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 }
=20
 static const struct of_device_id of_pwm_fan_match_table[] =3D {
-	{ .compatible =3D "nuvoton,npcm750-pwm-fan", .data =3D &npxm7xx_hwmon_i=
nfo},
-	{ .compatible =3D "nuvoton,npcm845-pwm-fan", .data =3D &npxm8xx_hwmon_i=
nfo},
+	{ .compatible =3D "nuvoton,npcm750-pwm-fan", .data =3D &npcm7xx_hwmon_i=
nfo},
+	{ .compatible =3D "nuvoton,npcm845-pwm-fan", .data =3D &npcm8xx_hwmon_i=
nfo},
 	{},
 };
 MODULE_DEVICE_TABLE(of, of_pwm_fan_match_table);

